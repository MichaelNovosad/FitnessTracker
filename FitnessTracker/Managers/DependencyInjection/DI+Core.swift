//
//  DI+Core.swift
//  LightspeedAviation
//
//  Created by Michael Novosad on 30.04.2024.
//

import Foundation
import Swinject

extension Container {
    
  public func setupCoreDependencies() {
      self.register(MainViewModel.self) { _ in MainViewModel() }
          .inObjectScope(.weak)
  }
}
