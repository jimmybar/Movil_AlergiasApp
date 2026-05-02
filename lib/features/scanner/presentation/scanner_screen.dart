import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:app_alergias/l10n/app_localizations.dart';
import '../../../core/providers/providers.dart';
import '../domain/scan_history_model.dart';
import '../../profile/domain/allergy_model.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  bool _isProcessing = false;
  final TextRecognizer _textRecognizer = TextRecognizer();

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    _cameraController = CameraController(
      cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _cameraController!.initialize();
    if (mounted) {
      setState(() {
        _isCameraInitialized = true;
      });
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _textRecognizer.close();
    super.dispose();
  }

  Future<void> _processImage() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized || _isProcessing) {
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    try {
      final image = await _cameraController!.takePicture();
      final inputImage = InputImage.fromFilePath(image.path);
      final recognizedText = await _textRecognizer.processImage(inputImage);

      _analyzeText(recognizedText.text);
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  void _analyzeText(String text) {
    final selectedAllergies = ref.read(allergiesProvider);
    final textLower = text.toLowerCase();
    
    bool isSafe = true;
    List<String> foundAllergens = [];

    // Simple keyword matching for demo purposes
    Map<AllergyType, List<String>> keywords = {
      AllergyType.dairy: ['leche', 'milk', 'queso', 'cheese', 'suero', 'whey', 'casein'],
      AllergyType.peanuts: ['maní', 'mani', 'peanut', 'cacahuate'],
      AllergyType.gluten: ['trigo', 'wheat', 'gluten', 'cebada', 'barley', 'centeno', 'rye'],
      AllergyType.soy: ['soya', 'soy', 'lecitina de soya'],
      AllergyType.eggs: ['huevo', 'egg', 'albúmina', 'albumin'],
      AllergyType.shellfish: ['camarón', 'shrimp', 'cangrejo', 'crab', 'marisco', 'shellfish'],
      AllergyType.nuts: ['nuez', 'nut', 'almendra', 'almond', 'avellana', 'hazelnut'],
    };

    for (var allergy in selectedAllergies) {
      final terms = keywords[allergy] ?? [];
      for (var term in terms) {
        if (textLower.contains(term)) {
          isSafe = false;
          foundAllergens.add(term);
          break;
        }
      }
    }

    final l10n = AppLocalizations.of(context)!;
    final title = isSafe ? l10n.safeProduct : l10n.unsafeProduct;
    final resultMsg = isSafe 
        ? "No se detectaron alérgenos conocidos en el texto." 
        : "Se encontraron posibles alérgenos: ${foundAllergens.join(', ')}";

    // Save to history
    final historyItem = ScanHistoryItem(
      productName: 'Producto escaneado',
      scannedText: text.isNotEmpty ? text : 'No se detectó texto',
      isSafe: isSafe,
      date: DateTime.now(),
    );
    ref.read(historyProvider.notifier).addHistoryItem(historyItem);

    // Show dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: TextStyle(color: isSafe ? Colors.green : Colors.red)),
        content: Text(resultMsg),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scannerTitle),
      ),
      body: _isCameraInitialized
          ? Stack(
              fit: StackFit.expand,
              children: [
                CameraPreview(_cameraController!),
                if (_isProcessing)
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.camera_alt, size: 28),
                      label: Text(l10n.takePicture, style: const TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: _isProcessing ? null : _processImage,
                    ),
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
