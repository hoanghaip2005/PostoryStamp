import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../supabase/auth_service.dart';
import '../theme/postory_theme.dart';
import '../widgets/common_widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final photos = [
      const _CollagePhoto(
        image:
            'https://images.unsplash.com/photo-1552225063-743926284120?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
        top: -12,
        left: -24,
        angle: -0.16,
        width: 150,
        height: 192,
      ),
      const _CollagePhoto(
        image:
            'https://images.unsplash.com/photo-1582457192123-6bced83a4810?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
        top: 24,
        right: -18,
        angle: 0.12,
        width: 132,
        height: 168,
      ),
      const _CollagePhoto(
        image:
            'https://images.unsplash.com/photo-1616340366593-280fd87e9c63?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
        bottom: 152,
        left: -8,
        angle: 0.1,
        width: 128,
        height: 164,
      ),
      const _CollagePhoto(
        image:
            'https://images.unsplash.com/photo-1673505413397-0cd0dc4f5854?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
        bottom: 74,
        right: -18,
        angle: -0.18,
        width: 142,
        height: 182,
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [PostoryColors.teal, PostoryColors.tealDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  backgroundBlendMode: BlendMode.overlay,
                  gradient: RadialGradient(
                    colors: [
                      PostoryColors.paper.withOpacity(0.08),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            for (final photo in photos)
              Positioned(
                top: photo.top,
                left: photo.left,
                right: photo.right,
                bottom: photo.bottom,
                child: Transform.rotate(
                  angle: photo.angle,
                  child: Container(
                    width: photo.width,
                    height: photo.height,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: PostoryColors.paper,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 12,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: PostoryImage(
                      imageRef: photo.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const Spacer(),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: PostoryColors.paper,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Text('📮', style: TextStyle(fontSize: 40)),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Postory',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: PostoryColors.paper,
                        letterSpacing: 1.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Mỗi khoảnh khắc là một tấm bưu thiếp nhỏ',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: PostoryColors.paper.withOpacity(0.82),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'gửi tới tương lai của bạn.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PostoryColors.paper.withOpacity(0.62),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        _MiniCard(
                          image:
                              'https://images.unsplash.com/photo-1552317440-c1f19b391c33?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200',
                          angle: -0.14,
                          height: 108,
                        ),
                        SizedBox(width: 12),
                        _MiniCard(
                          image:
                              'https://images.unsplash.com/photo-1740596261026-83a5f4ab68c8?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200',
                          angle: 0.04,
                          height: 126,
                        ),
                        SizedBox(width: 12),
                        _MiniCard(
                          image:
                              'https://images.unsplash.com/photo-1761344175797-047f049c9b32?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200',
                          angle: 0.16,
                          height: 108,
                        ),
                      ],
                    ),
                    const Spacer(),
                    PostoryPrimaryButton(
                      label: 'Bắt đầu hành trình ✨',
                      onPressed: () => Navigator.of(context).pushNamed('/auth'),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed('/auth?mode=login'),
                      child: const Text(
                        'Đã có tài khoản? Đăng nhập',
                        style: TextStyle(color: PostoryColors.paper),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CollagePhoto {
  const _CollagePhoto({
    required this.image,
    required this.angle,
    required this.width,
    required this.height,
    this.top,
    this.left,
    this.right,
    this.bottom,
  });

  final String image;
  final double angle;
  final double width;
  final double height;
  final double? top;
  final double? left;
  final double? right;
  final double? bottom;
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({
    required this.image,
    required this.angle,
    required this.height,
  });

  final String image;
  final double angle;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: 82,
        height: height,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: PostoryColors.paper,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 14,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: PostoryImage(imageRef: image, fit: BoxFit.cover),
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.initialLogin = false});

  final bool initialLogin;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool _loginMode;
  bool _showPassword = false;
  bool _forgotPassword = false;
  bool _isSubmitting = false;
  bool _isSendingResetLink = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loginMode = widget.initialLogin;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? PostoryColors.coral : PostoryColors.teal,
      ),
    );
  }

  String? _validateAuthForm() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final fullName = _nameController.text.trim();

    if (!_loginMode && fullName.isEmpty) {
      return 'Hãy nhập họ và tên để tạo tài khoản.';
    }

    if (email.isEmpty || !email.contains('@')) {
      return 'Hãy nhập email hợp lệ.';
    }

    if (password.length < 6) {
      return 'Mật khẩu cần ít nhất 6 ký tự.';
    }

    return null;
  }

  String _authErrorMessage(Object error) {
    if (error is AuthException) {
      final message = error.message.toLowerCase();

      if (message.contains('invalid login credentials')) {
        return 'Email hoặc mật khẩu chưa đúng.';
      }

      if (message.contains('email not confirmed')) {
        return 'Email này chưa được xác nhận. Hãy kiểm tra hộp thư rồi đăng nhập lại.';
      }

      if (message.contains('user already registered')) {
        return 'Email này đã được đăng ký.';
      }

      if (message.contains('password should be at least')) {
        return 'Mật khẩu cần ít nhất 6 ký tự.';
      }

      if (message.contains('unable to validate email')) {
        return 'Email chưa đúng định dạng.';
      }

      return error.message;
    }

    return 'Không thể kết nối tới Supabase lúc này. Hãy thử lại.';
  }

  Future<void> _submit() async {
    final validationError = _validateAuthForm();
    if (validationError != null) {
      _showMessage(validationError, isError: true);
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      if (_loginMode) {
        await appAuthService.signIn(
          email: _emailController.text,
          password: _passwordController.text,
        );

        if (!mounted) {
          return;
        }

        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/home', (route) => false);
        return;
      }

      final requiresEmailConfirmation = await appAuthService.signUp(
        email: _emailController.text,
        password: _passwordController.text,
        fullName: _nameController.text,
      );

      if (!mounted) {
        return;
      }

      if (requiresEmailConfirmation) {
        _showMessage(
          'Tài khoản đã được tạo. Hãy kiểm tra email để xác nhận rồi đăng nhập.',
        );
        setState(() => _loginMode = true);
      } else {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/home', (route) => false);
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(_authErrorMessage(error), isError: true);
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _sendResetPasswordEmail() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      _showMessage(
        'Hãy nhập email hợp lệ để nhận link đặt lại.',
        isError: true,
      );
      return;
    }

    setState(() => _isSendingResetLink = true);

    try {
      await appAuthService.sendPasswordResetEmail(email);

      if (!mounted) {
        return;
      }

      _showMessage('Mình đã gửi link đặt lại mật khẩu tới email của bạn.');
      setState(() => _forgotPassword = false);
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(_authErrorMessage(error), isError: true);
    } finally {
      if (mounted) {
        setState(() => _isSendingResetLink = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: PostoryColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: const CircleBorder(),
                    ),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: PostoryColors.teal,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('📮', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: 6),
                          Text(
                            'Postory',
                            style: textTheme.titleLarge?.copyWith(
                              color: PostoryColors.teal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                child: !_forgotPassword
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _loginMode
                                ? 'Chào mừng trở lại 👋'
                                : 'Tạo tài khoản mới ✨',
                            style: textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _loginMode
                                ? 'Đăng nhập để tiếp tục lưu giữ kỷ niệm'
                                : 'Bắt đầu hành trình lưu giữ khoảnh khắc',
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: 28),
                          if (!_loginMode) ...[
                            Text('Họ và tên', style: textTheme.titleMedium),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.person_outline_rounded),
                                hintText: 'Nguyễn Văn A',
                              ),
                            ),
                            const SizedBox(height: 18),
                          ],
                          Text('Email', style: textTheme.titleMedium),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.mail_outline_rounded),
                              hintText: 'example@email.com',
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text('Mật khẩu', style: textTheme.titleMedium),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _passwordController,
                            obscureText: !_showPassword,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(
                                Icons.lock_outline_rounded,
                              ),
                              hintText: '••••••••',
                              suffixIcon: IconButton(
                                onPressed: () => setState(
                                  () => _showPassword = !_showPassword,
                                ),
                                icon: Icon(
                                  _showPassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                ),
                              ),
                            ),
                          ),
                          if (_loginMode)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton(
                                onPressed: () =>
                                    setState(() => _forgotPassword = true),
                                child: const Text(
                                  'Quên mật khẩu?',
                                  style: TextStyle(color: PostoryColors.coral),
                                ),
                              ),
                            ),
                          const SizedBox(height: 18),
                          PostoryPrimaryButton(
                            label: _isSubmitting
                                ? _loginMode
                                      ? 'Đang đăng nhập...'
                                      : 'Đang tạo tài khoản...'
                                : _loginMode
                                ? 'Đăng nhập'
                                : 'Tạo tài khoản',
                            onPressed: _isSubmitting ? null : _submit,
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: TextButton(
                              onPressed: () =>
                                  setState(() => _loginMode = !_loginMode),
                              child: Text(
                                _loginMode
                                    ? 'Chưa có tài khoản? Đăng ký ngay'
                                    : 'Đã có tài khoản? Đăng nhập',
                                style: const TextStyle(
                                  color: PostoryColors.teal,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextButton.icon(
                            onPressed: () =>
                                setState(() => _forgotPassword = false),
                            icon: const Icon(Icons.arrow_back_rounded),
                            label: const Text('Quay lại'),
                            style: TextButton.styleFrom(
                              foregroundColor: PostoryColors.teal,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Quên mật khẩu 🔑',
                            style: textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Nhập email của bạn, chúng tôi sẽ gửi link đặt lại mật khẩu.',
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.mail_outline_rounded),
                              hintText: 'email@example.com',
                            ),
                          ),
                          const SizedBox(height: 22),
                          PostoryPrimaryButton(
                            label: _isSendingResetLink
                                ? 'Đang gửi link...'
                                : 'Gửi link đặt lại',
                            onPressed: _isSendingResetLink
                                ? null
                                : _sendResetPasswordEmail,
                          ),
                        ],
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('📮', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 8),
                  Text('🌸', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 8),
                  Text('📷', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 8),
                  Text('✉️', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
