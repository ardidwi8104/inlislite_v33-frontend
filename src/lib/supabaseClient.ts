import { createClient, SupabaseClient } from '@supabase/supabase-js';

// Supabase configuration - replace with your actual Supabase project credentials
// These should be set as environment variables in production
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || 'https://your-project.supabase.co';
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || 'your-anon-key';

export const supabase: SupabaseClient = createClient(supabaseUrl, supabaseAnonKey);

// Helper types for Supabase tables
export type { 
  Database, 
  Tables as SupabaseTables,
  Tables,
  Schema 
} from '@supabase/supabase-js';

// Common Supabase query patterns
export async function getTable<R extends keyof Database['public']['Tables'], 
  K extends keyof Database['public']['Tables'][R] = never>(table: R, options: { 
    select?: string; 
    eq?: string; 
    gte?: string; 
    lte?: string; 
    order?: string; 
    limit?: number; 
  } = {}): Promise<Database['public']['Tables'][R][]> {
  let query = supabase.from(table).select(options.select || '*');
  
  if (options.eq) query = query.eq('id', options.eq as any);
  if (options.gte) query = query.gte('created_at', options.gte);
  if (options.lte) query = query.lte('created_at', options.lte);
  if (options.order) query = query.order(options.order, { ascending: false });
  if (options.limit) query = query.limit(options.limit);
  
  const { data, error } = await query;
  
  if (error) throw error;
  return data as Database['public']['Tables'][R][];
}

// Authentication helpers
export async function signIn(email: string, password: string) {
  const { data, error } = await supabase.auth.signInWithPassword({ email, password });
  if (error) throw error;
  return data;
}

export async function signUp(email: string, password: string, fullName: string) {
  const { data, error } = await supabase.auth.signUp({ email, password, data: { fullName } });
  if (error) throw error;
  return data;
}

export async function signOut() {
  const { error } = await supabase.auth.signOut();
  if (error) throw error;
}