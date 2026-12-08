import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

enum BottomNavigationOption {
  home,
  myBookings,
  // k9News,
  // shopping,
  myProfile,
}

extension BottomNavigationOptionExtension on BottomNavigationOption {
  String get title {
    switch (this) {
      case BottomNavigationOption.home:
        return S.current.home;
      case BottomNavigationOption.myBookings:
        return S.current.my_bookings;
      // case BottomNavigationOption.k9News:
      //   return 'News';
      // case BottomNavigationOption.shopping:
      //   return 'Products';
      case BottomNavigationOption.myProfile:
        return S.current.my_profile;
    }
  }
}



enum BottomNavigationOption1 {
  home,
  myBookings,
  myOrders,
  myProfile,
}

extension BottomNavigationOption1Extension on BottomNavigationOption1 {
  String get title {
    switch (this) {
      case BottomNavigationOption1.home:
        return 'Home';
      case BottomNavigationOption1.myBookings:
        return 'My Bookings';
      case BottomNavigationOption1.myOrders:
        return 'My Orders';
      case BottomNavigationOption1.myProfile:
        return 'My Profile';
    }
  }
}