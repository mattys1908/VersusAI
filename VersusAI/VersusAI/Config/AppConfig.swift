import Foundation

enum AppConfig {
    static var supabaseURL: URL {
        if let urlString = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String,
           !urlString.isEmpty,
           !urlString.hasPrefix("$("),
           let url = URL(string: urlString) {
            return url
        }

        guard let url = URL(string: Secrets.supabaseURL),
              Secrets.supabaseURL != "https://YOUR_PROJECT.supabase.co" else {
            fatalError("Set SUPABASE_URL in Secrets.swift or Info.plist")
        }
        return url
    }

    static var supabaseAnonKey: String {
        if let key = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String,
           !key.isEmpty,
           !key.hasPrefix("$(") {
            return key
        }

        guard Secrets.supabaseAnonKey != "YOUR_SUPABASE_ANON_KEY" else {
            fatalError("Set SUPABASE_ANON_KEY in Secrets.swift or Info.plist")
        }
        return Secrets.supabaseAnonKey
    }
}
