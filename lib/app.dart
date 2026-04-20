import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/data/auth_repo_impl.dart';
import 'features/catalog/presentation/cubit/catalog_cubit.dart';
import 'features/catalog/data/catalog_repo_impl.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/cart/data/cart_repo_impl.dart';
import 'features/favorites/presentation/cubit/favorites_cubit.dart';
import 'features/favorites/data/favorites_repo_impl.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';
import 'features/profile/data/profile_repo_impl.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/catalog/presentation/pages/home_page.dart';
import 'features/cart/presentation/pages/cart_page.dart';
import 'features/favorites/presentation/pages/favorites_page.dart';
import 'features/profile/presentation/pages/profile_page.dart';

class JapanileApp extends StatelessWidget {
  const JapanileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(authRepo: AuthRepoImpl()),
        ),
        BlocProvider(
          create: (context) => CatalogCubit(catalogRepo: CatalogRepoImpl()),
        ),
        BlocProvider(
          create: (context) => CartCubit(cartRepo: CartRepoImpl()),
        ),
        BlocProvider(
          create: (context) =>
              FavoritesCubit(favoritesRepo: FavoritesRepoImpl()),
        ),
        BlocProvider(
          create: (context) => ProfileCubit(profileRepo: ProfileRepoImpl()),
        ),
      ],
      child: MaterialApp(
        title: 'Japanile',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashPage(),
          '/login': (context) => const LoginPage(),
          '/register': (context) => const RegisterPage(),
          '/home': (context) => const HomePage(),
          '/cart': (context) => const CartPage(),
          '/favorites': (context) => const FavoritesPage(),
          '/profile': (context) => const ProfilePage(),
        },
      ),
    );
  }
}
