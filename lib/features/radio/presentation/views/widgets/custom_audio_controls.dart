import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/themes/colors/app_colors.dart';

class AudioControls extends StatelessWidget {
  const AudioControls({
    super.key,
    required this.isPlaying,
    required this.isPaused,
    required this.isMuted,
    this.onPlayPressed,
    this.onStopPressed,
    this.onMutePressed,
    this.color = AppColors.black,
  });

  /// الصوت شغّال فعلًا
  final bool isPlaying;

  /// الصوت متوقف مؤقتًا (ممكن يكمّل)
  final bool isPaused;
  final bool isMuted;
  final VoidCallback? onPlayPressed;
  final VoidCallback? onStopPressed;
  final VoidCallback? onMutePressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isActive = isPlaying || isPaused;
    final stopColor = isActive ? color : color.withValues(alpha: 0.3);

    // الترتيب ثابت (تشغيل، إيقاف، صوت) في العربي والإنجليزي
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ControlButton(
            icon: isPlaying ? Icons.pause : Icons.play_arrow,
            tooltip: isPlaying ? 'Pause' : (isPaused ? 'Resume' : 'Play'),
            color: color,
            onPressed: onPlayPressed,
          ),
          _ControlButton(
            icon: Icons.stop,
            tooltip: 'Stop',
            color: stopColor,
            onPressed: isActive ? onStopPressed : null,
          ),
          _ControlButton(
            icon: isMuted ? Icons.volume_off : Icons.volume_up,
            tooltip: isMuted ? 'Unmute' : 'Mute',
            color: color,
            onPressed: onMutePressed,
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      padding: EdgeInsets.zero,
      constraints: BoxConstraints.tightFor(width: 48.w, height: 48.h),
      icon: Icon(icon, size: 40.h, color: color),
    );
  }
}
