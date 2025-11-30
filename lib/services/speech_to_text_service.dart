import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Import for Riverpod Notifier
import 'package:ledger_zero/services/nlp_service.dart';

/// Represents the state of the [SpeechToTextService].
///
/// Contains information about whether speech recognition is active,
/// the currently recognized text, any errors encountered, and
/// entities extracted by the NLP service.
class SpeechToTextServiceState {
  final bool isListening;
  final String spokenText;
  final String error;
  final Map<String, dynamic> extractedEntities;
  final String? listeningForField; // New: Tracks if STT is listening for a specific field

  SpeechToTextServiceState({
    this.isListening = false,
    this.spokenText = '',
    this.error = '',
    this.extractedEntities = const {},
    this.listeningForField, // Initialize new field
  });

  /// Creates a copy of this state with the given fields replaced by new values.
  SpeechToTextServiceState copyWith({
    bool? isListening,
    String? spokenText,
    String? error,
    Map<String, dynamic>? extractedEntities,
    String? listeningForField, // Include new field in copyWith
  }) {
    return SpeechToTextServiceState(
      isListening: isListening ?? this.isListening,
      spokenText: spokenText ?? this.spokenText,
      error: error ?? this.error,
      extractedEntities: extractedEntities ?? this.extractedEntities,
      listeningForField: listeningForField, // Copy new field
    );
  }
}

/// A Riverpod Notifier that manages speech-to-text functionality and integrates with NLP for entity extraction.
///
/// This service handles microphone permissions, initializes the speech recognition engine,
/// and processes recognized speech to extract relevant entities for the application.
class SpeechToTextService extends Notifier<SpeechToTextServiceState> {
  late SpeechToText _speechToText;
  late NlpService _nlpService;
  bool _speechEnabled = false;

  @override
  SpeechToTextServiceState build() {
    _speechToText = SpeechToText();
    _nlpService = NlpService(); // NlpService will get ref when extractEntities is called

    ref.onDispose(() {
      _nlpService.dispose(); // Dispose NlpService when the provider is disposed
    });

    // _initSpeech(); // Removed: Do not call side-effects in build

    return SpeechToTextServiceState();
  }

  /// Initializes the speech-to-text engine and requests microphone permission.
  ///
  /// Updates the service state with any errors encountered during initialization
  /// or if microphone permission is denied.
  Future<void> initSpeech() async { // Changed to public
    if (_speechEnabled) return; // Already initialized

    state = state.copyWith(error: ''); // Clear previous errors
    // Request microphone permission
    var status = await Permission.microphone.status;
    if (kDebugMode) {
      print('SpeechToTextService: Microphone permission status: $status');
    }
    if (!status.isGranted) {
      status = await Permission.microphone.request();
      if (kDebugMode) {
        print('SpeechToTextService: Microphone permission requested, new status: $status');
      }
    }

    if (status.isGranted) {
      try {
        _speechEnabled = await _speechToText.initialize(
          onError: (errorNotification) {
            state = state.copyWith(error: 'Error: ${errorNotification.errorMsg}');
            if (kDebugMode) {
              print('SpeechToTextService: onError: ${state.error}');
            }
          },
          onStatus: (String status) {
            if (status == 'listening') {
              state = state.copyWith(isListening: true);
            } else {
              state = state.copyWith(isListening: false);
            }
            if (kDebugMode) {
              print('SpeechToTextService: onStatus: $status');
            }
          },
        );
      } catch (e) {
        _speechEnabled = false;
        state = state.copyWith(error: 'Initialization failed: $e');
        if (kDebugMode) {
          print('SpeechToTextService: initialize exception: $e');
        }
      }

      if (!_speechEnabled) {
        state = state.copyWith(error: 'Speech recognition failed to initialize. Check Google App.');
        if (kDebugMode) {
          print('SpeechToTextService: initSpeech failed: initialize returned false. Is Google App installed?');
        }
      } else {
        if (kDebugMode) {
          print('SpeechToTextService: initSpeech successful.');
        }
      }
    } else {
      state = state.copyWith(error: 'Microphone permission denied');
      if (kDebugMode) {
        print('SpeechToTextService: initSpeech failed: Microphone permission denied.');
      }
    }
  }

  /// Starts listening for speech input.
  ///
  /// Clears previous spoken text and extracted entities. If speech recognition
  /// is enabled, it begins listening and updates the state with recognized words.
  /// Once a final result is obtained, it passes the text to [NlpService]
  /// for entity extraction.
  Future<void> startListening({String? fieldName}) async { // Modified to accept fieldName
    if (!_speechEnabled) {
      await initSpeech(); // Try to initialize if not already done
    }

    state = state.copyWith(
      spokenText: '', 
      error: '', 
      extractedEntities: {},
      listeningForField: fieldName, // Set the field we are listening for
    ); 
    
    if (_speechEnabled) {
      if (kDebugMode) {
        print('SpeechToTextService: Starting to listen for field: ${fieldName ?? "general"}...');
      }
      try {
        await _speechToText.listen(
          onResult: (result) async {
            final recognizedWords = result.recognizedWords;
            state = state.copyWith(spokenText: recognizedWords);
            if (result.finalResult) {
              // Pass the notifier's ref to NlpService for provider access
              final extracted = await _nlpService.extractEntities(recognizedWords, ref);
              state = state.copyWith(extractedEntities: extracted, listeningForField: null); // Clear listeningForField
            }
            if (kDebugMode) {
              print('SpeechToTextService: Recognized: $recognizedWords');
            }
          },
          listenFor: const Duration(seconds: 30), // Listen for up to 30 seconds
          pauseFor: const Duration(seconds: 5), // Pause for 5 seconds of silence
          listenOptions: SpeechListenOptions(partialResults: true),
        );
      } catch (e) {
        state = state.copyWith(error: 'Listen failed: $e');
      }
    } else {
      state = state.copyWith(error: 'Speech recognition not initialized or permission denied.');
      if (kDebugMode) {
        print('SpeechToTextService: startListening failed: Speech recognition not initialized or permission denied.');
      }
    }
  }

  /// Stops the current speech listening session.
  Future<void> stopListening() async {
    if (kDebugMode) {
      print('SpeechToTextService: Stopping listening...');
    }
    await _speechToText.stop();
  }

  /// Cancels the current speech listening session immediately.
  Future<void> cancelListening() async {
    if (kDebugMode) {
      print('SpeechToTextService: Cancelling listening...');
    }
    await _speechToText.cancel();
  }

  /// Returns `true` if the speech-to-text engine is available, `false` otherwise.
  bool get isAvailable => _speechToText.isAvailable;
}

