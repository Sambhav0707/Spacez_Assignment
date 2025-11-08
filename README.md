# Scapez Assignment - Coupon App

A Flutter application showcasing a beautiful coupon management interface with modern UI design and smooth user experience.

## 📱 Features

- **Coupon Display**: Beautiful card-based layout for displaying coupons
- **Payment Offers**: Dedicated section for payment-related offers
- **Reservation System**: Bottom bar with reservation details and booking functionality
- **Custom App Bar**: Elegant app bar with logo, menu, and navigation
- **Success Feedback**: Snackbar notifications for user actions
- **Responsive Design**: Optimized for various screen sizes

## 🎨 UI Components

### Custom App Bar
- Logo on the left (tappable)
- Menu icon on the right
- Optional back button with title section
- Shadow effects for depth

### Coupon Cards
- Torn-edge design mimicking physical coupons
- Left stub showing discount amount (rotated text)
- Right container with coupon details
- Vertical dashed line separator
- Apply button with icon

### Bottom Navigation Bar
- Green promotional banner
- Reservation details (pricing, dates, guests)
- Reserve button with action feedback

## 🏗️ Project Structure

```
lib/
├── core/
│   └── theme/
│       └── app_colors.dart          # Centralized color definitions
├── features/
│   └── coupon/
│       └── presentation/
│           ├── screens/
│           │   └── coupon_screen.dart
│           └── widgets/
│               ├── bottom_bar.dart
│               ├── coupon_card.dart
│               └── custom_appbar.dart
└── main.dart
```

## 🎨 Color Scheme

All colors are centralized in `lib/core/theme/app_colors.dart`:

- **Primary Brown**: `#C16B3E` - Main buttons and stubs
- **Secondary Brown**: `#9A5632` - Icons and secondary elements
- **Dark Green**: `#316836` - Promotional banners
- **Light Beige**: `#FDF9F7` - Card backgrounds
- **Text Colors**: Various shades of grey for hierarchy

## 📦 Dependencies

- `flutter`: SDK
- `dotted_line: ^3.2.3` - For dashed line separators
- `cupertino_icons: ^1.0.8` - iOS style icons

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd scapez_assignment
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📸 Screenshots

### Main Screen
![Screenshot](assets/ss.jpg)

### App Demo
![Demo GIF](assets/gif.mp4)

## 🎯 Key Features Implementation

### Success Snackbar
When the reserve button is tapped, a success snackbar appears in the middle of the screen for 3 seconds with the message "Successfully applied".

### Safe Area Handling
The app properly handles safe areas for devices with notches, ensuring content is not hidden behind system UI.

### Color Management
All colors are centralized in `AppColors` class, making it easy to maintain and update the color scheme.

## 📝 Code Structure

The codebase follows clean architecture principles:

- **Separation of Concerns**: UI, business logic, and data are separated
- **Reusable Components**: Widgets are modular and reusable
- **Well Documented**: Comprehensive comments and documentation
- **Type Safety**: Proper use of Dart's type system

## 🔧 Configuration

### Status Bar
The top safe area (status bar) is configured to be white with dark icons for better visibility.

### Assets
All assets are located in the `assets/` folder:
- `logo.png` - App logo
- `offer.png` - Offer icon
- `edit_square.png` - Edit icon
- `gif.mp4` - Demo video
- `ss.jpg` - Screenshot

## 📄 License

This project is part of a Flutter assignment.

## 👨‍💻 Development

### Adding New Features

1. Follow the existing project structure
2. Use colors from `AppColors` class
3. Add proper documentation
4. Follow Flutter best practices

### Code Style

- Use meaningful variable names
- Add comments for complex logic
- Follow Dart style guide
- Use const constructors where possible

## 🐛 Known Issues

- Currently using dummy data models (to be replaced with API integration)
- Some hardcoded values need to be made dynamic

## 🔮 Future Enhancements

- [ ] API integration for dynamic coupon data
- [ ] State management (Bloc/Provider)
- [ ] User authentication
- [ ] Coupon filtering and search
- [ ] Dark mode support
- [ ] Localization support

## 📞 Contact

For questions or issues, please open an issue in the repository.

---

Made with ❤️ using Flutter
