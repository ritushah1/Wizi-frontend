import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/face_verification/face_verification_screen.dart';

class FaceRegistrationInstructions extends StatefulWidget {
  final String? userId;
  const FaceRegistrationInstructions({super.key, this.userId});

  @override
  State<FaceRegistrationInstructions> createState() => _FaceRegistrationInstructionsState();
}

class _FaceRegistrationInstructionsState extends State<FaceRegistrationInstructions> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<InstructionStep> _steps = [
    InstructionStep(
      title: "Good Lighting",
      description: "Ensure your face is well-lit from the front. Avoid shadows or strong backlighting.",
      icon: Icons.lightbulb_outline,
    ),
    InstructionStep(
      title: "Remove Obstructions",
      description: "Please remove mask, sunglasses, or any large hats that might cover your facial features.",
      icon: Icons.face_retouching_off,
    ),
    InstructionStep(
      title: "Look Straight",
      description: "Hold your phone at eye level and look directly into the camera. Avoid tilting your head.",
      icon: Icons.visibility_outlined,
    ),
    InstructionStep(
      title: "Neutral Expression",
      description: "Maintain a natural and neutral facial expression. Keep your eyes open and mouth closed.",
      icon: Icons.sentiment_neutral,
    ),
    InstructionStep(
      title: "Stay Steady",
      description: "Hold your device steady. The system will automatically capture your face once aligned.",
      icon: Icons.phonelink_setup_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Instructions", style: setAppBarStyle(context)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _steps.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return _buildStep(_steps[index]);
              },
            ),
          ),
          _buildBottomSection(height, width),
        ],
      ),
    );
  }

  Widget _buildStep(InstructionStep step) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              step.icon,
              size: 100,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            step.title,
            style: setBigTitleStyle(context).copyWith(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            step.description,
            style: setTitleStyle(context).copyWith(
              fontSize: 16,
              color: Colors.grey.shade700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection(double height, double width) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _steps.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _currentPage == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? AppColors.primaryColor : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                if (_currentPage < _steps.length - 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  // Using push instead of pushReplacement so that the 'List' screen
                  // can properly await the final result of the flow.
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FaceVerificationScreen(
                        userId: widget.userId,
                      ),
                    ),
                  );
                  // If we returned from camera with success (or even if we just returned),
                  // we pop the instructions screen as well so we land back on the list.
                  if (mounted) {
                    Navigator.pop(context, result);
                  }
                }
              },
              child: Text(
                _currentPage == _steps.length - 1 ? "Start Registration" : "Next",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InstructionStep {
  final String title;
  final String description;
  final IconData icon;

  InstructionStep({
    required this.title,
    required this.description,
    required this.icon,
  });
}
