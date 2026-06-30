# VersusAI

AI-powered fictional character battle app — **Phase 1: Character Search**.

Search any character from any universe, pick a version, and get ready for battles (Phase 2).

## What's included (Phase 1)

- SwiftUI iOS app with dark premium theme
- Live debounced character search (300ms)
- Universe badges (Marvel, DC, Anime, Game)
- Version picker bottom sheet (Composite + specific versions)
- Supabase-backed `CharacterService`
- SQL migrations + seed data for 40+ character versions

## Prerequisites

- macOS with **Xcode 16+**
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`)
- A [Supabase](https://supabase.com) project (free tier)

## Quick start

### 1. Supabase setup

Run the migrations in your Supabase SQL editor (in order):

1. `supabase/migrations/20250630000001_characters_schema.sql`
2. `supabase/migrations/20250630000002_seed_characters.sql`

Copy your **Project URL** and **anon public key** from Supabase → Settings → API.

### 2. Configure credentials

Edit `VersusAI/VersusAI/Config/Secrets.swift`:

```swift
enum Secrets {
    static let supabaseURL = "https://YOUR_PROJECT.supabase.co"
    static let supabaseAnonKey = "YOUR_SUPABASE_ANON_KEY"
}
```

### 3. Generate Xcode project

```bash
cd VersusAI
xcodegen generate
open VersusAI.xcodeproj
```

### 4. Run

1. Select an iPhone simulator (iOS 17+)
2. Press **Run** (⌘R)
3. Search for `spider`, `goku`, or `batman`
4. Tap a result → pick a version → see the selected character card

## Project structure

```
VersusAI/
├── project.yml              # XcodeGen config
└── VersusAI/
    ├── App/                 # Entry point
    ├── Config/              # Supabase credentials
    ├── Models/              # Character, BattleCard (stub)
    ├── Services/            # Supabase + Character search
    ├── ViewModels/          # Search + version picker logic
    ├── Views/               # Home, Search, VersionPicker
    ├── Components/          # Reusable UI
    └── Theme/               # Colors, typography
```

## Dependencies (SPM)

| Package | Purpose |
|---------|---------|
| supabase-swift | Database client |
| Kingfisher | Async image loading |
| Alamofire | HTTP (reserved for Phase 2+) |

## Phase roadmap

| Phase | Focus |
|-------|--------|
| **1** (current) | Search + version picker |
| 2 | Battle engine + card UI |
| 3 | Auth, limits, RevenueCat |
| 4 | Share cards, AI portraits |
| 5 | Community voting, trending |
| 6 | App Store launch |

## Design tokens

| Token | Value |
|-------|-------|
| Background | `#0A0A1A` |
| Surface | `#1A1A2E` |
| Accent (A) | `#E63946` |
| Accent (B) | `#457B9D` |

## License

Private — confidential build.
