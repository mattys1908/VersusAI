import Foundation

/// Local credentials — replace placeholders before running against Supabase.
/// For production, prefer xcconfig / CI secrets instead of committing real keys.
enum Secrets {
    static let supabaseURL = "https://YOUR_PROJECT.supabase.co"
    static let supabaseAnonKey = "YOUR_SUPABASE_ANON_KEY"
}
