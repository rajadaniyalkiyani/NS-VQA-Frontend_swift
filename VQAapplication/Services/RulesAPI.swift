//
//  RulesAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 21/09/2025.
//


import Foundation

class RulesAPI {
    func addRule(question: String, completion: @escaping (Result<String, Error>) -> Void) {
        let body: [String: String] = ["question": question]
        
        do {
            let jsonBody = try JSONSerialization.data(withJSONObject: body)
            
            APIManager.shared.request(path: "/nlp/add-rule",
                                      method: "POST",
                                      body: jsonBody) { data, _, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                guard let data = data else {
                    completion(.failure(APIError.noData))
                    return
                }
                
                do {
                    if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                       let message = json["message"] as? String {
                        completion(.success(message))
                    } else {
                        completion(.failure(APIError.invalidResponse))
                    }
                } catch {
                    completion(.failure(error))
                }
            }
        } catch {
            completion(.failure(error))
        }
    }
}
