abstract final class ApiConfig {
  static const String projectUrl = String.fromEnvironment(
    'SUPABASE_PROJECT_URL',
    defaultValue: 'https://ntiwqnxtcmnjxroefejn.supabase.co',
  );

  static const String restBaseUrl = String.fromEnvironment(
    'SUPABASE_REST_BASE_URL',
    defaultValue: '$projectUrl/rest/v1',
  );

  static const String authBaseUrl = String.fromEnvironment(
    'SUPABASE_AUTH_BASE_URL',
    defaultValue: '$projectUrl/auth/v1',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im50aXdxbnh0Y21uanhyb2VmZWpuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzYyNDE3NjAsImV4cCI6MjA5MTgxNzc2MH0.57Hqvq25E3vyuj1wbrGZgN4t2kfmkdRP62u72KIgUX4',
  );
}

