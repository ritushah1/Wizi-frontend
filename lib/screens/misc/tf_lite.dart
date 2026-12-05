import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class FaceSpoofResult {
  final bool isSpoof;
  final double probability;

  FaceSpoofResult(this.isSpoof, this.probability);
}

class TFLiteService {
  static final TFLiteService _instance = TFLiteService._internal();
  factory TFLiteService() => _instance;
  TFLiteService._internal();

  static const int _mobileNetInputSize = 224;
  static const List<double> _mobileNetMean = [0.485, 0.456, 0.406];
  static const List<double> _mobileNetStd = [0.229, 0.224, 0.225];

  Interpreter? _faceVerificationInterpreter;
  Interpreter? _mobileNetTfliteInterpreter;

  bool _isLoaded = false;
  bool _isMobileNetTfliteSpoofLoaded = false;

  Interpreter? get faceVerificationInterpreter => _faceVerificationInterpreter;

  Future<void> loadModel() async {
    try {
      if (_isLoaded) return;

      // 1. Load InsightFace MobileFaceNet (512-d)
      _faceVerificationInterpreter = await Interpreter.fromAsset(
        'assets/insightface_w600k_mbf.tflite',
        options: InterpreterOptions()..threads = 4,
      );

      // 2. Load MobileNetV3 Anti-Spoof
      await _loadMobileNetTfliteSpoofModel();

      _isLoaded = true;
      debugPrint('[TFLiteService] Models loaded successfully (InsightFace 512-d & MobileNetV3 Anti-Spoof)');
    } catch (e, s) {
      debugPrint('[TFLiteService] Failed to load models: $e');
      debugPrintStack(stackTrace: s);
      _isLoaded = false;
    }
  }

