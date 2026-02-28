import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/widgets/custom_app_bar.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

class SamplePage extends StatelessWidget {
  const SamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBars.back(
        title: 'Sample Page',
        onBackPressed: () {
          // Custom back action
          Navigator.of(context).pop();
        },
      ),
      body: const Center(
        child: Text('This is a sample page using CustomAppBar'),
      ),
    );
  }
}

class SampleMenuPage extends StatelessWidget {
  const SampleMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBars.menu(
        title: 'Menu Page',
        onMenuPressed: () {
          // Open drawer or menu
          Scaffold.of(context).openDrawer();
        },
        showNotificationBadge: true,
        notificationCount: '5',
      ),
      body: const Center(
        child: Text('This is a menu page with notification badge'),
      ),
    );
  }
}

class SampleSearchPage extends StatelessWidget {
  const SampleSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBars.search(
        onSearchPressed: () {
          // Open search functionality
          showSearch(context: context, delegate: CustomSearchDelegate());
        },
      ),
      body: const Center(
        child: Text('This is a search page'),
      ),
    );
  }
}

class CustomSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return const Center(
      child: Text('Search results will appear here'),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const Center(
      child: Text('Search suggestions will appear here'),
    );
  }
}
