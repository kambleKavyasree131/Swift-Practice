import SwiftUI
import SwiftData

@main
struct app2App: App {
    //ModelContainer manages the storage and persistence of SwiftData models.
    var shareModelContainer: ModelContainer = {
        //it desfines that what type of models arre included in this database
        let schema = Schema([Item.self])
        //it specifies that how swiftdata should store the datab model scchema
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )
        do {
            return try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(shareModelContainer)
    }
}
