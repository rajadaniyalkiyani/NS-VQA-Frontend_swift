//
//  ContactAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//

import Foundation

//struct BlindResponse: Decodable, Identifiable ,Equatable{
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    let assistant_id: Int
//    let pic: String
//}
//struct BlindResponse: Codable, Identifiable, Equatable {
//    let id: Int                   // this is the blind's identifier from the API
//    let assistantId: Int
//    let assistantName: String
//    let blindName: String
//    let blindAge: Int
//    let blindGender: String
//
//    enum CodingKeys: String, CodingKey {
//        case id
//        case assistantId = "assistant_id"
//        case assistantName = "assistant_name"
//        case blindName = "blind_name"
//        case blindAge = "blind_age"
//        case blindGender = "blind_gender"
//    }
//}
struct BlindResponse: Codable, Identifiable {
    let id: Int
    let assistantId: Int
    let name: String
    let age: Int
    let gender: String
    let pic: String

    enum CodingKeys: String, CodingKey {
        case id
        case assistantId = "assistant_id"
        case name
        case age
        case gender
        case pic
    }
}

import Foundation

class BlindAPI {

    func fetchBlinds(assistantId: Int, completion: @escaping (Result<[BlindResponse], Error>) -> Void) {
        
        let path = "users/assistant/\(assistantId)/blinds"
        
        // No body needed since it's a GET request
        APIManager.shared.request(path: path, method: "GET", body: nil) { data, response, error in
            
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
                let decoded = try JSONDecoder().decode([BlindResponse].self, from: data)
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


