import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'config/routes/app_router.dart';
import 'config/localization/cubits/locale_cubit.dart';
import 'config/localization/cubits/locale_state.dart';
import 'config/localization/l10n/app_localizations.dart';
import 'core/utils/app_responsive.dart';

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WithForegroundTask(
      child: AppResponsive.init(
        child: BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, state) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              locale: state.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: AppRouter.router,

              builder: (context, child) {
                return MediaQuery(
                  // التعديل هنا: بنثبت حجم الخط عشان يمنع حدوث Overflow بسبب تكبير الخط في الموبايل
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: Directionality(
                    textDirection: state.locale.languageCode == 'ar'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    child: child!,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
