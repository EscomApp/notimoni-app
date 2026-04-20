import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notimoni/app.dart';
import 'package:notimoni/core/config/api_config.dart';
import 'package:notimoni/features/transactions/data/datasources/local_storage_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await Supabase.initialize(
    url: 'https://ntiwqnxtcmnjxroefejn.supabase.co',
    anonKey: ApiConfig.supabaseAnonKey,
  );
  await Hive.initFlutter();
  await LocalStorageService.init();
  runApp(const NotimoniApp());
}
