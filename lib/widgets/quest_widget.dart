import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestWidget extends StatelessWidget {
  final Map<String, dynamic> questData;
  final VoidCallback onTap;

  const QuestWidget({
    super.key,
    required this.questData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool complete = questData['complete'] as bool;
    final String title = questData['title'] as String;
    final String rank = questData['rank'] as String;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1A0B2E).withOpacity(0.8),
            const Color(0xFF0D0221).withOpacity(0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: complete ? Colors.green.withOpacity(0.5) : colorScheme.primary.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: complete ? Colors.green.withOpacity(0.1) : colorScheme.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: complete ? Colors.green : colorScheme.primary,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    complete ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: complete ? Colors.green : colorScheme.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title, 
                        style: GoogleFonts.outfit(
                          textStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: complete ? Colors.white.withOpacity(0.4) : Colors.white,
                            decoration: complete ? TextDecoration.lineThrough : null,
                            decorationColor: colorScheme.secondary,
                            decorationThickness: 2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.star, size: 14, color: colorScheme.primary),
                          const SizedBox(width: 6),
                          Text(
                            "Rank: $rank",
                            style: GoogleFonts.outfit(
                              textStyle: TextStyle(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary.withOpacity(0.1),
                    foregroundColor: colorScheme.primary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: colorScheme.primary.withOpacity(0.5)),
                    ),
                  ),
                  child: Text(
                    "Details",
                    style: GoogleFonts.outfit(
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
