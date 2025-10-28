import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifOn = true;

  @override
  Widget build(BuildContext context) {
    Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Dark mode'),
            value: darkMode,
            onChanged: (v) => setState(() => darkMode = v),
          ),
          SwitchListTile(
            title: Text('Notifications'),
            value: notifOn,
            onChanged: (v) => setState(() => notifOn = v),
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(context, '/auth', (r) => false);
            },
          ),
        ],
      ),
    );
  }
}
