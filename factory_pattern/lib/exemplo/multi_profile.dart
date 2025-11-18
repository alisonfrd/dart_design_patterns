import 'package:flutter/material.dart';

abstract class HomePageBase extends Widget {
  const HomePageBase({super.key});
}

class AdminHomePage extends StatelessWidget implements HomePageBase {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Admin Home Page')));
  }
}

class CustomerHomePage extends StatelessWidget implements HomePageBase {
  const CustomerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Customer home Page')));
  }
}

class GuestHomePage extends StatelessWidget implements HomePageBase {
  const GuestHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Guest home Page')));
  }
}

enum UserType { admin, customer, guest }

class HomePageFactory {
  static Widget create(UserType type) {
    switch (type) {
      case UserType.admin:
        return AdminHomePage();
      case UserType.customer:
        return CustomerHomePage();
      case UserType.guest:
        return GuestHomePage();
    }
  }
}
