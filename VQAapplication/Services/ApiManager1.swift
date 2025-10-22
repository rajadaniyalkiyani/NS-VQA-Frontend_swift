//////
//////  ApiManager.swift
//////  VQAapplication
//////
//////  Created by Macbook Pro on 18/09/2025.
//////
////
////import Foundation
////
////final class APIManager {
////    static let shared = APIManager()
////    private init() {}
////    
////    // Base URL for all requests
////    private let baseURL = "http://127.0.0.1:5001"
////    
////    // MARK: - Helper to build URL
////    private func endpoint(_ path: String) -> URL? {
////        return URL(string: baseURL + path)
////    }
////    
////    // MARK: - Login
////    func login(username: String, password: String, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
////        guard let url = endpoint("/users/login") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        var request = URLRequest(url: url)
////        request.httpMethod = "POST"
////        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
////        let body: [String: String] = ["username": username, "password": password]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
////        
////        URLSession.shared.dataTask(with: request) { data, response, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            do {
////                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////
////    
////    // Example for fetching cards
////    func fetchCards(token: String?, completion: @escaping (Result<[[String: Any]], Error>) -> Void) {
////        guard let url = endpoint("/cards") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        var request = URLRequest(url: url)
////        if let token = token {
////            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
////        }
////        
////        URLSession.shared.dataTask(with: request) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            do {
////                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
////                   let cards = json["cards"] as? [[String: Any]] {
////                    completion(.success(cards))
////                } else {
////                    completion(.failure(APIError.invalidResponse))
////                }
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////}
////
////// MARK: - Error Enum
////enum APIError: Error {
////    case invalidURL
////    case noData
////    case invalidResponse
////}
////import Foundation
////
////final class APIManager {
////    static let shared = APIManager()
////    private init() {}
////    
////    private let baseURL = "http://192.168.100.143:5001"
////    
////    private func endpoint(_ path: String) -> URL? {
////        return URL(string: baseURL + path)
////    }
////    
////    // MARK: - Login
////    func login(username: String, password: String, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
////        guard let url = endpoint("/users/login") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        var request = URLRequest(url: url)
////        request.httpMethod = "POST"
////        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
////        let body: [String: String] = ["username": username, "password": password]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
////        
////        URLSession.shared.dataTask(with: request) { data, _, error in
////            if let error = error { completion(.failure(error)); return }
////            guard let data = data else { completion(.failure(APIError.noData)); return }
////            
////            do {
////                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////    
////    // MARK: - Blind with Assistant
////    func fetchBlindWithAssistant(assistantId: Int, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
////        guard let url = endpoint("/blind-with-assistant") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        var request = URLRequest(url: url)
////        request.httpMethod = "POST"
////        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
////        let body: [String: Any] = ["assistant_id": assistantId]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
////        
////        URLSession.shared.dataTask(with: request) { data, _, error in
////            if let error = error { completion(.failure(error)); return }
////            guard let data = data else { completion(.failure(APIError.noData)); return }
////            
////            do {
////                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////    
////    
////    func getBlindByAssistant(assistantId: Int, completion: @escaping (Result<Blind, Error>) -> Void) {
////        guard let url = endpoint("/blind-with-assistant?id=\(assistantId)") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        URLSession.shared.dataTask(with: url) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            do {
////                let blind = try JSONDecoder().decode(Blind.self, from: data)
////                completion(.success(blind))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////
////    func getContactsByAssistant(assistantId: Int, completion: @escaping (Result<[Contact], Error>) -> Void) {
////        guard let url = endpoint("/contacts-by-assistant?assistant_id=\(assistantId)") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        URLSession.shared.dataTask(with: url) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            do {
////                let contacts = try JSONDecoder().decode([Contact].self, from: data)
////                completion(.success(contacts))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////
////    
////    // MARK: - Contacts by Assistant
////    func fetchContactsByAssistant(assistantId: Int, completion: @escaping (Result<[Contact], Error>) -> Void) {
////        guard let url = endpoint("/contacts-by-assistant") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        var request = URLRequest(url: url)
////        request.httpMethod = "POST"
////        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
////        let body: [String: Any] = ["assistant_id": assistantId]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
////        
////        URLSession.shared.dataTask(with: request) { data, _, error in
////            if let error = error { completion(.failure(error)); return }
////            guard let data = data else { completion(.failure(APIError.noData)); return }
////            
////            do {
////                let decoded = try JSONDecoder().decode([Contact].self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////}
////
////// MARK: - Error Enum
////enum APIError: Error {
////    case invalidURL
////    case noData
////    case invalidResponse
////}
//
//import Foundation
//
//final class APIManager {
//    static let shared = APIManager()
//    private init() {}
//    
//    private let baseURL = "http://127.0.0.1:5001/"
//    
//    private func endpoint(_ path: String) -> URL? {
//        return URL(string: baseURL + path)
//    }
//    
//    // MARK: Getting CFG
////    func fetchCFGRules(completion: @escaping ([CFGRule]?) -> Void) {
////            guard let url = URL(string: "\(baseURL)/get-rules") else {
////                print("Invalid URL")
////                completion(nil)
////                return
////            }
////
////            var request = URLRequest(url: url)
////            request.httpMethod = "GET"
////
////            URLSession.shared.dataTask(with: request) { data, response, error in
////                if let error = error {
////                    print("Error fetching rules: \(error.localizedDescription)")
////                    DispatchQueue.main.async {
////                        completion(nil)
////                    }
////                    return
////                }
////
////                guard let data = data else {
////                    print("No data received")
////                    DispatchQueue.main.async {
////                        completion(nil)
////                    }
////                    return
////                }
////                // Print raw JSON string
////                    if let jsonString = String(data: data, encoding: .utf8) {
////                        print("Raw JSON:", jsonString)
////                    }
////                    
////                    do {
////                        let decoded = try JSONDecoder().decode([CFGRule].self, from: data)
////                        DispatchQueue.main.async {
////                            self.rules = decoded
////                        }
////                    } catch {
////                        print("Error decoding JSON:", error)
////                    }
//////
//////                do {
//////                    let rules = try JSONDecoder().decode([CFGRule].self, from: data)
//////                    DispatchQueue.main.async {
//////                        completion(rules)
//////                    }
//////                } catch {
//////                    print("Error decoding JSON: \(error.localizedDescription)")
//////                    DispatchQueue.main.async {
//////                        completion(nil)
//////                    }
//////                }
////            }.resume()
////        }
//    
//    func fetchCFGRules(completion: @escaping (Result<[CFGRule], Error>) -> Void) {
//        guard let url = URL(string: baseURL + "nlp/get-rules") else {
//            completion(.failure(APIError.invalidURL))
//            return
//        }
//
////        URLSession.shared.dataTask(with: url) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////
////            do {
////                // Decode the JSON into array of CFGRule
////                let decoded = try JSONDecoder().decode([CFGRule].self, from: data)
////                completion(.success(decoded))
////            } catch {
////                print("Error decoding JSON:", error)
////                completion(.failure(error))
////            }
////        }.resume()
//        URLSession.shared.dataTask(with: url) { data, _, error in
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
////            if let raw = String(data: data, encoding: .utf8) {
////                print("RAW RESPONSE:\n", raw)
////            }
//            
//            do {
//                let decoded = try JSONDecoder().decode([CFGRule].self, from: data)
//                completion(.success(decoded))
//            } catch {
//                print("Error decoding JSON:", error)
//                completion(.failure(error))
//            }
//        }.resume()
//    }
////MARK: ADD VOCABULARY
//
//    func addVocabulary(postag: String, word: String, completion: @escaping (Result<String, Error>) -> Void) {
//            guard let url = URL(string: baseURL + "nlp/add-vocabulary") else {
//                completion(.failure(APIError.invalidURL))
//                return
//            }
//
//            var request = URLRequest(url: url)
//            request.httpMethod = "POST"
//            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//
//            let body: [String: String] = ["postag": postag, "word": word]
//
//            do {
//                request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
//            } catch {
//                completion(.failure(error))
//                return
//            }
//
//            URLSession.shared.dataTask(with: request) { data, _, error in
//                if let error = error {
//                    DispatchQueue.main.async {
//                        completion(.failure(error))
//                    }
//                    return
//                }
//
//                guard let data = data else {
//                    DispatchQueue.main.async {
//                        completion(.failure(APIError.noData))
//                    }
//                    return
//                }
//
//                do {
//                    // Parse JSON response
//                    if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
//                       let message = json["message"] as? String {
//                        DispatchQueue.main.async {
//                            completion(.success(message))
//                        }
//                    } else {
//                        DispatchQueue.main.async {
//                            completion(.failure(APIError.invalidResponse))
//                        }
//                    }
//                } catch {
//                    DispatchQueue.main.async {
//                        completion(.failure(error))
//                    }
//                }
//            }.resume()
//        }
////    MARK: ADDING CFG RULE
//    
//    func addRule(question: String, completion: @escaping (Result<String, Error>) -> Void) {
//            guard let url = URL(string: baseURL + "nlp/add-rule") else {
//                completion(.failure(APIError.invalidURL))
//                return
//            }
//            
//            var request = URLRequest(url: url)
//            request.httpMethod = "POST"
//            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//            
//            let body: [String: String] = ["question": question]
//            do {
//                request.httpBody = try JSONSerialization.data(withJSONObject: body)
//            } catch {
//                completion(.failure(error))
//                return
//            }
//            
//            URLSession.shared.dataTask(with: request) { data, _, error in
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
//                do {
//                    // Decode the response message
//                    if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
//                       let message = json["message"] as? String {
//                        completion(.success(message))
//                    } else {
//                        completion(.failure(APIError.invalidResponse))
//                    }
//                } catch {
//                    completion(.failure(error))
//                }
//            }.resume()
//        }
//    // MARK: - Login
////    func login(username: String, password: String, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
////        guard let url = endpoint("/users/login") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        var request = URLRequest(url: url)
////        request.httpMethod = "POST"
////        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
////        let body: [String: String] = ["username": username, "password": password]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
////        
////        URLSession.shared.dataTask(with: request) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            // Debug: log raw response
////            if let jsonStr = String(data: data, encoding: .utf8) {
////                print("Login API raw response: \(jsonStr)")
////            }
////            
////            do {
////                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
//// MARK: these all functions are written together login, fetchBlind , and fetchContacts
////    func login(username: String, password: String, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
////        guard let url = endpoint("/users/login") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        var request = URLRequest(url: url)
////        request.httpMethod = "POST"
////        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
////        let body: [String: String] = ["username": username, "password": password]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
////        
////        URLSession.shared.dataTask(with: request) { data, response, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            // <-- Add this line to see what API is actually returning
////            print("RAW LOGIN RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
////            
////            do {
////                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
//
//    
//    // MARK: - Fetch Blind by Assistant
////    func fetchBlind(for assistantID: Int, completion: @escaping (Result<Blind, Error>) -> Void) {
////        guard let url = endpoint("users/assistant/\(assistant_ID)/blinds") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////       URLSession.shared.dataTask(with: url) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            if let jsonStr = String(data: data, encoding: .utf8) {
////                print("Blind API raw response: \(jsonStr)")
////            }
////            
////            do {
////                let decoded = try JSONDecoder().decode(Blind.self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
////    MARK: handling multiple blind
////    func fetchBlind(for assistantID: Int, completion: @escaping (Result<[Blind], Error>) -> Void) {
////        guard let url = endpoint("users/assistant/\(assistantID)/blinds") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        URLSession.shared.dataTask(with: url) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            if let jsonStr = String(data: data, encoding: .utf8) {
////                print("Blind API raw response: \(jsonStr)")
////            }
////            
////            do {
////                // ✅ decode array
////                let blinds = try JSONDecoder().decode([Blind].self, from: data)
////                completion(.success(blinds))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
//// MARK: only handle first object in array
//    func fetchBlind(for assistantID: Int, completion: @escaping (Result<Blind, Error>) -> Void) {
//        guard let url = endpoint("users/assistant/\(assistantID)/blinds") else {
//            completion(.failure(APIError.invalidURL))
//            return
//        }
//        
//        URLSession.shared.dataTask(with: url) { data, _, error in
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
//            if let jsonStr = String(data: data, encoding: .utf8) {
//                print("Blind API raw response: \(jsonStr)")
//            }
//            
//            do {
//                let blinds = try JSONDecoder().decode([Blind].self, from: data)
//                if let first = blinds.first {
//                    completion(.success(first))   // ✅ return just the first Blind
//                } else {
//                    completion(.failure(APIError.noData))
//                }
//            } catch {
//                completion(.failure(error))
//            }
//        }.resume()
//    }
//
//
////    func fetchBlind(for assistantID: Int, completion: @escaping (Result<[Blind], Error>) -> Void) {
////        // ⚠️ No leading slash in path component
////        let url = baseURL.appendingPathComponent("users/assistant/\(assistantID)/blinds")
////
////        var request = URLRequest(url: url)
////        request.httpMethod = "GET"
////        
////        URLSession.shared.dataTask(with: request) { data, response, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            guard let data = data else {
////                completion(.failure(NSError(domain: "", code: -1,
////                                            userInfo: [NSLocalizedDescriptionKey: "No data"])))
////                return
////            }
////            
////            do {
////                let blinds = try JSONDecoder().decode([Blind].self, from: data)
////                completion(.success(blinds))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
//
//    // MARK: - Fetch Contacts by Assistant
////    func fetchContacts(for assistantID: Int, completion: @escaping (Result<[Contact], Error>) -> Void) {
////        guard let url = endpoint("users/contacts-by-assistant?assistant_id=\(assistantID)") else {
////            completion(.failure(APIError.invalidURL))
////            return
////        }
////        
////        URLSession.shared.dataTask(with: url) { data, _, error in
////            if let error = error {
////                completion(.failure(error))
////                return
////            }
////            
////            guard let data = data else {
////                completion(.failure(APIError.noData))
////                return
////            }
////            
////            if let jsonStr = String(data: data, encoding: .utf8) {
////                print("Contacts API raw response: \(jsonStr)")
////            }
////            
////            do {
////                let decoded = try JSONDecoder().decode([Contact].self, from: data)
////                completion(.success(decoded))
////            } catch {
////                completion(.failure(error))
////            }
////        }.resume()
////    }
//    func fetchContacts(for assistantID: Int, completion: @escaping (Result<[Contact], Error>) -> Void) {
//        // Build URL with query parameter
//        var components = URLComponents(string: "\(baseURL)/users/contacts-by-assistant")
//        components?.queryItems = [
//            URLQueryItem(name: "assistant_id", value: "\(assistantID)")
//        ]
//        
//        guard let url = components?.url else {
//            completion(.failure(APIError.invalidURL))
//            return
//        }
//        
//        URLSession.shared.dataTask(with: url) { data, _, error in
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
//            if let jsonStr = String(data: data, encoding: .utf8) {
//                print("Contacts API raw response: \(jsonStr)")
//            }
//            
//            do {
//                let contacts = try JSONDecoder().decode([Contact].self, from: data)
//                completion(.success(contacts))
//            } catch {
//                completion(.failure(error))
//            }
//        }.resume()
//    }
//
//
////    }
//// MARK: here is the combo version of login which brings assistant blind
//    func loginAndFetchData(username: String,
//                           password: String,
//                           completion: @escaping (Result<AssistantHomeData, Error>) -> Void) {
//        
//        // 1. Login first
//        login(username: username, password: password) { loginResult in
//            switch loginResult {
//            case .failure(let error):
//                completion(.failure(error))
//                
//            case .success(let loginResponse):
//                let assistantID = loginResponse.id  // assuming API gives `id`
//                
//                // 2. Fetch Blind
//                self.fetchBlind(for: assistantID) { blindResult in
//                    switch blindResult {
//                    case .failure(let error):
//                        completion(.failure(error))
//                        
//                    case .success(let blind):
//                        
//                        // 3. Fetch Contacts
//                        self.fetchContacts(for: assistantID) { contactsResult in
//                            switch contactsResult {
//                            case .failure(let error):
//                                completion(.failure(error))
//                                
//                            case .success(let contacts):
//                                // ✅ All done, return combined model
//                                let data = AssistantHomeData(
//                                    assistant: loginResponse,
//                                    blind: blind,
//                                    contacts: contacts
//                                )
//                                completion(.success(data))
//                            }
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//
//
//// MARK: - Error Enum
//enum APIError: Error {
//    case invalidURL
//    case noData
//    case invalidResponse
//}
