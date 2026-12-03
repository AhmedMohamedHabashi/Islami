import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/shared/widgets/snackbars/custom_snack_bar.dart';
import 'package:islami/features/radio/presentation/cubit/radio_cubit.dart';
import 'package:islami/features/radio/presentation/cubit/radio_state.dart';
import 'package:islami/features/radio/presentation/views/widgets/radio_body.dart';
// import CustomSnackBar  (اعمله بـ Ctrl+. على الكلمة)

class RadioView extends StatefulWidget {
  const RadioView({super.key});

  @override
  State<RadioView> createState() => _RadioViewState();
}

class _RadioViewState extends State<RadioView> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final code = Localizations.localeOf(context).languageCode;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<RadioCubit>().updateLanguage(code);
    });
  }

  String _errorText(String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case AppErrors.networkError:
        return l10n.networkError;
      case AppErrors.timeoutError:
        return l10n.timeoutError;
      case AppErrors.serverError:
        return l10n.serverError;
      default:
        return l10n.unexpectedError;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.radioBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: BlocConsumer<RadioCubit, RadioState>(
          listenWhen: (prev, curr) =>
              prev.playbackError != curr.playbackError &&
              curr.playbackError != null,
          listener: (context, state) {
            CustomSnackBar.show(
              context,
              message: _errorText(state.playbackError!),
              icon: Icons.error_outline_rounded,
            );
            context.read<RadioCubit>().clearPlaybackError();
          },
          builder: (context, state) {
            final cubit = context.read<RadioCubit>();

            return RadioBody(
              selectedTabIndex: state.selectedTabIndex,
              radioItems: state.radios
                  .map((r) => RadioListItem(id: 'radio_${r.id}', title: r.name))
                  .toList(),
              radiosStatus: state.radiosStatus,
              radiosError: state.radiosError == null
                  ? null
                  : _errorText(state.radiosError!),
              reciterItems: state.reciters
                  .map(
                    (r) => RadioListItem(id: 'reciter_${r.id}', title: r.name),
                  )
                  .toList(),
              recitersStatus: state.recitersStatus,
              recitersError: state.recitersError == null
                  ? null
                  : _errorText(state.recitersError!),
              playingKey: state.playingKey,
              isPlayerPlaying: state.isPlaying,
              mutedKeys: state.mutedKeys,
              onRetryRadios: cubit.loadRadios,
              onRetryReciters: cubit.loadReciters,
              onTabChanged: cubit.changeTab,
              onPlayPressed: cubit.togglePlay,
              onStopPressed: cubit.stopPlayback,
              onMutePressed: cubit.toggleMute,
            );
          },
        ),
      ),
    );
  }
}
