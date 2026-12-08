import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:confetti/confetti.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../events/presentation/providers/events_provider.dart';
import 'invitation_sheet.dart';
import 'providers/tickets_provider.dart';

class EnterCodeScreen extends ConsumerStatefulWidget {
  final String? eventId;
  const EnterCodeScreen({super.key, this.eventId});

  @override
  ConsumerState<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends ConsumerState<EnterCodeScreen> {
  final _code = TextEditingController();
  bool _loading = false;
  String? _error;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _code.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _activate() async {
    final code = _code.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Введите код приглашения');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final ticket = await ref.read(ticketsRepositoryProvider).activate(code);

      ref.invalidate(myTicketsProvider);
      ref.invalidate(activatedCodesProvider);
      ref.invalidate(eventDaysProvider);

      if (!mounted) return;

      // Конфетти 🎉
      _confettiController.play();

      await InvitationSheet.show(context, ticket);

      if (!mounted) return;
      context.pushReplacement('/events/${ticket.eventId}');
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Код приглашения'),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  Text('Введите код', style: AppText.h1),
                  const SizedBox(height: 10),
                  Text(
                    'После оплаты на сайте вам на почту приходит код приглашения. '
                    'Введите его здесь, чтобы открыть карты зон и участвовать в квесте.',
                    style: AppText.soft,
                  ),
                  const SizedBox(height: 24),
                  AppTextField(
                    controller: _code,
                    hint: 'ACRO-XXXX-XXXX',
                    icon: Icons.confirmation_number_outlined,
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.error_outline, size: 18, color: AppColors.danger),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(_error!,
                              style: const TextStyle(color: AppColors.danger, fontSize: 13)),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 24),
                  GradientButton(
                    label: 'АКТИВИРОВАТЬ',
                    loading: _loading,
                    onPressed: _activate,
                  ),
                  TextButton(
                    onPressed: () => context.push('/rules'),
                    child: const Text('Ознакомиться с правилами квеста'),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF4F9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, size: 20, color: AppColors.inkSoft),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Код действует только на одном устройстве. '
                            'Не передавайте его другим участникам.',
                            style: AppText.soft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Конфетти
        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            emissionFrequency: 0.05,
            numberOfParticles: 30,
            gravity: 0.2,
            colors: const [
              AppColors.primary,
              AppColors.teal,
              Colors.amber,
              Colors.pinkAccent,
            ],
          ),
        ),
      ],
    );
  }
}