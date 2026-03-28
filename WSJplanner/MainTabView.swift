import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            TripPlanningView()
                .tabItem {
                    Label("Rit plannen", systemImage: "map.fill")
                }

            AccommodationView()
                .tabItem {
                    Label("Overnachtingen", systemImage: "bed.double.fill")
                }

            ChecklistView()
                .tabItem {
                    Label("Checklist", systemImage: "checklist")
                }

            EmergencyContactsView()
                .tabItem {
                    Label("Contacten", systemImage: "phone.fill")
                }
        }
        .tint(.wsyOrange)
    }
}

#Preview {
    MainTabView()
}
