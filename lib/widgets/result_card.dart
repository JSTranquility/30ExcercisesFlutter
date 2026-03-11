import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ResultCard extends StatelessWidget {
  final String result;
  final bool isError;
  final IconData? icon;

  const ResultCard({
    super.key,
    required this.result,
    this.isError = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isEmptyResult = result.isEmpty;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isError 
            ? AppTheme.errorColor.withOpacity(0.3)
            : AppTheme.successColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      color: isError 
        ? AppTheme.errorColor.withOpacity(0.05)
        : AppTheme.successColor.withOpacity(0.05),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: isEmptyResult
          ? Center(
              child: Text(
                'Los resultados aparecerán aquí',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppTheme.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Icon(
                      icon,
                      color: isError 
                        ? AppTheme.errorColor 
                        : AppTheme.successColor,
                      size: 28,
                    ),
                  ),
                Text(
                  result,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: isError
                      ? AppTheme.errorColor
                      : AppTheme.textColor,
                    fontWeight: FontWeight.w600,
                    height: 1.6,
                  ),
                ),
              ],
            ),
      ),
    );
  }
}
