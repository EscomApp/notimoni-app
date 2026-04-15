import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivoire_finance/features/transactions/domain/entities/transaction_item.dart';

part 'voice_input_state.dart';

class VoiceInputBloc extends Cubit<VoiceInputState> {
  VoiceInputBloc() : super(const VoiceInputState.idle());

  void listening() => emit(state.copyWith(isListening: true));

  void updateRawText(String text) => emit(state.copyWith(rawText: text));

  void stopAndParse({required Map<String, List<String>> categoryKeywords}) {
    final parsed = parseVoiceCommand(state.rawText, categoryKeywords);
    emit(state.copyWith(isListening: false, parsedDraft: parsed));
  }

  void reset() => emit(const VoiceInputState.idle());
}

VoiceDraft parseVoiceCommand(
  String input,
  Map<String, List<String>> categoryKeywords,
) {
  final normalized = input.toLowerCase().trim();
  final amountMatch = RegExp(r'(\d+)').firstMatch(normalized);
  final amount = double.tryParse(amountMatch?.group(1) ?? '') ?? 0;

  final incomeKeywords = [
    'recu',
    'reçu',
    'envoye',
    'envoyé',
    'salaire',
    'bonus',
    'vente',
  ];
  final isIncome = incomeKeywords.any(normalized.contains);

  DateTime date = DateTime.now();
  if (normalized.contains('hier')) {
    date = DateTime.now().subtract(const Duration(days: 1));
  }

  String category = isIncome ? 'Salaire' : 'Alimentation';
  for (final entry in categoryKeywords.entries) {
    if (entry.value.any(normalized.contains)) {
      category = entry.key;
      break;
    }
  }

  return VoiceDraft(
    type: isIncome ? TransactionType.income : TransactionType.expense,
    amount: amount,
    category: category,
    note: input,
    date: date,
  );
}
