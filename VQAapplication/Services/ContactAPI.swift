////
////  ContactAPI.swift
////  VQAapplication
////
////  Created by Macbook Pro on 22/09/2025.
////
//
//import Foundation
//
//struct ContactResponse: Decodable, Identifiable {
//    var id: UUID { UUID() }  // computed property for SwiftUI Identifiable
//    
//    let blind_id: Int
//    let blind_name: String
//    let contact_id: Int
//    let contact_name: String
//    let relation: String
//    let pic_path: String?   // <- made optional, because backend may send None
//}
//
//class ContactAPI {
//    
//    func fetchContacts(completion: @escaping (Result<[ContactResponse], Error>) -> Void) {
//        
//        let defaults = UserDefaults.standard
//        let assistantId = defaults.integer(forKey: "user_id")
//        guard assistantId != 0 else {
//            completion(.failure(APIError.noData))
//            return
//        }
//        
//        // ✅ Fixed path (matches Flask route)
//        let path = "users/contacts-by-assistant?assistant_id=\(assistantId)"
//        
//        APIManager.shared.request(path: path, method: "GET", body: nil) { data, response, error in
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
//            // Debug print raw response
//            if let raw = String(data: data, encoding: .utf8) {
//                print("RAW RESPONSE:\n", raw)
//            }
//            
//            do {
//                let decoded = try JSONDecoder().decode([ContactResponse].self, from: data)
//                print("Decoded Contacts:", decoded)
//                completion(.success(decoded))
//            } catch {
//                print("Decoding failed:", error)
//                print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
//                completion(.failure(error))
//            }
//        }
//    }
//}
// MARK: this is updated
//import Foundation
//
//struct ContactResponse: Decodable, Identifiable {
//    var id: UUID { UUID() }  // computed property for SwiftUI Identifiable
//    
//    let blind_id: Int
//    let blind_name: String
//    let contact_id: Int
//    let contact_name: String
//    let relation: String
//    let pic_path: String?   // <- optional, because backend may send None
//}
//
//class ContactAPI {
//    
//    func fetchContacts(completion: @escaping (Result<[ContactResponse], Error>) -> Void) {
//        let defaults = UserDefaults.standard
//        let assistantId = defaults.integer(forKey: "user_id")
//        guard assistantId != 0 else {
//            completion(.failure(APIError.noData))
//            return
//        }
//        
//        let path = "users/contacts-by-assistant?assistant_id=\(assistantId)"
//        
//        APIManager.shared.request(path: path, method: "GET", body: nil) { data, response, error in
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
//            if let raw = String(data: data, encoding: .utf8) {
//                print("RAW RESPONSE:\n", raw)
//            }
//            
//            do {
//                let decoded = try JSONDecoder().decode([ContactResponse].self, from: data)
//                completion(.success(decoded))
//            } catch {
//                completion(.failure(error))
//            }
//        }
//    }
//    
//    // ✅ NEW: Add Contact
//    func addContact(_ request: ContactRequest, completion: @escaping (Result<ContactResponse, Error>) -> Void) {
//        let path = "users/add-contact"
//        
//        do {
//            let body = try JSONEncoder().encode(request)
//            
//            APIManager.shared.request(path: path, method: "POST", body: body) { data, response, error in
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
//                if let raw = String(data: data, encoding: .utf8) {
//                    print("RAW ADD RESPONSE:\n", raw)
//                }
//                
//                do {
//                    let decoded = try JSONDecoder().decode(ContactResponse.self, from: data)
//                    completion(.success(decoded))
//                } catch {
//                    completion(.failure(error))
//                }
//            }
//        } catch {
//            completion(.failure(error))
//        }
//    }
//}
//
// tpp updated
//import Foundation
//
//struct ContactResponse: Decodable, Identifiable {
//    var id: UUID { UUID() }  // SwiftUI Identifiable
//    
//    let blind_id: Int
//    let blind_name: String
//    let contact_id: Int
//    let contact_name: String
//    let relation: String
//    let pic_path: String?   // <- optional, because backend may send null
//}

//class ContactAPI {
//    
//    // ✅ Fetch all contacts for logged-in assistant
//    func fetchContactsByAssistant(completion: @escaping (Result<[ContactResponse], Error>) -> Void) {
//        let defaults = UserDefaults.standard
//        let assistantId = defaults.integer(forKey: "user_id")
//        guard assistantId != 0 else {
//            completion(.failure(APIError.noData))
//            return
//        }
//        
//        let path = "users/contacts-by-assistant?assistant_id=\(assistantId)"
//        
//        APIManager.shared.request(path: path, method: "GET", body: nil) { data, _, error in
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
//            if let raw = String(data: data, encoding: .utf8) {
//                print("RAW RESPONSE (assistant):\n", raw)
//            }
//            
//            do {
//                let decoded = try JSONDecoder().decode([ContactResponse].self, from: data)
//                completion(.success(decoded))
//            } catch {
//                completion(.failure(error))
//            }
//        }
//    }
//    
//    // ✅ Fetch contacts for a specific blind user
//    func fetchContactsByBlind(blindId: Int, completion: @escaping (Result<[ContactResponse], Error>) -> Void) {
//        let defaults = UserDefaults.standard
//        let assistantId = defaults.integer(forKey: "user_id")
//        guard assistantId != 0 else {
//            completion(.failure(APIError.noData))
//            return
//        }
//        
//        // Adjust this path to match your backend route
//        let path = "contacts/user/\(blindId)"
//        
//        APIManager.shared.request(path: path, method: "GET", body: nil) { data, _, error in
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
//            if let raw = String(data: data, encoding: .utf8) {
//                print("RAW RESPONSE (blind \(blindId)):\n", raw)
//            }
//            
//            do {
//                let decoded = try JSONDecoder().decode([ContactResponse].self, from: data)
//                completion(.success(decoded))
//            } catch {
//                completion(.failure(error))
//            }
//        }
//    }
//    
//    // ✅ Add new contact
//    func addContact(_ request: ContactRequest, completion: @escaping (Result<ContactResponse, Error>) -> Void) {
//        let path = "users/add-contact"
//        
//        do {
//            let body = try JSONEncoder().encode(request)
//            
//            APIManager.shared.request(path: path, method: "POST", body: body) { data, _, error in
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
//                if let raw = String(data: data, encoding: .utf8) {
//                    print("RAW ADD RESPONSE:\n", raw)
//                }
//                
//                do {
//                    let decoded = try JSONDecoder().decode(ContactResponse.self, from: data)
//                    completion(.success(decoded))
//                } catch {
//                    completion(.failure(error))
//                }
//            }
//        } catch {
//            completion(.failure(error))
//        }
//    }
//}
//
import Foundation

struct ContactResponse: Decodable, Identifiable {
    var id: UUID { UUID() }  // SwiftUI Identifiable
    
    let blind_id: Int
    let blind_name: String
    let contact_id: Int
    let contact_name: String
    let relation: String
    let pic_path: String?   // <- optional, because backend may send null
}

class ContactAPI {
    
    // ✅ Fetch contacts for a specific blind user
    func fetchContacts(blindId: Int, completion: @escaping (Result<[ContactResponse], Error>) -> Void) {
        
        // This directly matches your backend route: /user/<int:user_id>
        let path = "contacts/user/\(blindId)"
        
        APIManager.shared.request(path: path, method: "GET", body: nil) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            if let raw = String(data: data, encoding: .utf8) {
                print("RAW RESPONSE (blind \(blindId)):\n", raw)
            }
            
            do {
                let decoded = try JSONDecoder().decode([ContactResponse].self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }
    }
}