  Future<void> _loadMobileNetTfliteSpoofModel() async {
    try {
      _mobileNetTfliteInterpreter = await Interpreter.fromAsset(
        'assets/mobilenet_v3_small_antispoof.tflite',
        options: InterpreterOptions()..threads = 4,
      );
      final inputShape = _mobileNetTfliteInterpreter!.getInputTensor(0).shape;
      final outputShape = _mobileNetTfliteInterpreter!.getOutputTensor(0).shape;
      if (inputShape.length != 4 || outputShape.length != 2 || outputShape.last != 2) {
        throw StateError(
          'Unexpected MobileNetV3 TFLite shapes: input=$inputShape, output=$outputShape.',
        );
      }
      _isMobileNetTfliteSpoofLoaded = true;
      debugPrint('[TFLiteService] MobileNetV3 TFLite anti-spoof model loaded: input=$inputShape.');
    } catch (e, stackTrace) {
      _mobileNetTfliteInterpreter?.close();
      _mobileNetTfliteInterpreter = null;
      _isMobileNetTfliteSpoofLoaded = false;
      debugPrint('[TFLiteService] Failed to load MobileNetV3 TFLite anti-spoof model: $e');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<FaceSpoofResult> detectSpoof(
    img.Image fullImage,
    math.Rectangle<int> faceRect,
  ) async {
    try {
      if (!_isLoaded && !_isMobileNetTfliteSpoofLoaded) {
        debugPrint('[TFLiteService] Anti-spoof model not loaded, allowing verification.');
        return FaceSpoofResult(false, 1.0);
      }

      if (_isMobileNetTfliteSpoofLoaded) {
        return _detectWithMobileNetTflite(fullImage);
      }

      return FaceSpoofResult(false, 1.0);
    } catch (e, s) {
      debugPrint('[TFLiteService] Spoof detection failed, treating as REAL: $e');
      debugPrintStack(stackTrace: s);
      return FaceSpoofResult(false, 1.0);
    }
  }

  Future<FaceSpoofResult> _detectWithMobileNetTflite(img.Image image) async {
    final interpreter = _mobileNetTfliteInterpreter;
    if (interpreter == null) return FaceSpoofResult(false, 1.0);

    try {
      final inputShape = interpreter.getInputTensor(0).shape;
      final input = _prepareMobileNetTfliteInput(image, inputShape);
      final output = List.generate(1, (_) => List.filled(2, 0.0));
      interpreter.run(input, output);

      final liveProbability = output[0][0];
      final spoofProbability = output[0][1];
      debugPrint(
        '[TFLiteService] MobileNetV3 liveness: live=${liveProbability.toStringAsFixed(3)}, spoof=${spoofProbability.toStringAsFixed(3)}',
      );
      return FaceSpoofResult(spoofProbability >= liveProbability, liveProbability);
    } catch (e, stackTrace) {
      debugPrint('[TFLiteService] MobileNetV3 anti-spoof inference failed: $e');
      debugPrintStack(stackTrace: stackTrace);
      return FaceSpoofResult(false, 1.0);
    }
  }

  dynamic _prepareMobileNetTfliteInput(img.Image image, List<int> inputShape) {
    final input = _prepareMobileNetInput(image);
    final planeSize = _mobileNetInputSize * _mobileNetInputSize;

    if (inputShape[1] == 3) {
      return List.generate(
        1,
        (_) => List.generate(
          3,
          (channel) => List.generate(
            _mobileNetInputSize,
            (y) => List.generate(
              _mobileNetInputSize,
              (x) => input[(channel * planeSize) + (y * _mobileNetInputSize) + x],
            ),
          ),
        ),
      );
    }

    if (inputShape.last == 3) {
      return List.generate(
        1,
        (_) => List.generate(
          _mobileNetInputSize,
          (y) => List.generate(
            _mobileNetInputSize,
            (x) {
              final pixel = (y * _mobileNetInputSize) + x;
              return [input[pixel], input[planeSize + pixel], input[(planeSize * 2) + pixel]];
            },
          ),
        ),
      );
    }

    throw StateError('Unsupported MobileNetV3 TFLite input shape: $inputShape.');
  }

  List<double> _prepareMobileNetInput(img.Image image) {
    final resized = img.copyResize(
      image,
      width: _mobileNetInputSize,
      height: _mobileNetInputSize,
    );
    final rgb = resized.getBytes(order: img.ChannelOrder.rgb);
    final planeSize = _mobileNetInputSize * _mobileNetInputSize;
    final input = List<double>.filled(planeSize * 3, 0.0);

    for (var pixel = 0; pixel < planeSize; pixel++) {
      final rgbOffset = pixel * 3;
      input[pixel] = (rgb[rgbOffset] / 255.0 - _mobileNetMean[0]) / _mobileNetStd[0];
      input[planeSize + pixel] = (rgb[rgbOffset + 1] / 255.0 - _mobileNetMean[1]) / _mobileNetStd[1];
      input[(planeSize * 2) + pixel] = (rgb[rgbOffset + 2] / 255.0 - _mobileNetMean[2]) / _mobileNetStd[2];
    }
    return input;
  }

  void close() {
    dispose();
  }

  void dispose() {
    try {
      _mobileNetTfliteInterpreter?.close();
      _mobileNetTfliteInterpreter = null;
      _isMobileNetTfliteSpoofLoaded = false;
      if (_isLoaded) {
        _faceVerificationInterpreter?.close();
        _faceVerificationInterpreter = null;
        _isLoaded = false;
        debugPrint('[TFLiteService] Models closed.');
      }
    } catch (e) {
      debugPrint('[TFLiteService] Error closing interpreters: $e');
    }
  }
}

class MlUtils {
  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      performanceMode: FaceDetectorMode.accurate,
      minFaceSize: 0.15,
      enableLandmarks: true,
      enableContours: true,
      enableClassification: true,
    ),
  );

