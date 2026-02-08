//
//  MuscleGroup.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import Foundation

enum MuscleGroup: String, CaseIterable, Codable, Equatable {
    case chest, back, legs, shoulders, arms, core

    var title: String {
        switch self {
        case .chest:
            return String(localized: "chest")
        case .back:
            return "Back"
        case .legs:
            return String(localized: "legs")
        case .shoulders:
            return "Shoulders"
        case .arms:
            return "Arms"
        case .core:
            return "Core"
        }
    }
    
    var titleKey: String { "muscle_group_\(rawValue)" }
}
