part of 'voice_input_bloc.dart';

class VoiceInputState extends Equatable {
  const VoiceInputState({
    required this.isListening,
    required this.rawText,
    this.parsedDraft,
  });

  const VoiceInputState.idle() : this(isListening: false, rawText: '');

  final bool isListening;
  final String rawText;
  final VoiceDraft? parsedDraft;

  VoiceInputState copyWith({
    bool? isListening,
    String? rawText,
    VoiceDraft? parsedDraft,
  }) {
    return VoiceInputState(
      isListening: isListening ?? this.isListening,
      rawText: rawText ?? this.rawText,
      parsedDraft: parsedDraft ?? this.parsedDraft,
    );
  }

  @override
  List<Object?> get props => [isListening, rawText, parsedDraft];
}

class VoiceDraft extends Equatable {
  const VoiceDraft({
    required this.type,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
  });

  final TransactionType type;
  final double amount;
  final String category;
  final String note;
  final DateTime date;

  @override
  List<Object?> get props => [type, amount, category, note, date];
}
