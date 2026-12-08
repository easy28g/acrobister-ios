import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Официальные правила', style: AppText.h1),
              const SizedBox(height: 16),
              // Здесь текст правил. Обязательно разбейте на пункты для читаемости.
              
              const Text(
                '1. Общие положения\n'
                '1.1. Городской квест «ACROBISTER» (далее — Квест) проводится с целью проведения оффлайн соревнования\n'
                '1.2. Организатором Квеста является Azamat Duisheev\n\n'
                '2. Условия участия\n'
                '2.1. Для участия необходимо приобрести билет и активировать код в приложении\n'
                '2.2. Билет приобретается на сайте acrobister.com\n\n'
                '3. Механика Квеста\n'
                '3.1. Участники ищут припаркованный автомобиль\n'
                '3.2. Для подтверждения находки участник загружает фотографию в приложение ACROBISTER\n\n'
                '4. Призы и их вручение\n'
                '4.1. Победители определяются по времени отправки фото автомобиля\n'
                '4.2. Призы вручаются победителю на месте финальной точки\n\n'
                '5. Сроки проведения\n'
                '5.1. Квест проводится с начала запуска квеста на сайте acrobister.com\n\n'
                '6. Заключительные положения\n'
                '6.1. Организатор оставляет за собой право вносить изменения в правила\n\n'
                '7. Отказ от ответственности\n'
                '7.1. Apple Inc. не является спонсором, организатором или участником данного Квеста и не несет ответственности за его проведение, призы или любые связанные с ним действия.',
                style: AppText.body,
              ),
              
              const SizedBox(height: 32),
              
              // Требование Apple (выделено жирным/цветом, чтобы не пропустили)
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
                        'Apple не является спонсором, организатором или участником данного конкурса/мероприятия/квеста с призами.',
                        style: TextStyle(fontWeight: FontWeight.bold, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              // Кнопка «Понятно» / закрыть
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => context.pop(),
                  child: const Text('Закрыть'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}