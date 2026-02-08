//
//  DIContainer.swift
//  LightspeedAviation
//
//  Created by Michael Novosad on 30.04.2024.
//

import Foundation
import Swinject

// MARK: - DIContainer (for SwiftUI as @Injected works for classes only)
public struct DIContainer {
    
    // MARK: - Singleton
    static private(set) var central: Container!
    
    // MARK: - Private init (as this is namespace)
    private init() {}
    
    // MARK: - Init central
    @discardableResult
    public static func initCentralContainer(with setupSteps: (Container) -> Void) -> Container {
        Self.central = Container()
//        Container.loggingFunction = nil // { logger.verbose($0) }
        setupSteps(Self.central)
        return Self.central
    }
}

extension Container {
    
    func inject<T>(name: String? = nil) -> T? {
        self.synchronize().resolve(T.self, name: name)
    }
    
    func injectAsync<T>(name: String? = nil) async -> T? {
        self.synchronize().resolve(T.self, name: name)
    }
}
