//
//  TrainingSession+CoreDataProperties.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 15.02.2026.
//
//

public import Foundation
public import CoreData


public typealias TrainingSessionCoreDataPropertiesSet = NSSet

extension TrainingSession {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TrainingSession> {
        return NSFetchRequest<TrainingSession>(entityName: "TrainingSession")
    }

    @NSManaged public var endDate: Date?
    @NSManaged public var id: UUID?
    @NSManaged public var startDate: Date?
    @NSManaged public var trainingDate: Date?
    @NSManaged public var setItems: NSSet?
    @NSManaged public var trainingHistory: TrainingHistory?

}

// MARK: Generated accessors for setItems
extension TrainingSession {

    @objc(addSetItemsObject:)
    @NSManaged public func addToSetItems(_ value: TrainingSet)

    @objc(removeSetItemsObject:)
    @NSManaged public func removeFromSetItems(_ value: TrainingSet)

    @objc(addSetItems:)
    @NSManaged public func addToSetItems(_ values: NSSet)

    @objc(removeSetItems:)
    @NSManaged public func removeFromSetItems(_ values: NSSet)

}

extension TrainingSession : Identifiable {

}
