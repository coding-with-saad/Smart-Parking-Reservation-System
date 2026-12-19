
$folders = @(
    "lib/core/constants",
    "lib/core/theme",
    "lib/core/services",
    "lib/core/utils",
    "lib/models",
    "lib/repositories",
    "lib/providers",
    "lib/services",
    "lib/screens/splash",
    "lib/screens/auth",
    "lib/screens/home",
    "lib/screens/explore",
    "lib/screens/parking",
    "lib/screens/bookings",
    "lib/screens/profile",
    "lib/widgets",
    "lib/data",
    "assets/images",
    "assets/icons",
    "test"
)

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

$files = @(
    "lib/app.dart",
    "lib/core/constants/app_colors.dart",
    "lib/core/constants/app_strings.dart",
    "lib/core/constants/api_constants.dart",
    "lib/core/theme/app_theme.dart",
    "lib/core/theme/theme_provider.dart",
    "lib/core/services/api_client.dart",
    "lib/core/services/storage_service.dart",
    "lib/core/services/location_service.dart",
    "lib/core/utils/app_routes.dart",
    "lib/core/utils/app_helpers.dart",
    "lib/core/utils/validators.dart",
    "lib/models/parking_lot.dart",
    "lib/models/parking_slot.dart",
    "lib/models/booking.dart",
    "lib/models/app_user.dart",
    "lib/repositories/parking_repository.dart",
    "lib/repositories/booking_repository.dart",
    "lib/repositories/auth_repository.dart",
    "lib/providers/parking_provider.dart",
    "lib/providers/booking_provider.dart",
    "lib/providers/auth_provider.dart",
    "lib/services/parking_api_service.dart",
    "lib/services/maps_service.dart",
    "lib/services/auth_service.dart",
    "lib/screens/splash/splash_screen.dart",
    "lib/screens/auth/login_screen.dart",
    "lib/screens/auth/signup_screen.dart",
    "lib/screens/home/home_screen.dart",
    "lib/screens/explore/explore_screen.dart",
    "lib/screens/parking/parking_details_screen.dart",
    "lib/screens/parking/slot_selection_screen.dart",
    "lib/screens/bookings/bookings_screen.dart",
    "lib/screens/bookings/booking_confirmation_screen.dart",
    "lib/screens/profile/profile_screen.dart",
    "lib/widgets/custom_button.dart",
    "lib/widgets/custom_text_field.dart",
    "lib/widgets/parking_card.dart",
    "lib/widgets/parking_slot_widget.dart",
    "lib/widgets/booking_card.dart",
    "lib/widgets/app_bottom_navigation.dart",
    "lib/widgets/loading_widget.dart",
    "lib/widgets/empty_state_widget.dart",
    "lib/data/demo_parking_data.dart",
    "test/booking_test.dart",
    "README.md"
)

foreach ($file in $files) {
    New-Item -ItemType File -Force -Path $file | Out-Null
}

Write-Host "SmartPark project structure created successfully!" -ForegroundColor Green