  /// Standard ArcFace 4-Point Affine Similarity Alignment to canonical coordinates (112x112)
  static img.Image alignFace({
    required img.Image originalImage,
    required Face face,
    int targetSize = 112,
  }) {
    final leftEye = face.landmarks[FaceLandmarkType.leftEye];
    final rightEye = face.landmarks[FaceLandmarkType.rightEye];
    final nose = face.landmarks[FaceLandmarkType.noseBase];
    final mouth = face.landmarks[FaceLandmarkType.bottomMouth];

    if (leftEye == null || rightEye == null) {
      final bb = face.boundingBox;
      const marginRatio = 0.08;
      final int w = (bb.width * (1 + 2 * marginRatio)).toInt();
      final int h = (bb.height * (1 + 2 * marginRatio)).toInt();
      final int size = math.max(w, h);
      int x = (bb.left + bb.width / 2 - size / 2).toInt().clamp(0, math.max(0, originalImage.width - size));
      int y = (bb.top + bb.height / 2 - size / 2).toInt().clamp(0, math.max(0, originalImage.height - size));
      final cropped = img.copyCrop(originalImage, x: x, y: y, width: size, height: size);
      return img.copyResize(cropped, width: targetSize, height: targetSize);
    }

    double e0x = rightEye.position.x.toDouble();
    double e0y = rightEye.position.y.toDouble();
    double e1x = leftEye.position.x.toDouble();
    double e1y = leftEye.position.y.toDouble();

    // Sort eye points horizontally: eyeLeft is viewer's left (smaller x)
    double eyeLeftX, eyeLeftY, eyeRightX, eyeRightY;
    if (e0x < e1x) {
      eyeLeftX = e0x;
      eyeLeftY = e0y;
      eyeRightX = e1x;
      eyeRightY = e1y;
    } else {
      eyeLeftX = e1x;
      eyeLeftY = e1y;
      eyeRightX = e0x;
      eyeRightY = e0y;
    }

    final List<math.Point<double>> srcPts = [
      math.Point(eyeLeftX, eyeLeftY),
      math.Point(eyeRightX, eyeRightY),
    ];

    final double scale = targetSize / 112.0;
    final List<math.Point<double>> dstPts = [
      math.Point(38.2946 * scale, 51.6963 * scale),
      math.Point(73.5318 * scale, 51.5014 * scale),
    ];

    if (nose != null) {
      srcPts.add(math.Point(nose.position.x.toDouble(), nose.position.y.toDouble()));
      dstPts.add(math.Point(56.0252 * scale, 71.7366 * scale));
    }
    if (mouth != null) {
      srcPts.add(math.Point(mouth.position.x.toDouble(), mouth.position.y.toDouble()));
      dstPts.add(math.Point(56.1396 * scale, 92.2848 * scale));
    }

    // Similarity Transform via Umeyama least-squares
    final int n = srcPts.length;
    double meanSrcX = 0, meanSrcY = 0, meanDstX = 0, meanDstY = 0;
    for (int i = 0; i < n; i++) {
      meanSrcX += srcPts[i].x;
      meanSrcY += srcPts[i].y;
      meanDstX += dstPts[i].x;
      meanDstY += dstPts[i].y;
    }
    meanSrcX /= n;
    meanSrcY /= n;
    meanDstX /= n;
    meanDstY /= n;

    double varSrc = 0.0;
    double sXu = 0.0;
    double sXv = 0.0;

    for (int i = 0; i < n; i++) {
      double sx = srcPts[i].x - meanSrcX;
      double sy = srcPts[i].y - meanSrcY;
      double du = dstPts[i].x - meanDstX;
      double dv = dstPts[i].y - meanDstY;

      varSrc += sx * sx + sy * sy;
      sXu += sx * du + sy * dv;
      sXv += sx * dv - sy * du;
    }

    if (varSrc < 1e-6) {
      return img.copyResize(originalImage, width: targetSize, height: targetSize);
    }

    double a = sXu / varSrc;
    double b = sXv / varSrc;
    double sSq = a * a + b * b;
    if (sSq < 1e-6) {
      return img.copyResize(originalImage, width: targetSize, height: targetSize);
    }

    // Inverse mapping: Dst (u, v) -> Src (x, y)
    double c = a / sSq;
    double d = -b / sSq;
    double dx = meanSrcX - (c * meanDstX - d * meanDstY);
    double dy = meanSrcY - (d * meanDstX + c * meanDstY);

    final out = img.Image(width: targetSize, height: targetSize);
    final srcW = originalImage.width;
    final srcH = originalImage.height;

    for (int v = 0; v < targetSize; v++) {
      for (int u = 0; u < targetSize; u++) {
        double srcX = c * u - d * v + dx;
        double srcY = d * u + c * v + dy;

        int ix = srcX.floor();
        int iy = srcY.floor();

        if (ix >= 0 && ix < srcW - 1 && iy >= 0 && iy < srcH - 1) {
          double fx = srcX - ix;
          double fy = srcY - iy;

          final p00 = originalImage.getPixel(ix, iy);
          final p10 = originalImage.getPixel(ix + 1, iy);
          final p01 = originalImage.getPixel(ix, iy + 1);
          final p11 = originalImage.getPixel(ix + 1, iy + 1);

          int r = ((p00.r * (1 - fx) + p10.r * fx) * (1 - fy) +
                   (p01.r * (1 - fx) + p11.r * fx) * fy).toInt().clamp(0, 255);
          int g = ((p00.g * (1 - fx) + p10.g * fx) * (1 - fy) +
                   (p01.g * (1 - fx) + p11.g * fx) * fy).toInt().clamp(0, 255);
          int bVal = ((p00.b * (1 - fx) + p10.b * fx) * (1 - fy) +
                      (p01.b * (1 - fx) + p11.b * fx) * fy).toInt().clamp(0, 255);

          out.setPixelRgba(u, v, r, g, bVal, 255);
        } else {
          int clampedX = ix.clamp(0, srcW - 1);
          int clampedY = iy.clamp(0, srcH - 1);
          final pix = originalImage.getPixel(clampedX, clampedY);
          out.setPixelRgba(u, v, pix.r, pix.g, pix.b, 255);
        }
      }
    }

    return out;
  }

