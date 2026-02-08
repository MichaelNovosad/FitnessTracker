//
//  TrainingHistory.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import Foundation

final class TrainingHistory {
    var trainingSessions: [TrainingSession]
    
    init(trainingSessions: [TrainingSession]) {
        self.trainingSessions = trainingSessions
    }
}
