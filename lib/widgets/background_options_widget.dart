import 'package:flutter/material.dart';
import 'package:background_replacement/models/background_option.dart';
import 'package:background_replacement/utils/constants.dart';

class BackgroundOptionsWidget extends StatelessWidget {
  final BackgroundOption selectedBackground;
  final Function(BackgroundOption) onBackgroundSelected;
  final bool disabled;

  const BackgroundOptionsWidget({
    super.key,
    required this.selectedBackground,
    required this.onBackgroundSelected,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: backgroundOptions.length,
      itemBuilder: (context, index) {
        final option = backgroundOptions[index];
        final isSelected = option.id == selectedBackground.id;
        final isDisabled = disabled && option.type != BackgroundType.transparent;

        return GestureDetector(
          onTap: isDisabled ? null : () => onBackgroundSelected(option),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              color: isSelected ? Colors.blue[50] : Colors.white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Thumbnail
                Container(
                  width: 60,
                  height: 60,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: option.type == BackgroundType.color
                        ? _getColorFromString(option.value)
                        : Colors.transparent,
                    image: option.type == BackgroundType.image
                        ? DecorationImage(
                            image: NetworkImage(option.thumbnail),
                            fit: BoxFit.cover,
                          )
                        : option.type == BackgroundType.transparent
                            ? const DecorationImage(
                                image: AssetImage('assets/images/transparent.png'),
                                fit: BoxFit.cover,
                              )
                            : null,
                  ),
                  child: isDisabled && option.type != BackgroundType.transparent
                      ? Container(
                          color: Colors.black.withOpacity(0.5),
                          child: const Center(
                            child: Icon(
                              Icons.lock,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        )
                      : null,
                ),
                
                // Name
                Text(
                  option.name,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDisabled ? Colors.grey : Colors.black,
                  ),
                ),
                
                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    color: Colors.blue,
                    size: 16,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getColorFromString(String colorString) {
    try {
      return Color(int.parse(colorString.replaceFirst('#', '0xFF')));
    } catch (e) {
      if (colorString.contains('gradient')) {
        return Colors.purple;
      }
      return Colors.white;
    }
  }
}