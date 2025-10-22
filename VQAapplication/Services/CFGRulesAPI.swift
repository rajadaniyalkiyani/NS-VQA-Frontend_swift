//
//  CFGRulesAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 21/09/2025.
//


import Foundation

class CFGRulesAPI {
    func fetchCFGRules(completion: @escaping (Result<[CFGRule], Error>) -> Void) {
        APIManager.shared.request(path: "/nlp/get-rules") { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode([CFGRule].self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }
    }
}
