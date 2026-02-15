//
//  MuscleGroupModel+CoreDataProperties.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 15.02.2026.
//
//

public import Foundation
public import CoreData


public typealias MuscleGroupModelCoreDataPropertiesSet = NSSet

extension MuscleGroupModel {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<MuscleGroupModel> {
        return NSFetchRequest<MuscleGroupModel>(entityName: "MuscleGroupModel")
    }

    @NSManaged public var muscleGroup: NSDecimalNumber?
    @NSManaged public var trainingSet: TrainingSet?

}

extension MuscleGroupModel : Identifiable {

}
