//
//  TrainingSet.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import Foundation

final class TrainingSet {
    var muscleGroup: MuscleGroupModel
    var exercise: ExercisesModel
    var set: Int
    var repetitions: Int
    var time: Date
    
    init(muscleGroup: MuscleGroupModel, exercise: ExercisesModel, set: Int, repetitions: Int, time: Date) {
        self.muscleGroup = muscleGroup
        self.exercise = exercise
        self.set = set
        self.repetitions = repetitions
        self.time = time
    }
}
