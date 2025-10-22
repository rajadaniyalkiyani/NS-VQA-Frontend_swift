//
//  APIManagerGeneral.swift
//  VQAapplication
//
//  Created by Macbook Pro on 21/09/2025.
//

import Foundation
class APIManager {
    static let shared = APIManager()
    let baseURL = "http://127.0.0.1:5002/"
    
    private init() {}
    
    // Helper function (internal use only)
    private func endpoint(_ path: String) -> URL? {
        return URL(string: baseURL + path)
    }
    
    // Main function (public)
    func request(path: String,
                 method: String = "GET",
                 body: Data? = nil,
                 completion: @escaping (Data?, URLResponse?, Error?) -> Void) {

        guard let url = endpoint(path) else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body

        // ✅ Add this line if sending JSON
        if body != nil {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        URLSession.shared.dataTask(with: request, completionHandler: completion).resume()
    }
}
// MARK: - Error Enum
//enum APIError: Error {
//    case invalidURL
//    case noData
//    case invalidResponse
//}
enum APIError: Error {
    case invalidURL
    case noData
    case invalidResponse
    case custom(String)    // <--- add this
}
