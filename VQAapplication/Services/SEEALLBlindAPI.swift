//
//  BlindWithAssistantResponse.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


//
//  SEEALLBlindAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//

//import Foundation
//
//// MARK: - Blind With Assistant Response Model
//struct BlindWithAssistantResponse: Decodable, Identifiable {
//    let blind_id: Int
//    let blind_name: String
//    let assistant_id: Int
//    let assistant_name: String
//    
//    // To conform with Identifiable for SwiftUI Lists
//    var id: Int { blind_id }
//}
//
//// MARK: - SEE ALL Blind API
//class SEEALLBlindAPI {
//    
//    func fetchAll(completion: @escaping (Result<[BlindWithAssistantResponse], Error>) -> Void) {
//        
//        // No body needed since it's a GET call
//        APIManager.shared.request(path: "users/blind-with-assistant", method: "GET", body: nil) { data, response, error in
//            
//            if let error = error {
//                completion(.failure(error))
//                return
//            }
//            
//            guard let data = data else {
//                completion(.failure(APIError.noData))
//                return
//            }
//            
//            // DEBUG: print raw response
//            if let raw = String(data: data, encoding: .utf8) {
//                print("RAW RESPONSE:\n", raw)
//            }
//            
//            do {
//                let decoded = try JSONDecoder().decode([BlindWithAssistantResponse].self, from: data)
//                print("Decoded:", decoded)
//                completion(.success(decoded))
//            } catch {
//                print("Decoding failed:", error)
//                print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
//                completion(.failure(error))
//            }
//        }
//    }
//}
import Foundation

// MARK: - Blind With Assistant Response Model
struct BlindWithAssistantResponse: Decodable, Identifiable {
    let id: Int
    let blind_name: String
    let blind_age: Int
    let blind_gender: String
    let assistant_id: Int
    let assistant_name: String
    
    // Conform to Identifiable
    var uuid: Int { id }
}

// MARK: - SEE ALL Blind API
class SEEALLBlindAPI {
    
    func fetchAll(completion: @escaping (Result<[BlindWithAssistantResponse], Error>) -> Void) {
        
        APIManager.shared.request(path: "users/blind-with-assistant", method: "GET", body: nil) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            // DEBUG: print raw response
            if let raw = String(data: data, encoding: .utf8) {
                print("RAW RESPONSE:\n", raw)
            }
            
            do {
                let decoded = try JSONDecoder().decode([BlindWithAssistantResponse].self, from: data)
                print("Decoded:", decoded)
                completion(.success(decoded))
            } catch {
                print("Decoding failed:", error)
                print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
                completion(.failure(error))
            }
        }
    }
}
