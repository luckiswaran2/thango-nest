import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Camera QR scanner that parses `thangonest://room/CODE` or plain 6-char codes.
class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  bool _handled = false;

  String? _extractCode(String raw) {
    final cleaned = raw.trim();
    final match = RegExp(
      r'room/([A-Za-z0-9]{6})',
      caseSensitive: false,
    ).firstMatch(cleaned);
    if (match != null) return match.group(1)!.toUpperCase();
    final plain = cleaned.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (plain.length == 6) return plain;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Room QR Code')),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            onDetect: (capture) {
              if (_handled) return;
              for (final barcode in capture.barcodes) {
                final raw = barcode.rawValue;
                if (raw == null) continue;
                final code = _extractCode(raw);
                if (code != null) {
                  _handled = true;
                  Navigator.of(context).pop(code);
                  return;
                }
              }
            },
            errorBuilder: (context, error) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.videocam_off_rounded, size: 48),
                      const SizedBox(height: 12),
                      Text(
                        'Camera unavailable (${error.errorCode.name}). Enter the 6-character code manually.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Back to Join Screen'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Center(
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: Colors.white, width: 3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
