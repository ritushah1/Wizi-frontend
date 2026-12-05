import 'package:flutter/material.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class DismissibleCardWrapper extends StatelessWidget {
  final Widget child;
  final String itemKey;
  final bool canDelete;
  final bool canEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const DismissibleCardWrapper({
    super.key,
    required this.child,
    required this.itemKey,
    this.canDelete = false,
    this.canEdit = false,
    this.onDelete,
    this.onEdit,
  });

  DismissDirection _getDirection() {
    if (canDelete && canEdit) {
      return DismissDirection.horizontal;
    } else if (canDelete) {
      return DismissDirection.startToEnd;
    } else if (canEdit) {
      return DismissDirection.endToStart;
    } else {
      return DismissDirection.none;
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Dismissible(
      key: Key(itemKey),
      background: _buildDeleteBackground(context, width),
      secondaryBackground: _buildEditBackground(context, width),
      direction: _getDirection(),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          // Delete action
          if (canDelete && onDelete != null) {
            onDelete!();
          }
        } else if (direction == DismissDirection.endToStart) {
          // Edit action
          if (canEdit && onEdit != null) {
            onEdit!();
          }
        }
        return null; // Don't actually dismiss the item
      },
      child: child,
    );
  }

  Widget _buildDeleteBackground(BuildContext context, double width) {
    return Container(
      color: Colors.red,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: responsiveUi().IncreaseWidth(width) * 0.09,
              child: Center(
                child: Icon(
                  Icons.delete,
                  size: responsiveUi().adjustWidth(width) * 0.07,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            SizedBox(
              width: responsiveUi().IncreaseWidth(width) * 0.09,
              child: Center(
                child: Text(
                  'Delete',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: responsiveUi().adjustWidth(width) * 0.030,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildEditBackground(BuildContext context, double width) {
    return Container(
      color: Colors.green,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: responsiveUi().IncreaseWidth(width) * 0.09,
              child: Center(
                child: Icon(
                  Icons.edit,
                  size: responsiveUi().adjustWidth(width) * 0.07,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            SizedBox(
              width: responsiveUi().IncreaseWidth(width) * 0.09,
              child: Center(
                child: Text(
                  'Edit',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: responsiveUi().adjustWidth(width) * 0.030,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
