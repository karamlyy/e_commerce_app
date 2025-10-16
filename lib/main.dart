import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/di/service_locator.dart';
import 'core/services/preferences_service.dart';
import 'presentation/bloc/cart/cart_bloc.dart';
import 'presentation/bloc/wishlist/wishlist_bloc.dart';
import 'presentation/routes/app_router.dart';
import 'presentation/theme/uicolor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool authorized = serviceLocator<PreferencesService>().getAuthorizationPassed();
    final GoRouter router = AppRouter.create(authorized: authorized);
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<CartBloc>(create: (_) => CartBloc(serviceLocator())),
        BlocProvider<WishlistBloc>(create: (_) => WishlistBloc(serviceLocator())..add(const WishlistLoaded())),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (BuildContext context, Widget? child) {
          return MaterialApp.router(
            title: 'E-Commerce',
            theme: ThemeData(
              useMaterial3: true,
              fontFamily: 'Urbanist',
              scaffoldBackgroundColor: UIColor.background,
              appBarTheme: const AppBarTheme(
                backgroundColor: UIColor.background,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                foregroundColor: UIColor.textPrimary,
              ),
              navigationBarTheme: const NavigationBarThemeData(
                backgroundColor: UIColor.background,
                surfaceTintColor: Colors.transparent,
              ),
            ),
            routerConfig: router,
          );
        },
      ),
    );
  }
}
