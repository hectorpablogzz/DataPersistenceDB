//
//  DataPersistenceDBApp.swift
//  DataPersistenceDB
//
//  Created by Héctor Pablo González on 19/10/25.
//

import SwiftUI
import SwiftData

@main
struct DataPersistenceDBApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: CaficultorModel.self)
        }
        
    }
}
