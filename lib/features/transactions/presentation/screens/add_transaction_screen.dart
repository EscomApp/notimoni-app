import 'dart:math';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:ivoire_finance/core/theme/app_colors.dart';
import 'package:ivoire_finance/core/utils/fcfa_formatter.dart';
import 'package:ivoire_finance/features/transactions/domain/entities/transaction_item.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/transaction_bloc.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/voice_input_bloc.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final speech = SpeechToText();
  final recorderController = RecorderController();
  bool manualMode = false;
  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();
  TransactionType type = TransactionType.expense;
  String selectedCategory = 'Alimentation';

  @override
  void dispose() {
    recorderController.dispose();
    amountCtrl.dispose();
    noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleVoice(bool listening) async {
    final voiceBloc = context.read<VoiceInputBloc>();
    if (!listening) {
      final ok = await speech.initialize();
      if (!ok || !mounted) return;
      voiceBloc.listening();
      await recorderController.record();
      await speech.listen(
        localeId: 'fr_FR',
        onResult: (result) {
          voiceBloc.updateRawText(result.recognizedWords);
        },
      );
    } else {
      await speech.stop();
      await recorderController.stop();
      if (!mounted) return;
      voiceBloc.stopAndParse(
        categoryKeywords: context
            .read<TransactionBloc>()
            .state
            .categoryKeywords,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TransactionBloc>().state;
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Voix')),
                ButtonSegment(value: true, label: Text('Manuel')),
              ],
              selected: {manualMode},
              onSelectionChanged: (set) =>
                  setState(() => manualMode = set.first),
            ),
            const SizedBox(height: 20),
            if (!manualMode)
              Expanded(child: _voiceContent())
            else
              Expanded(child: _manualContent(state)),
          ],
        ),
      ),
    );
  }

  Widget _voiceContent() {
    return BlocBuilder<VoiceInputBloc, VoiceInputState>(
      builder: (_, voiceState) {
        return Column(
          children: [
            const SizedBox(height: 12),
            Stack(
              alignment: Alignment.center,
              children: [
                if (voiceState.isListening)
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: Lottie.network(
                      'https://assets9.lottiefiles.com/packages/lf20_ydo1amjm.json',
                    ),
                  ),
                SizedBox(
                  width: 96,
                  height: 96,
                  child: FloatingActionButton.large(
                    backgroundColor: AppColors.action,
                    onPressed: () => _toggleVoice(voiceState.isListening),
                    child: Icon(
                      voiceState.isListening ? Icons.stop : Icons.mic,
                      size: 36,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AudioWaveforms(
              recorderController: recorderController,
              size: const Size(double.infinity, 70),
              waveStyle: const WaveStyle(
                waveColor: AppColors.accent,
                showMiddleLine: false,
                spacing: 6,
                waveThickness: 3,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              voiceState.rawText.isEmpty
                  ? 'Dites: "2000 garba" ou "j’ai reçu 50000 salaire"'
                  : voiceState.rawText,
            ),
            const SizedBox(height: 18),
            if (voiceState.parsedDraft != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${formatFcfa(voiceState.parsedDraft!.amount)} - ${voiceState.parsedDraft!.type.name} - ${voiceState.parsedDraft!.category}',
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: () {
                                final draft = voiceState.parsedDraft!;
                                context.read<TransactionBloc>().add(
                                  AddTransactionEvent(
                                    TransactionItem(
                                      id: _id(),
                                      type: draft.type,
                                      amount: draft.amount,
                                      category: draft.category,
                                      note: draft.note,
                                      date: draft.date,
                                    ),
                                  ),
                                );
                                Navigator.pop(context);
                              },
                              child: const Text('Confirmer'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () =>
                                context.read<VoiceInputBloc>().reset(),
                            child: const Text('Editer'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _manualContent(TransactionState state) {
    return ListView(
      children: [
        TextField(
          controller: amountCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Montant (FCFA)'),
        ),
        const SizedBox(height: 12),
        SegmentedButton<TransactionType>(
          segments: const [
            ButtonSegment(
              value: TransactionType.expense,
              label: Text('Depense'),
            ),
            ButtonSegment(value: TransactionType.income, label: Text('Revenu')),
          ],
          selected: {type},
          onSelectionChanged: (set) => setState(() => type = set.first),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: state.categories
              .map(
                (cat) => ChoiceChip(
                  label: Text(cat),
                  selected: selectedCategory == cat,
                  onSelected: (_) => setState(() => selectedCategory = cat),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: noteCtrl,
          decoration: const InputDecoration(labelText: 'Note'),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            context.read<TransactionBloc>().add(
              AddTransactionEvent(
                TransactionItem(
                  id: _id(),
                  type: type,
                  amount: double.tryParse(amountCtrl.text) ?? 0,
                  category: selectedCategory,
                  note: noteCtrl.text,
                  date: DateTime.now(),
                ),
              ),
            );
            Navigator.pop(context);
          },
          child: const Text('Sauvegarder'),
        ),
      ],
    );
  }
}

String _id() =>
    '${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(999)}';