  Future<List<double>?> processEmployee(String path, {String? userId}) async {
    try {
      final uri = path.startsWith('http')
          ? Uri.parse(path)
          : Uri.parse("${AppColors.baseURL}uploads/user-faces/$path");
      final response = await http.get(uri).timeout(const Duration(seconds: 60));
      if (response.statusCode != 200) return null;

      final Uint8List imageBytes = response.bodyBytes;
      img.Image? networkImage = img.decodeImage(imageBytes);
      if (networkImage == null) return null;

      networkImage = img.flipHorizontal(networkImage);

      final tempFile = File(
        '${(await getTemporaryDirectory()).path}/${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      await tempFile.writeAsBytes(img.encodeJpg(networkImage));

      final inputImage = InputImage.fromFilePath(tempFile.path);
      final faces = await _faceDetector.processImage(inputImage);
      if (faces.isEmpty) return null;

      faces.sort((a, b) {
        final areaA = a.boundingBox.width * a.boundingBox.height;
        final areaB = b.boundingBox.width * b.boundingBox.height;
        return areaB.compareTo(areaA);
      });
      final face = faces.first;

      img.Image aligned = alignFace(originalImage: networkImage, face: face, targetSize: 112);
      final result = recog(aligned);

      if (result.isNotEmpty &&
          result.length == AppColors.faceEmbeddingSize &&
          !result.every((e) => e == 0.0) &&
          userId != null &&
          userId.isNotEmpty) {
        unawaited(syncEmbeddingToServer(
          userId: userId,
          imageBytes: imageBytes,
          embedding: result,
        ));
      }

      return result;
    } catch (err) {
      debugPrint('[MlUtils] Error in processEmployee: $err');
      return null;
    }
  }

  static Future<void> syncEmbeddingToServer({
    required String userId,
    required Uint8List imageBytes,
    required List<double> embedding,
  }) async {
    try {
      if (embedding.length != AppColors.faceEmbeddingSize) return;

      String url = '${AppColors.baseURL}empJoining/v1/updateUserFaces';
      String faceArray = embedding.map((e) => e.toString()).join(', ');

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields[paramUserMasterId] = userId;
      request.fields['facePhotoArray'] = faceArray;

      String? authToken = await getAuthToken();
      if (authToken != null && authToken.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $authToken';
      }

      request.files.add(http.MultipartFile.fromBytes(
        'userFaces',
        imageBytes,
        filename: 'face.jpg',
        contentType: MediaType('image', 'jpeg'),
      ));

      final streamedResponse = await request.send().timeout(const Duration(seconds: 30));
      debugPrint('[MlUtils] Background embedding sync finished: status ${streamedResponse.statusCode}');
    } catch (e) {
      debugPrint('[MlUtils] Background embedding sync failed (ignored): $e');
    }
  }

  Future<List<double>?> registerEmployee(String photoUrl) async {
    try {
      final response = await http.get(Uri.parse(photoUrl));
      if (response.statusCode != 200) return null;

      final tempFile = File(
        '${(await getTemporaryDirectory()).path}/${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      await tempFile.writeAsBytes(response.bodyBytes);

      final inputImage = InputImage.fromFilePath(tempFile.path);
      final faces = await _faceDetector.processImage(inputImage);
      if (faces.isEmpty) return null;

      faces.sort((a, b) {
        final areaA = a.boundingBox.width * a.boundingBox.height;
        final areaB = b.boundingBox.width * b.boundingBox.height;
        return areaB.compareTo(areaA);
      });
      final face = faces.first;

      final localImage = img.decodeImage(response.bodyBytes);
      if (localImage == null) return null;

      img.Image aligned = alignFace(originalImage: localImage, face: face, targetSize: 112);
      final result = recog(aligned);
      return result;
    } catch (err) {
      debugPrint('[MlUtils] Error registering employee face: $err');
      return null;
    }
  }

  Future<List<double>?> processEmployeeFromFile(File file) async {
    try {
      final imageBytes = await file.readAsBytes();
      img.Image? localImage = img.decodeImage(imageBytes);
      if (localImage == null) return null;

      localImage = img.flipHorizontal(localImage);

      final tempFile = File(
        '${(await getTemporaryDirectory()).path}/${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      await tempFile.writeAsBytes(img.encodeJpg(localImage));

      final inputImage = InputImage.fromFilePath(tempFile.path);
      final faces = await _faceDetector.processImage(inputImage);
      if (faces.isEmpty) return null;

      faces.sort((a, b) {
        final areaA = a.boundingBox.width * a.boundingBox.height;
        final areaB = b.boundingBox.width * b.boundingBox.height;
        return areaB.compareTo(areaA);
      });
      final face = faces.first;

      img.Image aligned = alignFace(originalImage: localImage, face: face, targetSize: 112);
      final result = recog(aligned);
      return result;
    } catch (err) {
      debugPrint('[MlUtils] processEmployeeFromFile failed: $err');
      return null;
    }
  }

  Future<img.Image?> cropCameraImageFace(img.Image originalImage, Face originalFace) async {
    originalImage = img.flipHorizontal(originalImage);
    final aligned = alignFace(originalImage: originalImage, face: originalFace, targetSize: 112);
    return img.flipHorizontal(aligned);
  }

  /// InsightFace MobileFaceNet 512-d embedding extraction
  List<double> recog(img.Image croppedImage) {
    final tfliteService = TFLiteService();
    final interpreter = tfliteService.faceVerificationInterpreter;

    if (interpreter == null) {
      debugPrint('[MlUtils] Face verification interpreter not loaded.');
      return List.filled(AppColors.faceEmbeddingSize, 0.0);
    }

    final buffer = _preProcess(croppedImage);
    final input4D = List.generate(
      1,
      (_) => List.generate(
        112,
        (y) => List.generate(
          112,
          (x) {
            final idx = (y * 112 + x) * 3;
            return [buffer[idx], buffer[idx + 1], buffer[idx + 2]];
          },
        ),
      ),
    );

    final output = List.generate(1, (_) => List.filled(AppColors.faceEmbeddingSize, 0.0));
    interpreter.run(input4D, output);
    return List<double>.from(output[0]);
  }

  Float32List _preProcess(img.Image image) {
    const inputSize = 112;
    const mean = 127.5;
    const std = 127.5;

    final buffer = Float32List(inputSize * inputSize * 3);
    int pixelIndex = 0;

    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = image.getPixel(x, y);
        buffer[pixelIndex++] = (pixel.r - mean) / std;
        buffer[pixelIndex++] = (pixel.g - mean) / std;
        buffer[pixelIndex++] = (pixel.b - mean) / std;
      }
    }

    return buffer;
  }

  bool compareEmbeddings(List<double> currEmb, List<double> storedEmb, {double threshold = AppColors.faceMatchThreshold}) {
    double score = getSimilarityScore(storedEmb, currEmb);
    debugPrint('[MlUtils] Compare similarity score: $score (threshold: $threshold)');
    return score >= threshold;
  }

  double getSimilarityScore(List<double> a, List<double> b) {
    if (a.length != b.length || a.isEmpty) return 0.0;
    double dot = 0.0;
    double normA = 0.0;
    double normB = 0.0;

    for (int i = 0; i < a.length; i++) {
      dot += a[i] * b[i];
      normA += a[i] * a[i];
      normB += b[i] * b[i];
    }

    if (normA == 0.0 || normB == 0.0) return 0.0;
    final score = dot / (math.sqrt(normA) * math.sqrt(normB));
    return score.isNaN ? 0.0 : score;
  }

  void dispose() {
    _faceDetector.close();
  }
}

class FaceStorage {
  static const String _pathKey = "face_path";
  static const String _embeddingKey = "face_embedding";

