//
//  liveliverdonorApp.swift
//  liveliverdonor
//
//  Created by Kel on 9/20/26.
//

import CoreData
import SwiftUI
import Combine

class AccountManager : ObservableObject {
    @Published var id: String?
    
    func login(id: String) {
        self.id = id
    }
}

@main
struct liveliverdonorApp: App {
    let persistenceController = PersistenceController.shared
    @StateObject var accountManager = AccountManager()

    var body: some Scene {
        WindowGroup {
            if accountManager.id != nil {
                WelcomePageView(filter: accountManager.id!)
                    .environmentObject(accountManager)
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            } else {
                GetStartedPageView()
                    .environmentObject(accountManager)
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            }
        }
    }
}
