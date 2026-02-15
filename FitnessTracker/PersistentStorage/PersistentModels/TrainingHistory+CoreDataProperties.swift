//
//  TrainingHistory+CoreDataProperties.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 15.02.2026.
//
//

public import Foundation
public import CoreData


public typealias TrainingHistoryCoreDataPropertiesSet = NSSet

extension TrainingHistory {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TrainingHistory> {
        return NSFetchRequest<TrainingHistory>(entityName: "TrainingHistory")
    }

    @NSManaged public var sessionItems: NSOrderedSet?

}

// MARK: Generated accessors for sessionItems
extension TrainingHistory {

    @objc(insertObject:inSessionItemsAtIndex:)
    @NSManaged public func insertIntoSessionItems(_ value: TrainingSession, at idx: Int)

    @objc(removeObjectFromSessionItemsAtIndex:)
    @NSManaged public func removeFromSessionItems(at idx: Int)

    @objc(insertSessionItems:atIndexes:)
    @NSManaged public func insertIntoSessionItems(_ values: [TrainingSession], at indexes: NSIndexSet)

    @objc(removeSessionItemsAtIndexes:)
    @NSManaged public func removeFromSessionItems(at indexes: NSIndexSet)

    @objc(replaceObjectInSessionItemsAtIndex:withObject:)
    @NSManaged public func replaceSessionItems(at idx: Int, with value: TrainingSession)

    @objc(replaceSessionItemsAtIndexes:withSessionItems:)
    @NSManaged public func replaceSessionItems(at indexes: NSIndexSet, with values: [TrainingSession])

    @objc(addSessionItemsObject:)
    @NSManaged public func addToSessionItems(_ value: TrainingSession)

    @objc(removeSessionItemsObject:)
    @NSManaged public func removeFromSessionItems(_ value: TrainingSession)

    @objc(addSessionItems:)
    @NSManaged public func addToSessionItems(_ values: NSOrderedSet)

    @objc(removeSessionItems:)
    @NSManaged public func removeFromSessionItems(_ values: NSOrderedSet)

}

extension TrainingHistory : Identifiable {

}
