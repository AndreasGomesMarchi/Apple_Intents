//
//  OpenFavoritesIntent.swift
//  Coffee
//
//  Created by Andreas Gomes Marchi on 10/10/25.
//

import AppIntents

struct OpenFavoritesIntent: AppIntent { //App Intend no shortcuts
    
    static var title: LocalizedStringResource = "Open Favorites"
    static var description = IntentDescription("Opens the favorite screen in the coffe shop app.")
    static var openAppWhenRun: Bool = true //Serve para o sistema saber que ele precisa abrir o app quando o trigger e ativado
    
    @Dependency //Forma de acessar o modelo compartilhado do app diretamente na intent.
    var model: Model
    
    @MainActor
    func perform() async throws -> some IntentResult {
        model.selectedTab = .favorites
        return .result()
    }
    
}
    
    extension OpenFavoritesIntent {
        static var appShortcuts: [AppShortcut] {
            [
                AppShortcut(
                    intent: OpenFavoritesIntent(),
                    phrases: [
                        "Open my favorites in \(.applicationName)",
                        "Show my favorites in \(.applicationName)",
                        "Open favorites tab in \(.applicationName)",
                        "Show favorites in \(.applicationName)",
                        "Go to favorites in \(.applicationName)"
                    ],
                    shortTitle: "Open Favorites",
                    systemImageName: "heart.fill"
                )
            ]
        }
    }

