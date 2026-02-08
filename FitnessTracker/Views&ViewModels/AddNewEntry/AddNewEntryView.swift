//
//  AddNewEntryView.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import SwiftUI

struct AddNewEntryView: View {
    @State var viewModel: MainViewModel = DIContainer.central.inject()!
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                HStack {
                    Text("__Selected muscle group:__")
                    Picker("Select muscle", selection: $viewModel.selectedMuscleGroup) {
                        ForEach(MuscleGroup.allCases, id: \.self) { item in
                            Text(item.title)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                HStack {
                    Text("__Select exercise:__")
                    Picker("Select exercise", selection: $viewModel.selectedExercise) {
                        ForEach(viewModel.exercises, id: \.self) { item in
                            Text(item)
                        }
                    }
                    Spacer()
                    .pickerStyle(.menu)
                }
                Spacer()
            }
            .padding([.top, .leading])
            .navigationTitle("New set")
        }
    }
}

#Preview {
    AddNewEntryView()
}
