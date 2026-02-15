//
//  ExercisesModel+CoreDataProperties.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 15.02.2026.
//
//

public import Foundation
public import CoreData


public typealias ExercisesModelCoreDataPropertiesSet = NSSet

extension ExercisesModel {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ExercisesModel> {
        return NSFetchRequest<ExercisesModel>(entityName: "ExercisesModel")
    }

    @NSManaged public var exerciseName: String?
    @NSManaged public var trainingSet: TrainingSet?

}

extension ExercisesModel : Identifiable {

}
