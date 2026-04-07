import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/mock_data.dart';
import '../models/postory_models.dart';
import '../theme/postory_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/moment_card.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key, this.startOnGallery = false});

  final bool startOnGallery;

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final ImagePicker _imagePicker = ImagePicker();

  late bool _galleryMode;
  bool _flashOn = false;
  bool _loading = false;
  CardType _selectedType = CardType.postcard;
  String? _selectedImageRef;

  @override
  void initState() {
    super.initState();
    _galleryMode = widget.startOnGallery;
  }

  String get _activeImageRef => _selectedImageRef ?? galleryImages.first;

  Future<void> _pickImage(ImageSource source) async {
    setState(() => _loading = true);
    try {
      final file = await _imagePicker.pickImage(
        source: source,
        imageQuality: 90,
      );
      if (!mounted) {
        return;
      }
      if (file != null) {
        setState(() => _selectedImageRef = file.path);
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _openPreview() {
    final img = Uri.encodeComponent(_activeImageRef);
    Navigator.of(
      context,
    ).pushNamed('/preview?img=$img&type=${_selectedType.slug}');
  }

  @override
  Widget build(BuildContext context) {
    final typeInfo = cardTypes.firstWhere((item) => item.type == _selectedType);
    return Scaffold(
      backgroundColor: const Color(0xFF101114),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white10,
                    ),
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => setState(() => _flashOn = !_flashOn),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white10,
                    ),
                    icon: Icon(
                      _flashOn
                          ? Icons.flash_on_rounded
                          : Icons.flash_off_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _ModeButton(
                        label: 'Camera',
                        icon: Icons.photo_camera_outlined,
                        active: !_galleryMode,
                        onTap: () => setState(() => _galleryMode = false),
                      ),
                    ),
                    Expanded(
                      child: _ModeButton(
                        label: 'Gallery',
                        icon: Icons.image_outlined,
                        active: _galleryMode,
                        onTap: () => setState(() => _galleryMode = true),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.08),
                            Colors.white.withOpacity(0.02),
                          ],
                        ),
                      ),
                      child: Column(
                        children: [
                          AspectRatio(
                            aspectRatio: 0.76,
                            child: MomentCardFrame(
                              cardType: _selectedType,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  FilteredPhoto(
                                    imageRef: _activeImageRef,
                                    option: photoFilters.first,
                                  ),
                                  if (_loading)
                                    Container(
                                      color: Colors.black38,
                                      alignment: Alignment.center,
                                      child: const CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    ),
                                  Positioned(
                                    left: 16,
                                    right: 16,
                                    bottom: 16,
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.42),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${_selectedType.emoji} ${typeInfo.name}',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              typeInfo.detail,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(
                                                  0.72,
                                                ),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () =>
                                      _pickImage(ImageSource.camera),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    side: BorderSide(
                                      color: Colors.white.withOpacity(0.12),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                  ),
                                  icon: const Icon(Icons.photo_camera_outlined),
                                  label: const Text('Chụp ảnh mới'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () =>
                                      _pickImage(ImageSource.gallery),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    side: BorderSide(
                                      color: Colors.white.withOpacity(0.12),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                  ),
                                  icon: const Icon(Icons.collections_outlined),
                                  label: const Text('Chọn từ máy'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Kiểu card',
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 48,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final item = cardTypes[index];
                          final active = item.type == _selectedType;
                          return FilterChip(
                            selected: active,
                            onSelected: (_) =>
                                setState(() => _selectedType = item.type),
                            showCheckmark: false,
                            avatar: Text(item.type.emoji),
                            label: Text(item.name),
                            selectedColor: PostoryColors.paper,
                            backgroundColor: Colors.white10,
                            labelStyle: TextStyle(
                              color: active
                                  ? PostoryColors.ink
                                  : Colors.white70,
                              fontWeight: active
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                            side: BorderSide(
                              color: active
                                  ? PostoryColors.coral
                                  : Colors.transparent,
                              width: 1.4,
                            ),
                          );
                        },
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemCount: cardTypes.length,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${typeInfo.name} · ${typeInfo.description}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            typeInfo.detail,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.72),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: typeInfo.tags
                                .map(
                                  (tag) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white10,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      tag,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                    if (_galleryMode) ...[
                      const SizedBox(height: 18),
                      Text(
                        'Ảnh gợi ý từ figmamake',
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 12),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: galleryImages.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 0.82,
                            ),
                        itemBuilder: (context, index) {
                          final image = galleryImages[index];
                          final selected = image == _activeImageRef;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedImageRef = image),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: selected
                                      ? PostoryColors.coral
                                      : Colors.white10,
                                  width: selected ? 2 : 1,
                                ),
                              ),
                              child: PostoryImage(
                                imageRef: image,
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
              child: PostoryPrimaryButton(
                label: 'Tiếp tục chỉnh thẻ',
                icon: Icons.arrow_forward_rounded,
                onPressed: _openPreview,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({
    super.key,
    required this.imageRef,
    required this.initialType,
  });

  final String imageRef;
  final CardType initialType;

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  late CardType _selectedType;
  int _selectedFilter = 0;

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
  }

  void _continue() {
    final img = Uri.encodeComponent(
      widget.imageRef.isEmpty ? galleryImages.first : widget.imageRef,
    );
    Navigator.of(
      context,
    ).pushNamed('/create?img=$img&type=${_selectedType.slug}');
  }

  @override
  Widget build(BuildContext context) {
    final imageRef = widget.imageRef.isEmpty
        ? galleryImages.first
        : widget.imageRef;
    return Scaffold(
      backgroundColor: const Color(0xFF141418),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white10,
                    ),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Chỉnh sửa thẻ',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: Colors.white),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _continue,
                    child: const Row(
                      children: [
                        Text(
                          'Tiếp',
                          style: TextStyle(color: PostoryColors.coral),
                        ),
                        SizedBox(width: 2),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: PostoryColors.coral,
                          size: 15,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 340),
                        child: MomentCardFrame(
                          cardType: _selectedType,
                          child: SizedBox(
                            height: 320,
                            child: FilteredPhoto(
                              imageRef: imageRef,
                              option: photoFilters[_selectedFilter],
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        _ToolButton(icon: Icons.crop_outlined, label: 'Cắt'),
                        _ToolButton(
                          icon: Icons.rotate_left_rounded,
                          label: 'Xoay',
                        ),
                        _ToolButton(icon: Icons.tune_rounded, label: 'Chỉnh'),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Kiểu thẻ',
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 92,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: cardTypes.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final type = cardTypes[index];
                          final selected = type.type == _selectedType;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedType = type.type),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: 78,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? PostoryColors.coral
                                    : Colors.white10,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    type.type.emoji,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    type.name,
                                    style: TextStyle(
                                      color: selected
                                          ? Colors.white
                                          : Colors.white70,
                                      fontSize: 11,
                                      fontWeight: selected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Bộ lọc',
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 98,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: photoFilters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final filter = photoFilters[index];
                          final selected = index == _selectedFilter;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedFilter = index),
                            child: Column(
                              children: [
                                Container(
                                  width: 64,
                                  height: 64,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: selected
                                          ? PostoryColors.coral
                                          : Colors.transparent,
                                      width: 2.5,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: FilteredPhoto(
                                      imageRef: imageRef,
                                      option: filter,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  filter.name,
                                  style: TextStyle(
                                    color: selected
                                        ? PostoryColors.coral
                                        : Colors.white60,
                                    fontSize: 11,
                                    fontWeight: selected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: PostoryPrimaryButton(
                label: 'Tiếp tục tạo thẻ',
                icon: Icons.arrow_forward_rounded,
                onPressed: _continue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CreateCardScreen extends StatefulWidget {
  const CreateCardScreen({
    super.key,
    required this.imageRef,
    required this.cardType,
  });

  final String imageRef;
  final CardType cardType;

  @override
  State<CreateCardScreen> createState() => _CreateCardScreenState();
}

class _CreateCardScreenState extends State<CreateCardScreen> {
  final TextEditingController _captionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  String? _selectedMood;
  String _selectedCollection = '';
  String _privacy = 'friends';

  @override
  void dispose() {
    _captionController.dispose();
    _locationController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PostoryColors.background,
      appBar: AppBar(
        backgroundColor: PostoryColors.paper,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text('Tạo Moment Card'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil('/home', (route) => false),
            child: const Text(
              'Lưu nháp',
              style: TextStyle(color: PostoryColors.muted),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: PostoryPrimaryButton(
            label: 'Chia sẻ kỷ niệm ✨',
            onPressed: () => Navigator.of(context).pushNamed('/share'),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 70,
                      height: 92,
                      child: FilteredPhoto(
                        imageRef: widget.imageRef.isEmpty
                            ? galleryImages.first
                            : widget.imageRef,
                        option: photoFilters.first,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.cardType.emoji} ${widget.cardType.label} Card',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: PostoryColors.teal),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Thêm thông tin để hoàn thiện kỷ niệm',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FormLabel(title: 'Caption', subtitle: '(tuỳ chọn)'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _captionController,
                    onChanged: (_) => setState(() {}),
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Khoảnh khắc này là...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${_captionController.text.length}/200',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFAAAAAA),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _FormLabel(title: 'Cảm xúc'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: moods
                        .map(
                          (mood) => ChoiceChip(
                            label: Text(mood),
                            selected: _selectedMood == mood,
                            onSelected: (_) {
                              setState(
                                () => _selectedMood = _selectedMood == mood
                                    ? null
                                    : mood,
                              );
                            },
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                  const _FormLabel(title: 'Địa điểm'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _locationController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.place_outlined),
                      hintText: 'Thêm địa điểm...',
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _FormLabel(title: 'Bộ sưu tập'),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 46,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: collections.length + 1,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return ChoiceChip(
                            label: const Text('Không'),
                            selected: _selectedCollection.isEmpty,
                            onSelected: (_) =>
                                setState(() => _selectedCollection = ''),
                          );
                        }
                        final collection = collections[index - 1];
                        return ChoiceChip(
                          label: Text(collection.name),
                          selected: _selectedCollection == collection.name,
                          onSelected: (_) => setState(
                            () => _selectedCollection = collection.name,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _FormLabel(title: 'Ghi chú riêng tư'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _noteController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.description_outlined),
                      hintText: 'Chỉ mình bạn thấy...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _FormLabel(title: 'Quyền riêng tư'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _PrivacyButton(
                          label: '🌍 Công khai',
                          selected: _privacy == 'public',
                          onTap: () => setState(() => _privacy = 'public'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _PrivacyButton(
                          label: '👥 Bạn bè',
                          selected: _privacy == 'friends',
                          onTap: () => setState(() => _privacy = 'friends'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _PrivacyButton(
                          label: '🔒 Riêng tư',
                          selected: _privacy == 'private',
                          onTap: () => setState(() => _privacy = 'private'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShareScreen extends StatefulWidget {
  const ShareScreen({super.key});

  @override
  State<ShareScreen> createState() => _ShareScreenState();
}

class _ShareScreenState extends State<ShareScreen> {
  String _privacy = 'friends';
  bool _shared = false;
  final Set<String> _selectedFriends = <String>{};

  Future<void> _share() async {
    setState(() => _shared = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) {
      return;
    }
    Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final friends = mockUsers.where((user) => user.isFriend).toList();

    if (_shared) {
      return Scaffold(
        backgroundColor: PostoryColors.paper,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 92,
                height: 92,
                decoration: const BoxDecoration(
                  color: PostoryColors.success,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 48,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Kỷ niệm đã được lưu giữ! ✨',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Moment Card của bạn đã được chia sẻ thành công',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: PostoryColors.background,
      appBar: AppBar(
        backgroundColor: PostoryColors.paper,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text('Chia sẻ kỷ niệm'),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: PostoryPrimaryButton(
            label: _privacy == 'private'
                ? 'Lưu kỷ niệm 🔒'
                : 'Xác nhận chia sẻ ✨',
            onPressed: _share,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Phạm vi chia sẻ',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...[
              (
                'friends',
                '👥',
                'Tất cả bạn bè',
                'Chia sẻ lên timeline của bạn bè',
              ),
              ('select', '✉️', 'Chọn bạn bè', 'Chỉ gửi cho người được chọn'),
              ('private', '🔒', 'Chỉ mình tôi', 'Lưu riêng tư, không chia sẻ'),
            ].map((item) {
              final selected = _privacy == item.$1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => setState(() => _privacy = item.$1),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: selected ? PostoryColors.paper : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: selected
                            ? PostoryColors.teal
                            : PostoryColors.mutedLight,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(item.$2, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.$3,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.$4,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        if (selected)
                          const CircleAvatar(
                            radius: 10,
                            backgroundColor: PostoryColors.teal,
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (_privacy == 'select') ...[
              const SizedBox(height: 10),
              Text(
                'Chọn bạn bè',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ...friends.map((friend) {
                final selected = _selectedFriends.contains(friend.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selectedFriends.remove(friend.id);
                        } else {
                          _selectedFriends.add(friend.id);
                        }
                      });
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: selected ? PostoryColors.paper : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: selected
                              ? PostoryColors.teal
                              : PostoryColors.mutedLight,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          PostoryImage(
                            imageRef: friend.avatarUrl,
                            width: 42,
                            height: 42,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  friend.name,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                Text(
                                  friend.username,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected
                                  ? PostoryColors.teal
                                  : Colors.transparent,
                              border: Border.all(
                                color: selected
                                    ? PostoryColors.teal
                                    : PostoryColors.mutedLight,
                                width: 1.6,
                              ),
                            ),
                            child: selected
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 14,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: active ? PostoryColors.ink : Colors.white70,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: active ? PostoryColors.ink : Colors.white70,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(999),
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 11),
        ),
      ],
    );
  }
}

class _FormLabel extends StatelessWidget {
  const _FormLabel({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        if (subtitle != null) ...[
          const SizedBox(width: 6),
          Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
        ],
      ],
    );
  }
}

class _PrivacyButton extends StatelessWidget {
  const _PrivacyButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? PostoryColors.teal : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? PostoryColors.teal : PostoryColors.mutedLight,
            width: 1.4,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? Colors.white : PostoryColors.muted,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class FilteredPhoto extends StatelessWidget {
  const FilteredPhoto({
    super.key,
    required this.imageRef,
    required this.option,
    this.borderRadius,
  });

  final String imageRef;
  final PhotoFilterOption option;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    Widget child = PostoryImage(
      imageRef: imageRef,
      fit: BoxFit.cover,
      borderRadius: borderRadius,
    );

    if (option.matrix != null) {
      child = ColorFiltered(
        colorFilter: ColorFilter.matrix(option.matrix!),
        child: child,
      );
    }

    if (option.overlayOpacity > 0) {
      child = Stack(
        fit: StackFit.expand,
        children: [
          child,
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                color: option.overlayColor.withOpacity(option.overlayOpacity),
                borderRadius: borderRadius,
              ),
            ),
          ),
        ],
      );
    }

    return child;
  }
}

class PhotoFilterOption {
  const PhotoFilterOption({
    required this.name,
    this.matrix,
    this.overlayColor = Colors.transparent,
    this.overlayOpacity = 0,
  });

  final String name;
  final List<double>? matrix;
  final Color overlayColor;
  final double overlayOpacity;
}

const List<PhotoFilterOption> photoFilters = [
  PhotoFilterOption(name: 'Gốc'),
  PhotoFilterOption(
    name: 'Ấm',
    matrix: _sepiaMatrix,
    overlayColor: Color(0xFFFFA76C),
    overlayOpacity: 0.10,
  ),
  PhotoFilterOption(
    name: 'Retro',
    matrix: _sepiaMatrix,
    overlayColor: Color(0xFFC89A5B),
    overlayOpacity: 0.16,
  ),
  PhotoFilterOption(
    name: 'Film',
    matrix: _grayscaleMatrix,
    overlayColor: Color(0xFF2A2A2A),
    overlayOpacity: 0.12,
  ),
  PhotoFilterOption(
    name: 'Faded',
    overlayColor: Color(0xFFFFFFFF),
    overlayOpacity: 0.10,
  ),
  PhotoFilterOption(
    name: 'Cool',
    overlayColor: Color(0xFF6FA5FF),
    overlayOpacity: 0.12,
  ),
];

const List<double> _grayscaleMatrix = [
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0,
  0,
  0,
  1,
  0,
];

const List<double> _sepiaMatrix = [
  0.393,
  0.769,
  0.189,
  0,
  0,
  0.349,
  0.686,
  0.168,
  0,
  0,
  0.272,
  0.534,
  0.131,
  0,
  0,
  0,
  0,
  0,
  1,
  0,
];
