import Foundation

enum LocalRoutes {
    static let all: [Route] = [
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000001")!,
            destinationKey: "antibes",
            destinationLabel: "Antibes",
            kmTotal: 1339,
            nightsNeeded: 1,
            via: "Luxemburg - Lyon",
            switzerlandWarning: true,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .warn, city: "Luxemburg", kmPosition: 350, description: "NOOIT via Zwitserland! Rij via Luxemburg-Lyon."),
                RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting Lyon-gebied. Zoek hotel met busparkeren."),
                RouteStop(type: .end, city: "Antibes", kmPosition: 1339, description: "Aankomst jachthaven Antibes")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000002")!,
            destinationKey: "monaco",
            destinationLabel: "Monaco",
            kmTotal: 1230,
            nightsNeeded: 1,
            via: "Luxemburg - Lyon",
            switzerlandWarning: true,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .warn, city: "Luxemburg", kmPosition: 350, description: "NOOIT via Zwitserland! Rij via Luxemburg-Lyon."),
                RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting Lyon-gebied. Zoek hotel met busparkeren."),
                RouteStop(type: .end, city: "Monaco", kmPosition: 1230, description: "Aankomst Monaco haven")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000003")!,
            destinationKey: "barcelona",
            destinationLabel: "Barcelona",
            kmTotal: 1650,
            nightsNeeded: 1,
            via: "Parijs - Perpignan",
            switzerlandWarning: false,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .sleep, city: "Perpignan", kmPosition: 1200, description: "Overnachting Perpignan-gebied. Zoek hotel met busparkeren."),
                RouteStop(type: .end, city: "Barcelona", kmPosition: 1650, description: "Aankomst haven Barcelona")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000004")!,
            destinationKey: "cartagena",
            destinationLabel: "Cartagena / Malaga",
            kmTotal: 2130,
            nightsNeeded: 2,
            via: "Parijs - Barcelona - Valencia",
            switzerlandWarning: false,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .sleep, city: "Perpignan", kmPosition: 1200, description: "Overnachting 1: Perpignan-gebied"),
                RouteStop(type: .sleep, city: "Valencia", kmPosition: 1700, description: "Overnachting 2: Valencia-gebied"),
                RouteStop(type: .end, city: "Cartagena", kmPosition: 2130, description: "Aankomst haven Cartagena")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000005")!,
            destinationKey: "genua",
            destinationLabel: "Genua",
            kmTotal: 1331,
            nightsNeeded: 1,
            via: "Luxemburg - Lyon - Mont Blanc tunnel",
            switzerlandWarning: true,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .warn, city: "Luxemburg", kmPosition: 350, description: "NIET via Zwitserland! Rij via Mont Blanc tunnel."),
                RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting Lyon-gebied. Zoek hotel met busparkeren."),
                RouteStop(type: .end, city: "Genua", kmPosition: 1331, description: "Aankomst haven Genua")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000006")!,
            destinationKey: "napels",
            destinationLabel: "Napels",
            kmTotal: 1900,
            nightsNeeded: 2,
            via: "Luxemburg - Lyon - Mont Blanc - Milaan",
            switzerlandWarning: true,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .warn, city: "Luxemburg", kmPosition: 350, description: "NIET via Zwitserland! Rij via Mont Blanc tunnel."),
                RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting 1: Lyon-gebied"),
                RouteStop(type: .sleep, city: "Florence", kmPosition: 1400, description: "Overnachting 2: Florence-gebied"),
                RouteStop(type: .end, city: "Napels", kmPosition: 1900, description: "Aankomst haven Napels")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000007")!,
            destinationKey: "dubrovnik",
            destinationLabel: "Dubrovnik",
            kmTotal: 1941,
            nightsNeeded: 2,
            via: "Duitsland - Oostenrijk - Slovenie",
            switzerlandWarning: false,
            ferryRequired: false,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .sleep, city: "Munchen", kmPosition: 850, description: "Overnachting 1: Munchen-gebied"),
                RouteStop(type: .warn, city: "Slovenie", kmPosition: 1200, description: "Vignet Slovenie digitaal regelen (categorie: BUS)"),
                RouteStop(type: .sleep, city: "Zagreb", kmPosition: 1350, description: "Overnachting 2: Zagreb-gebied"),
                RouteStop(type: .end, city: "Dubrovnik", kmPosition: 1941, description: "Aankomst Dubrovnik jachthaven")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000008")!,
            destinationKey: "palma_mallorca",
            destinationLabel: "Palma de Mallorca",
            kmTotal: 1200,
            nightsNeeded: 1,
            via: "Parijs - Barcelona + ferry",
            switzerlandWarning: false,
            ferryRequired: true,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .sleep, city: "Perpignan", kmPosition: 1000, description: "Overnachting Perpignan-gebied"),
                RouteStop(type: .warn, city: "Barcelona", kmPosition: 1200, description: "Ferry naar Palma. Vraag direct stroom aan voor koeling!"),
                RouteStop(type: .end, city: "Palma de Mallorca", kmPosition: 1200, description: "Aankomst na ferry Palma de Mallorca")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000009")!,
            destinationKey: "corsica",
            destinationLabel: "Corsica",
            kmTotal: 1150,
            nightsNeeded: 1,
            via: "Lyon - Marseille + ferry",
            switzerlandWarning: false,
            ferryRequired: true,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting Lyon-gebied"),
                RouteStop(type: .warn, city: "Marseille", kmPosition: 1050, description: "Ferry naar Corsica. Vraag direct stroom aan voor koeling!"),
                RouteStop(type: .end, city: "Corsica", kmPosition: 1150, description: "Aankomst na ferry Corsica")
            ]
        ),
        Route(
            id: UUID(uuidString: "00000001-0000-0000-0000-000000000010")!,
            destinationKey: "sardinie",
            destinationLabel: "Sardinie",
            kmTotal: 1300,
            nightsNeeded: 1,
            via: "Lyon - Mont Blanc - Genua + ferry",
            switzerlandWarning: true,
            ferryRequired: true,
            stopCities: [
                RouteStop(type: .start, city: "Vierpolders", kmPosition: 0, description: "Vertrek WSY magazijn"),
                RouteStop(type: .warn, city: "Luxemburg", kmPosition: 350, description: "NIET via Zwitserland! Rij via Mont Blanc tunnel."),
                RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting Lyon-gebied"),
                RouteStop(type: .warn, city: "Genua", kmPosition: 1200, description: "Ferry naar Sardinie. Vraag direct stroom aan voor koeling!"),
                RouteStop(type: .end, city: "Sardinie", kmPosition: 1300, description: "Aankomst na ferry Sardinie")
            ]
        )
    ]
}
