import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookia/feature/auth/presentation/ui/login_screen.dart';
import 'package:bookia/feature/auth/presentation/ui/register_screen.dart';
import 'package:bookia/feature/book_details/presentation/cubit/book_details_cubit.dart';
import 'package:bookia/feature/book_details/presentation/ui/book_details_screen.dart';
import 'package:bookia/feature/bottom_nav_bar/presentation/ui/bottom_nav_bar_screen.dart';
import 'package:bookia/feature/forget_password/presentation/cubit/forget_password_cubit.dart';
import 'package:bookia/feature/forget_password/presentation/ui/forget_password_screen.dart';
import 'package:bookia/feature/forget_password/presentation/ui/otp_verification_screen.dart';
import 'package:bookia/feature/forget_password/presentation/ui/create_new_password_screen.dart';
import 'package:bookia/feature/forget_password/presentation/ui/password_changed_screen.dart';
import 'package:bookia/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookia/feature/profile/presentation/ui/edit_profile_screen.dart';
import 'package:bookia/feature/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/feature/home/presentation/ui/search_screen.dart';
import 'package:bookia/feature/update_password/presentation/cubit/update_password_cubit.dart';
import 'package:bookia/feature/update_password/presentation/ui/update_password_screen.dart';
import 'package:bookia/feature/order_history/presentation/cubit/order_history_cubit.dart';
import 'package:bookia/feature/order_history/presentation/ui/order_history_screen.dart';
import 'package:bookia/feature/order_history/presentation/ui/order_details_screen.dart';
import 'package:bookia/feature/faq/presentation/cubit/faq_cubit.dart';
import 'package:bookia/feature/faq/presentation/ui/faq_screen.dart';
import 'package:bookia/feature/contact_us/presentation/cubit/contact_us_cubit.dart';
import 'package:bookia/feature/contact_us/presentation/ui/contact_us_screen.dart';
import 'package:bookia/feature/privacy_terms/presentation/ui/privacy_terms_screen.dart';
import 'package:bookia/feature/profile/data/models/profile_response_model.dart';
import 'package:bookia/feature/welcome/presentation/ui/welcome_screen.dart';
import 'package:bookia/feature/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.welcomeScreen:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());

      case AppRoutes.loginScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) {
            return BlocProvider(
              create: (context) => AuthCubit(),
              child: const LoginScreen(),
            );
          },
        );

      case AppRoutes.forgetPasswordScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => ForgetPasswordCubit(),
            child: const ForgetPasswordScreen(),
          ),
        );

      case AppRoutes.otpVerificationScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) => ForgetPasswordCubit(),
            child: const OtpVerificationScreen(),
          ),
        );

      case AppRoutes.createNewPasswordScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) => ForgetPasswordCubit(),
            child: const CreateNewPasswordScreen(),
          ),
        );

      case AppRoutes.passwordChangedScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const PasswordChangedScreen(),
        );

      case AppRoutes.registerScreen:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case AppRoutes.bottomNavbarScreen:
        return MaterialPageRoute(builder: (_) => const BottomNavBarScreen());

      case AppRoutes.searchScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => HomeCubit()..search(""),
            child: const SearchScreen(),
          ),
        );

      case AppRoutes.bookDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        final int id = args['id'];
        final WishlistCubit wishlistCubit = args['wishlistCubit'];
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => BookDetailsCubit()..getDetails(id)),
              BlocProvider.value(value: wishlistCubit),
            ],
            child: const BookDetailsScreen(),
          ),
        );

      case AppRoutes.editProfileScreen:
        final profileCubit = settings.arguments as ProfileCubit;
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: profileCubit,
            child: const EditProfileScreen(),
          ),
        );
      
      case AppRoutes.updatePasswordScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => UpdatePasswordCubit(),
            child: const UpdatePasswordScreen(),
          ),
        );

      case AppRoutes.orderHistoryScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => OrderHistoryCubit()..getOrders(),
            child: const OrderHistoryScreen(),
          ),
        );

      case AppRoutes.orderDetailsScreen:
        final orderId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => OrderHistoryCubit()..getOrderDetails(orderId),
            child: const OrderDetailsScreen(),
          ),
        );

      case AppRoutes.faqScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => FaqCubit()..getFaqs(),
            child: const FaqScreen(),
          ),
        );

      case AppRoutes.contactUsScreen:
        final profile = settings.arguments as ProfileData?;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => ContactUsCubit(),
            child: ContactUsScreen(profile: profile),
          ),
        );

      case AppRoutes.privacyTermsScreen:
        return MaterialPageRoute(builder: (_) => const PrivacyTermsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
