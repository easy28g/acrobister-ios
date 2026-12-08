import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/gradient_button.dart';
import '../data/upload_repository.dart';

final _uploadRepoProvider = Provider((ref) => UploadRepository());

class UploadFindScreen extends ConsumerStatefulWidget {
  final String eventId;
  const UploadFindScreen({super.key, required this.eventId});
  @override
  ConsumerState<UploadFindScreen> createState() => _UploadFindScreenState();
}

class _UploadFindScreenState extends ConsumerState<UploadFindScreen> {
  File? _photo;
  bool _loading = false;

  Future<void> _pick(ImageSource source) async {
    final picked = await ImagePicker()
        .pickImage(source: source, imageQuality: 85, maxWidth: 1600);
    if (picked != null) setState(() => _photo = File(picked.path));
  }

  Future<void> _send() async {
    if (_photo == null) return;
    setState(() => _loading = true);
    try {
      await ref.read(_uploadRepoProvider).uploadFind(widget.eventId, _photo!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Фото отправлено на проверку'),
            backgroundColor: AppColors.success));
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$e'), backgroundColor: AppColors.danger));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: BackButton(onPressed: () => context.pop()),
          title: const Text('Я нашёл приз')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Сфотографируйте найденный автомобиль', style: AppText.h1),
              const SizedBox(height: 8),
              const Text(
                  'Организатор проверит фото и подтвердит победу. Убедитесь, '
                  'что машина и её окружение хорошо видны.',
                  style: AppText.soft),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDF1F5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.line),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _photo == null
                      ? const Center(
                          child: Icon(Icons.photo_camera_outlined,
                              size: 48, color: AppColors.inkSoft))
                      : Image.file(_photo!, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                      child: OutlinedButton.icon(
                          onPressed: () => _pick(ImageSource.camera),
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Камера'))),
                  const SizedBox(width: 12),
                  Expanded(
                      child: OutlinedButton.icon(
                          onPressed: () => _pick(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library),
                          label: const Text('Галерея'))),
                ],
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: 'ОТПРАВИТЬ',
                loading: _loading,
                onPressed: _photo == null ? null : _send,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
