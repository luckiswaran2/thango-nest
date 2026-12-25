import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Clean high-contrast QR code container ready for room join payloads.
class QRCodeWidget extends StatelessWidget {
  const QRCodeWidget({
    super.key,
    required this.data,
    this.size = 200,
    this.caption,
  });

  final String data;
  final double size;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: QrImageView(
            data: data,
            size: size,
            backgroundColor: Colors.white,
            eyeStyle: const QrEyeStyle(
              eyeShape: QrEyeShape.circle,
              color: Color(0xFF1D171B),
            ),
            dataModuleStyle: const QrDataModuleStyle(
              dataModuleShape: QrDataModuleShape.circle,
              color: Color(0xFF1D171B),
            ),
          ),
        ),
        if (caption != null) ...[
          const SizedBox(height: 12),
          Text(caption!, style: textTheme.bodyMedium),
        ],
      ],
    );
  }
}
