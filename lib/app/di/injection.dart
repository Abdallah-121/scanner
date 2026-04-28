import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:seraj/features/booking/data/datasources/bookings_remote_datasource.dart';
import 'package:seraj/features/booking/data/repositories/bookings_repository_impl.dart';
import 'package:seraj/features/booking/domain/repositories/bookings_repository.dart';
import 'package:seraj/features/booking/domain/usecases/cancel_booking_usecase.dart';
import 'package:seraj/features/booking/domain/usecases/create_booking_usecase.dart';
import 'package:seraj/features/booking/domain/usecases/get_my_bookings_usecase.dart';
import 'package:seraj/features/booking/domain/usecases/get_scanner_booked_slots_usecase.dart';
import 'package:seraj/features/booking/presentation/cubit/admin_bookings_cubit.dart';
import 'package:seraj/features/booking/presentation/cubit/my_bookings_cubit.dart';
import 'package:seraj/features/booking/presentation/cubit/scanner_schedule_cubit.dart';
import 'package:seraj/features/doctor/presentation/cubit/doctor_home_cubit.dart';
import 'package:seraj/features/notifications/data/datasources/notifications_remote_datasource.dart';
import 'package:seraj/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:seraj/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:seraj/features/notifications/domain/usecases/create_booking_cancelled_notification_usecase.dart';
import 'package:seraj/features/notifications/domain/usecases/create_booking_created_notification_usecase.dart';
import 'package:seraj/features/notifications/domain/usecases/get_admin_notifications_usecase.dart';
import 'package:seraj/features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:seraj/features/notifications/presentation/cubit/admin_notifications_cubit.dart';
import 'package:seraj/features/scanner/data/datasources/scanners_remote_datasource.dart';
import 'package:seraj/features/scanner/data/repositories/scanners_repository_impl.dart';
import 'package:seraj/features/scanner/domain/repositories/scanners_repository.dart';
import 'package:seraj/features/scanner/domain/usecases/create_scanner_usecase.dart';
import 'package:seraj/features/scanner/domain/usecases/get_active_scanners_usecase.dart';
import 'package:seraj/features/scanner/domain/usecases/get_all_scanners_usecase.dart';
import 'package:seraj/features/scanner/domain/usecases/toggle_scanner_status_usecase.dart';
import 'package:seraj/features/scanner/presentation/cubit/manage_scanners_cubit.dart';
import 'package:seraj/features/scanner/presentation/cubit/scanners_cubit.dart';

import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/booking/domain/usecases/get_all_bookings_usecase.dart'
    show GetAllBookingsUseCase;

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(firebaseAuth: sl(), firestore: sl()),
  );

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  sl.registerFactory(
    () => AuthCubit(
      getCurrentUserUseCase: sl(),
      loginUseCase: sl(),
      registerUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  // Scanners Data Sources
  sl.registerLazySingleton<ScannersRemoteDataSource>(
    () => ScannersRemoteDataSourceImpl(firestore: sl()),
  );

  // Scanners Repositories
  sl.registerLazySingleton<ScannersRepository>(
    () => ScannersRepositoryImpl(sl()),
  );

  // Scanners UseCases
  sl.registerLazySingleton(() => GetActiveScannersUseCase(sl()));

  // Scanners Cubit
  sl.registerFactory(() => ScannersCubit(getActiveScannersUseCase: sl()));

  // Bookings Data Sources
  sl.registerLazySingleton<BookingsRemoteDataSource>(
    () => BookingsRemoteDataSourceImpl(firestore: sl(), firebaseAuth: sl()),
  );

  // Bookings Repositories
  sl.registerLazySingleton<BookingsRepository>(
    () => BookingsRepositoryImpl(sl()),
  );

  // Notifications Data Sources
  sl.registerLazySingleton<NotificationsRemoteDataSource>(
    () => NotificationsRemoteDataSourceImpl(firestore: sl()),
  );

  // Notifications Repositories
  sl.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryImpl(sl()),
  );

  // Notifications UseCases
  sl.registerLazySingleton(() => CreateBookingCreatedNotificationUseCase(sl()));

  sl.registerLazySingleton(
    () => CreateBookingCancelledNotificationUseCase(sl()),
  );

  // Bookings UseCases
  sl.registerLazySingleton(() => GetScannerBookedSlotsUseCase(sl()));

  sl.registerLazySingleton(
    () => CreateBookingUseCase(
      bookingsRepository: sl(),
      createBookingCreatedNotificationUseCase: sl(),
    ),
  );
  // Bookings Cubit
  sl.registerFactory(
    () => ScannerScheduleCubit(
      getScannerBookedSlotsUseCase: sl(),
      createBookingUseCase: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetMyBookingsUseCase(sl()));

  sl.registerFactory(() => DoctorHomeCubit(getMyBookingsUseCase: sl()));
  sl.registerLazySingleton(
    () => CancelBookingUseCase(
      bookingsRepository: sl(),
      createBookingCancelledNotificationUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () =>
        MyBookingsCubit(getMyBookingsUseCase: sl(), cancelBookingUseCase: sl()),
  );

  sl.registerLazySingleton(() => GetAllBookingsUseCase(sl()));

  sl.registerFactory(() => AdminBookingsCubit(getAllBookingsUseCase: sl()));

  sl.registerLazySingleton(() => GetAllScannersUseCase(sl()));
  sl.registerLazySingleton(() => CreateScannerUseCase(sl()));
  sl.registerLazySingleton(() => ToggleScannerStatusUseCase(sl()));

  sl.registerFactory(
    () => ManageScannersCubit(
      getAllScannersUseCase: sl(),
      createScannerUseCase: sl(),
      toggleScannerStatusUseCase: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetAdminNotificationsUseCase(sl()));

  sl.registerLazySingleton(() => MarkNotificationAsReadUseCase(sl()));

  sl.registerFactory(
    () => AdminNotificationsCubit(
      getAdminNotificationsUseCase: sl(),
      markNotificationAsReadUseCase: sl(),
    ),
  );
}
