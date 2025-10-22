//
//  BlindHistoryAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 25/09/2025.
//
import Foundation

// MARK: - Response Model
struct BlindHistoryResponse: Decodable, Identifiable {
    var id: UUID { UUID() }  // makes it usable in SwiftUI Lists
    
    let question: String
    let answer: String
    let image_path: String?
    let created_at: String
}

class BlindHistoryAPI {
    
    func fetchHistory(completion: @escaping (Result<[BlindHistoryResponse], Error>) -> Void) {
        
        // Get assistant_id from UserDefaults
        let defaults = UserDefaults.standard
        let assistantId = defaults.integer(forKey: "user_id")
        guard assistantId != 0 else {
            completion(.failure(APIError.noData))
            return
        }
        
        // ✅ Matches Flask route
        let path = "history/getHistory/\(assistantId)"
        
        // POST request with no body
        APIManager.shared.request(path: path, method: "POST", body: nil) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            // Debug print raw response
            if let raw = String(data: data, encoding: .utf8) {
                print("RAW HISTORY RESPONSE:\n", raw)
            }
            
            do {
                let decoded = try JSONDecoder().decode([BlindHistoryResponse].self, from: data)
                print("Decoded History:", decoded)
                completion(.success(decoded))
            } catch {
                print("Decoding failed:", error)
                print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
                completion(.failure(error))
            }
        }
    }
}