  static Future<void> savePath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    final existingPath = prefs.getString(_pathKey);

    if (existingPath != null && existingPath != path) {
      await prefs.remove(_embeddingKey);
    }

    await prefs.setString(_pathKey, path);
  }

  static Future<void> saveEmbedding(List<double> embedding) async {
    if (embedding.length != AppColors.faceEmbeddingSize) {
      debugPrint("[FaceStorage] Rejecting embedding save with length ${embedding.length} (expected ${AppColors.faceEmbeddingSize})");
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_embeddingKey, jsonEncode(embedding));
  }

  static Future<void> saveFace(String path, List<double> embedding) async {
    if (embedding.length != AppColors.faceEmbeddingSize) {
      debugPrint("[FaceStorage] Rejecting face save with embedding length ${embedding.length} (expected ${AppColors.faceEmbeddingSize})");
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pathKey, path);
    await prefs.setString(_embeddingKey, jsonEncode(embedding));
  }

  static Future<String?> getSavedPath() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_pathKey);
  }

  static Future<List<double>?> getSavedEmbedding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_embeddingKey);
      if (jsonString == null || jsonString.isEmpty) return null;

      final decoded = jsonDecode(jsonString) as List<dynamic>;
      final result = decoded.map((e) => (e as num).toDouble()).toList();

      const expectedLength = AppColors.faceEmbeddingSize;
      if (result.length != expectedLength) {
        debugPrint("[FaceStorage] Stored embedding has ${result.length} dims (expected $expectedLength), clearing.");
        await prefs.remove(_embeddingKey);
        return null;
      }

      if (result.every((e) => e == 0.0)) {
        debugPrint("[FaceStorage] Stored embedding is degenerate (all-zeros), clearing.");
        await prefs.remove(_embeddingKey);
        return null;
      }

      return result;
    } catch (e) {
      debugPrint("[FaceStorage] Corrupted embedding in SharedPrefs: $e - clearing.");
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(_embeddingKey);
      } catch (_) {}
      return null;
    }
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pathKey);
    await prefs.remove(_embeddingKey);
  }
}
