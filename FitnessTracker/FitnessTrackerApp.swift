//
//  FitnessTrackerApp.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import SwiftUI

@main
struct FitnessTrackerApp: App {
    
    init() {
        DIContainer.initCentralContainer { container in
            container.setupCoreDependencies()
        }
    }
    
    var body: some Scene {
        WindowGroup {
            AddNewEntryView()
        }
    }
}
