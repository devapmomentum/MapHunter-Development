import 'package:supabase_flutter/supabase_flutter.dart';

void removeRealtimeChannel(RealtimeChannel? channel, {SupabaseClient? client}) {
  if (channel == null) return;
  (client ?? Supabase.instance.client).removeChannel(channel);
}
