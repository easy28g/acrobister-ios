import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/gradient_button.dart';

class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: const Text('Правила квеста'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Шапка экрана
              Text('Официальные правила', style: AppText.h1),
              const SizedBox(height: 8),
              Text(
                'Пожалуйста, ознакомьтесь с правилами перед началом участия в городском квесте ACROBISTER.',
                style: AppText.soft,
              ),
              const SizedBox(height: 24),

              // 2. Дисклеймер (Обязательно для Apple)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade700),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.amber),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Apple не является спонсором, организатором или участником данного конкурса/мероприятия с призами.',
                        style:
                            TextStyle(fontWeight: FontWeight.bold, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Список правил (Аккордеон)
              const _RuleSection(
                title: '1. Общие положения',
                content:
                    '1.1. Городской квест «ACROBISTER» (далее — Квест) проводится с целью проведения розыгрыша автомобиля.\n'
                    '1.2. Организатором Квеста является Azamat Duisheev.\n'
                    '1.3. Участие в Квесте означает полное согласие с настоящими Правилами.',
              ),
              const _RuleSection(
                title: '2. Условия участия',
                content:
                    '2.1. Для участия необходимо приобрести билет на сайте acrobister.com и активировать код в приложении.\n'
                    '2.2. Код действует только на одном устройстве.\n'
                    '2.3. Участники несут ответственность за сохранность своего кода.',
              ),
              const _RuleSection(
                title: '3. Механика Квеста',
                content:
                    '3.1. Участники ищут припаркованный автомобили на карте.\n'
                    '3.2. Для подтверждения находки участник загружает фотографию через приложение.\n'
                    '3.3. Организатор проверяет фото и подтверждает победу.',
              ),
              const _RuleSection(
                title: '4. Призы и их вручение',
                content: '4.1. Победитель будет тем, кто первый отправит фото указанного автомобиля.\n'
                    '4.2. Приз вручается на том же месте сразу, где было сделанно фото автомобиля.\n'
                    '4.3. Призы не подлежат замене на денежный эквивалент.',
              ),
              const _RuleSection(
                title: '5. Сроки проведения',
                content: '5.1. Квест проводится с момента объявления о начале игры.\n'
                    '5.2. Организатор оставляет за собой право изменять сроки, уведомив участников.',
              ),

              const SizedBox(height: 32),

              // 4. Кнопка "На главную" с эффектом нажатия
              PressableScale(
                onTap: () => context.push('/enter-code'),
                child: Container(
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: const Text('ВВЕСТИ КОД', style: AppText.button),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Карточка с раскрывающимся текстом (Аккордеон)
class _RuleSection extends StatelessWidget {
  final String title;
  final String content;

  const _RuleSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        // Убираем стандартные линии ExpansionTile
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            title,
            style: AppText.title.copyWith(color: AppColors.ink),
          ),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.inkSoft,
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              content,
              style:
                  AppText.body.copyWith(color: AppColors.inkSoft, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
