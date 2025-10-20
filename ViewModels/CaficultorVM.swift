//
//  CaficultorVM.swift
//  DataPersistenceDB
//
//  Created by Héctor Pablo González on 19/10/25.
//

import Foundation
import Combine

@MainActor
class CaficultorVM: ObservableObject {
    
    
    init() {
        
    }
    
    func addCaficultor(_ caficultor: Caficultor) async {
        print(caficultor.name)
        guard let url = URL(string: "http://192.168.0.126:5050/caficultores") else { return }
        
        do {
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let encoded = try encoder.encode(caficultor)
            request.httpBody = encoded
            
            let (data, _) = try await URLSession.shared.data(for: request)

        } catch {
            print("Error al agregar caficultor: \(error.localizedDescription)")
        }
    }
    
    // PUT (Actualizar un caficultor existente)
    func updateCaficultor(_ caficultor: Caficultor) async {
        guard let url = URL(string: "http://192.168.0.126:5050/caficultores/\(caficultor.id)") else { return }
        
        do {
            var request = URLRequest(url: url)
            request.httpMethod = "PUT"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let encoded = try encoder.encode(caficultor)
            request.httpBody = encoded
            
            let (data, _) = try await URLSession.shared.data(for: request)
            
        } catch {
            print("Error al actualizar caficultor: \(error.localizedDescription)")
        }
    }
}
