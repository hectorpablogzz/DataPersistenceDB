//
//  ContentView.swift
//  DataPersistenceDB
//
//  Created by Héctor Pablo González on 19/10/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \CaficultorModel.name) private var caficultores: [CaficultorModel]
    
    @StateObject private var VM = CaficultorVM()
    
    @State private var isShowingItemSheet = false
    @State private var caficultorToEdit: CaficultorModel?
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(caficultores) { caficultor in
                    CaficultorRow(caficultor: caficultor)
                        .onTapGesture {
                            caficultorToEdit = caficultor
                        }
                }
            }
            .navigationTitle("Caficultores")
            .sheet(isPresented: $isShowingItemSheet) {
                CaficultorSheet()
            }
            .sheet(item: $caficultorToEdit) { caficultor in
                CaficultorSheet(caficultor: caficultor, isNew: false)
            }
            .toolbar {
                Button("Agregar", systemImage: "plus") {
                    isShowingItemSheet = true
                }
            }
            
        }
        .task(priority: .userInitiated) {
            let container = modelContext.container
            let bgActor = CaficultorModel.BackgroundActor(modelContainer: container)
            
            do {
                try await bgActor.importCaficultores()
            
                
            } catch {
                print("Error importing caficultores: \(error)")
            }
            
            print(caficultores)
        }
        
    }
}

struct CaficultorRow: View {
    var caficultor: CaficultorModel
    var body: some View {
        VStack {
            Text("\(caficultor.name) \(caficultor.lastname)")
                .bold()
            Text(caficultor.gender)
                .italic()
            Text(caficultor.address)
                .italic()
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [CaficultorModel.self], inMemory: true)
}
