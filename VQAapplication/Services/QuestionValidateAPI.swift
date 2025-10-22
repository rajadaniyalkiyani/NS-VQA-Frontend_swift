//
//  CFGValidateAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//

import Foundation

// MARK: - Validate Response Model
struct CFGValidateResponse: Decodable {
    let message: String
}

// MARK: - CFG Validate API
class CFGValidateAPI {
    
    func validate(question: String, completion: @escaping (Result<CFGValidateResponse, Error>) -> Void) {
        
        let body: [String: String] = ["question": question]
        let jsonData: Data
        do {
            jsonData = try JSONSerialization.data(withJSONObject: body)
        } catch {
            completion(.failure(error))
            return
        }
        
        // Use centralized request function
        APIManager.shared.request(path: "nlp/validate", method: "POST", body: jsonData) { data, response, error in
            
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
                let decoded = try JSONDecoder().decode(CFGValidateResponse.self, from: data)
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
