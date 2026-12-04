//
//  liveliverdonorApp.swift
//  liveliverdonor
//
//  Created by Kel on 9/20/26.
//

import CoreData
import SwiftUI

@main
struct liveliverdonorApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            GetStartedPageView().environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
