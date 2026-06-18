class AppStrings {
  AppStrings._();

  // General
  static const String appName = 'OneBite Restaurant';
  static const String appSubtitle = 'Owner App';
  static const String slogan = 'Manage your restaurant in one bite';

  // Splash Screen
  static const String splashLoadingText = 'Loading OneBite Environment...';

  // Login Screen
  static const String loginTitle = 'Welcome Back';
  static const String loginSubtitle = 'Log in to manage your kitchen & orders';
  static const String emailLabel = 'Email Address';
  static const String passwordLabel = 'Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String loginButton = 'Log In';
  static const String noAccountText = "Don't have an account? ";
  static const String registerLink = 'Register';

  // Register Screen
  static const String registerTitle = 'Join OneBite';
  static const String title = 'Restaurant Name';
  static const String registerSubtitle =
      'Create an owner account to list your outlet';
  static const String confirmPasswordLabel = 'Confirm Password';
  static const String registerButton = 'Create Account';
  static const String hasAccountText = 'Already have an account? ';
  static const String loginLink = 'Log In';

  // Validations
  static const String emailRequired = 'Email address is required';
  static const String emailInvalid = 'Please enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String confirmPasswordRequired = 'Please confirm your password';
  static const String passwordsDoNotMatch = 'Passwords do not match';

  // Profile Creation Screen
  static const String profileTitle = 'Create Restaurant Profile';
  static const String profileSubtitle =
      'Set up your outlet details for customers';
  static const String restaurantNameLabel = 'Restaurant Name';
  static const String restaurantNameHint = 'e.g. The Gourmet Kitchen';
  static const String restaurantNameRequired = 'Restaurant name is required';
  static const String descriptionLabel = 'Description';
  static const String descriptionHint =
      'Tell customers about your kitchen, specialties, etc.';
  static const String descriptionRequired = 'Description is required';
  static const String addressLabel = 'Address';
  static const String addressHint = 'Enter restaurant street address';
  static const String addressRequired = 'Address is required';
  static const String cuisineLabel = 'Select Cuisines';
  static const String cuisineRequired = 'Please select at least one cuisine';
  static const String openingHoursLabel = 'Opening Hours';
  static const String openingHoursHint = 'Set your opening and closing time';
  static const String openingHoursRequired = 'Opening hours are required';
  static const String uploadLogoLabel = 'Restaurant Logo';
  static const String uploadLogoPrompt = 'Tap to upload logo';
  static const String uploadLogoChange = 'Change Logo';
  static const String saveProfileButton = 'Save Profile';

  // Dashboard Screen
  static const String dashboardTitle = 'Dashboard';
  static const String outletStatusLabel = 'Outlet Status';
  static const String statusOpen = 'OPEN';
  static const String statusClosed = 'CLOSED';
  static const String approvalStatusLabel = 'Approval Status';
  static const String approvalApproved = 'APPROVED';
  static const String approvalPending = 'PENDING';
  static const String dummyName = 'The Gourmet Kitchen';
  static const String dummyAddress = '123 Foodie Street, Culinary District';
  static const String dummyHours = '09:00 AM - 10:00 PM';
  static const String dummyCuisine1 = 'Italian';
  static const String dummyCuisine2 = 'Mexican';
  static const String dummyCuisine3 = 'Desserts';
}
