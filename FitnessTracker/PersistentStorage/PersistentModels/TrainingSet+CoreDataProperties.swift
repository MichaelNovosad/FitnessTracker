//
//  TrainingSet+CoreDataProperties.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 15.02.2026.
//
//

public import Foundation
public import CoreData


public typealias TrainingSetCoreDataPropertiesSet = NSSet

extension TrainingSet {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TrainingSet> {
        return NSFetchRequest<TrainingSet>(entityName: "TrainingSet")
    }

    @NSManaged public var repetitions: NSDecimalNumber?
    @NSManaged public var setNumber: NSDecimalNumber?
    @NSManaged public var timeOfSet: Date?
    @NSManaged public var comment: String?
    @NSManaged public var exercise: ExercisesModel?
    @NSManaged public var muscleGroup: MuscleGroupModel?
    @NSManaged public var trainingSession: TrainingSession?

}

extension TrainingSet : Identifiable {

}
