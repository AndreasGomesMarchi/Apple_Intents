import AppIntents
import SwiftUI

@main
struct CoffeeApp: App {
    
    @State var model: Model
    
    init() {
        let newModel = Model()
        model = newModel
        
        AppDependencyManager.shared.add(dependency: newModel) //Onde o modulo e registrado
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(model)
        }
    }
}
