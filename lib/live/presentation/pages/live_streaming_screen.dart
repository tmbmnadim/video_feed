import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rtmp_streaming/rtmp_streaming.dart';
import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/presentation/notifier/live_notifier.dart';
import 'package:video/live/presentation/notifier/live_state.dart';

/// Static UI for an active live stream. Camera preview and real connection
/// state (viewer count, elapsed time, etc.) are wired up separately.
class LiveStreamingScreen extends ConsumerWidget {
  const LiveStreamingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveNotifier = ref.read(liveProvider.notifier);
    final state = ref.watch(liveProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: switch (state.cameraStatus) {
        CameraStatus.initial || CameraStatus.loading => const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
        CameraStatus.error => Center(
          child: Text(
            'Camera error: ${state.cameraError}',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        CameraStatus.success => Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: const Color(0xFF1A1A1A),
              child: Center(child: CameraPreview(state.cameraController!)),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _TopBar(),
                    const Spacer(),
                    _BottomBar(
                      liveStreamDetails: state.streamDetails,
                      isBusy: state.sessionActionStatus == LiveStateStatus.loading,
                      onStartLive: liveNotifier.startLiveStream,
                      onEndLive: () async {
                        await liveNotifier.endLiveStream();
                        if (context.mounted) Navigator.of(context).maybePop();
                      },
                    ),
                  ],
                ),
              ),
            ),

            if (state.streamKeyStatus == LiveStateStatus.loading)
              const ColoredBox(
                color: Colors.black54,
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),

            if (state.streamKeyStatus == LiveStateStatus.error)
              Center(
                child: Text(
                  'Failed to fetch stream key: ${state.streamKeyError}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
          ],
        ),
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _LiveBadge(),
        const SizedBox(width: 10),
        const _ViewerCount(count: 0),
        const Spacer(),
        _CircleIconButton(
          icon: Icons.close_rounded,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'LIVE',
        style: TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _ViewerCount extends StatelessWidget {
  const _ViewerCount({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.remove_red_eye_rounded,
            size: 15,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            '$count',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.black45,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final LiveStreamDetails? liveStreamDetails;
  final bool isBusy;
  final VoidCallback onStartLive;
  final VoidCallback onEndLive;

  const _BottomBar({
    required this.liveStreamDetails,
    required this.isBusy,
    required this.onStartLive,
    required this.onEndLive,
  });

  @override
  Widget build(BuildContext context) {
    final isPending = liveStreamDetails == null || liveStreamDetails!.status == "pending";

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _CircleIconButton(icon: Icons.cameraswitch_rounded, onPressed: () {}),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              padding: const EdgeInsets.symmetric(horizontal: 28),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(26),
              ),
            ),
            onPressed: isBusy ? null : (isPending ? onStartLive : onEndLive),
            child: isBusy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    isPending ? 'Start Live' : 'End Live',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
          ),
        ),
        _CircleIconButton(icon: Icons.flash_off_rounded, onPressed: () {}),
      ],
    );
  }
}
