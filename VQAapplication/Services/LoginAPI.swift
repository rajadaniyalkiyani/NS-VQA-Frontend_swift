//////
//////  LoginAPI.swift
//////  VQAapplication
//////
//////  Created by Macbook Pro on 21/09/2025.
//////
////import Foundation
////
//////struct LoginResponse: Decodable {
//////    let id: Int?
//////    let name: String?
//////    let age: Int?
//////    let gender: String?
//////    let message: String
//////}
////
////class LoginAPI {
////    
////    func login(username: String,
////               password: String,
////               completion: @escaping (Result<LoginResponse, Error>) -> Void) {
////        
////        let path = "users/login"
////        let params: [String: Any] = [
////            "username": username,
////            "password": password
////        ]
////        
////        guard let body = try? JSONSerialization.data(withJSONObject: params) else {
////            completion(.failure(NSError(domain: "InvalidParameters", code: 0)))
////            return
////        }
////        
////        APIManager.shared.request(path: path, method: "POST", body: body) { data, response, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            
////            guard let data = data else {
////                completion(.failure(NSError(domain: "NoData", code: 0)))
////                return
////            }
////            
////            do {
////                        let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
////                        completion(.success(decoded))
////                    } catch {
////                        print("Decoding failed:", error)
////                        print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
////                        completion(.failure(error))
////                    }
////        }
////    }
////}
////
//// MARK: Version2
//import Foundation
//
//// MARK: - Login Response Model
//
//// MARK: - Login API
//class LoginAPI {
//        
//        func login(username: String, password: String, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
//            
//            let body: [String: String] = ["username": username, "password": password]
//            let jsonData: Data
//            do {
//                jsonData = try JSONSerialization.data(withJSONObject: body)
//            } catch {
//                completion(.failure(error))
//                return
//            }
//            
//            // Use centralized request function
//            APIManager.shared.request(path: "users/login", method: "POST", body: jsonData) { data, response, error in
//                
//                if let error = error {
//                    completion(.failure(error))
//                    return
//                }
//                
//                guard let data = data else {
//                    completion(.failure(APIError.noData))
//                    return
//                }
//                
//                // DEBUG: print raw response
//                if let raw = String(data: data, encoding: .utf8) {
//                    print("RAW RESPONSE:\n", raw)
//                }
//                
//                // ✅ Paste it here to decode the response and print raw JSON if needed
//                do {
//                    let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
//                    print("Decoded:", decoded)
//                    completion(.success(decoded))
//                } catch {
//                    print("Decoding failed:", error)
//                    print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
//                    completion(.failure(error))
//                }
//            }
//        }
//    }
//
//
// MARK: Again built in version3.3

//
//  LoginAPI.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//

import Foundation
import Foundation

// MARK: - Login Response Model
struct LoginResponse: Decodable ,Hashable {
    let id: Int?
    let name: String?
    let age: Int?
    let gender: String?
    let message: String
}


class LoginAPI {
    
    func login(username: String,
               password: String,
               completion: @escaping (Result<LoginResponse, Error>) -> Void) {
        
        let body: [String: String] = [
            "username": username,
            "password": password
        ]
        
        let jsonData: Data
        do {
            jsonData = try JSONSerialization.data(withJSONObject: body)
        } catch {
            completion(.failure(error))
            return
        }
        
        // Use centralized request function
        APIManager.shared.request(path: "users/login", method: "POST", body: jsonData) { data, response, error in
            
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
                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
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

