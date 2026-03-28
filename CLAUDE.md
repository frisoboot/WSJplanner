# WSY Chauffeurs App

## Project
Native iOS app (Swift / SwiftUI) voor We Supply Yachts B.V. chauffeurs.
Chauffeurs rijden met een Mercedes-Benz Sprinter (2,95m hoog, 6m lang)
vanuit Vierpolders naar jachten aan de Middellandse Zee.

## Stack
- iOS 16+, Swift 5.9, SwiftUI, MVVM
- Backend: Supabase (PostgreSQL + Edge Functions + Auth)
- Maps: Google Maps SDK for iOS + Google Places API
- Distributie: TestFlight (intern, geen App Store)

## Projectstructuur
```
WSJplanner/
  Features/
    TripPlanning/       # Tab 1: rit plannen
    Hotels/             # Tab 2: overnachtingen + parkeren
    Checklist/          # Tab 3: vertrekchecklist
    Contacts/           # Tab 4: noodcontacten
  Shared/
    Models/             # Swift data models
    Services/           # API-laag (Supabase, Google Places)
    Components/         # Herbruikbare SwiftUI views
  Resources/            # Assets, colors, strings
```

## Commands
- Build: Cmd+B in Xcode
- Test: Cmd+U in Xcode
- Supabase lokaal: `supabase start`
- Supabase types genereren: `supabase gen types swift --local > Shared/Models/Database.swift`

## Code stijl
- Gebruik altijd `async/await`, geen completion handlers
- SwiftUI previews verplicht voor elke View
- Geen force unwrap (`!`), gebruik `guard let` of `if let`
- Kleuren via `Color.wsyBlue` en `Color.wsyOrange`
- WSYBlue = #1A3C6E, WSYOrange = #E8640A

## Supabase tabellen (al aangemaakt)
- `hotels` — hotels met parkeer-status per stad
- `hotel_reviews` — chauffeur-beoordelingen (parkeren ja/nee)
- `routes` — vaste WSY-routes per bestemming
- Row Level Security: aan. Elke chauffeur ziet alle hotels, maar kan alleen eigen reviews aanpassen.

## WSY-regels (ingebakken in de app)
- Nooit door Zwitserland op de heenweg (toon rode warning)
- Max snelheid beladen: 110 km/h, leeg: 130 km/h
- Hotel budget: max 80 euro/nacht
- DKV-tankpas code: 9087
- Busafmetingen: hoogte 2,95m, breedte 2,45m, lengte 6m
- Minimale doorrijhoogte parkeerplaats: 3,0m
