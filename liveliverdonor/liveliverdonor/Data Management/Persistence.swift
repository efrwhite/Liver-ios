//
//  Persistence.swift
//  liveliverdonor
//
//  Created by Kel on 11/28/26.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "AccountDatabase")
        
        container.loadPersistentStores{ (description, error) in
            if let error = error as NSError? {
                fatalError("Container load failed: \(error)")
            }
        }
    }
    
}
