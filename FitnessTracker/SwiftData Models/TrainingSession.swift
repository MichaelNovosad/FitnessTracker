//
//  TrainingSession.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import Foundation

final class TrainingSession {
    var id: UUID
    var trainingDate: Date
    var startTime: Date
    var endTime: Date
    var duration: TimeInterval
    var sets: [TrainingSet]
    
    init(id: UUID, trainingDate: Date, startTime: Date, endTime: Date, duration: TimeInterval, sets: [TrainingSet]) {
        self.id = id
        self.trainingDate = trainingDate
        self.startTime = startTime
        self.endTime = endTime
        self.duration = duration
        self.sets = sets
    }
}
