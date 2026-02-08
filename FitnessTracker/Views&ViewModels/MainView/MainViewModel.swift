//
//  MainViewModel.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import SwiftUI

@Observable final class MainViewModel {
    
    var sessions: [TrainingHistory] = []
    var startDate = Date().formatted(.dateTime.day().month().year().hour().minute())
    var selectedMuscleGroup: MuscleGroup = .arms {
        didSet {
            exercises = ExercisesModel.exerciseNames(for: selectedMuscleGroup)
            selectedExercise = ExercisesModel.exerciseNames(for: selectedMuscleGroup).first ?? ""
        }
    }
    
    var selectedExercise: String = ExercisesModel.exerciseNames(for: .arms).first ?? ""
    var exercises: [String] = ExercisesModel.exerciseNames(for: .arms)
    
    init() {
        
    }
    
    func subscribe() {
        
    }
}
