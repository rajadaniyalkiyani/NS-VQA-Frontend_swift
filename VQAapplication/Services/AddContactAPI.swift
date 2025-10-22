//
//  AddContactResponse.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


//import Foundation
//import UIKit
//
//// MARK: - Response Model
////struct AddContactResponse: Decodable {
////    let message: String
////    let contact_id: Int
////    let saved_images: [String]
////}
//struct AddContactResponse: Decodable {
//    let message: String?
//    let contact_id: Int?
//    let saved_images: [String]?
//    let error: String?
//    let details: String?
//}
//
//// MARK: - AddContact API
//func AddContactAPI(
//    blindId: Int,
//    name: String,
//    relation: String,
//    age: Int,
//    gender: String,
//    images: [UIImage],
//    completion: @escaping (Result<AddContactResponse, Error>) -> Void
//) {
//    let url = URL(string: "\(APIManager.shared.baseURL)/contacts/create-with-pics")!
//    var request = URLRequest(url: url)
//    request.httpMethod = "POST"
//    
//    let boundary = "Boundary-\(UUID().uuidString)"
//    request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
//    
//    // Build multipart body
//    var body = Data()
//    
//    // Form fields
//    let params: [String: String] = [
//        "blind_id": "\(blindId)",
//        "name": name,
//        "relation": relation,
//        "age": "\(age)",
//        "gender": gender
//    ]
//    
//    for (key, value) in params {
//        body.append("--\(boundary)\r\n".data(using: .utf8)!)
//        body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
//        body.append("\(value)\r\n".data(using: .utf8)!)
//    }
//    
//    // Images
//    for (index, image) in images.enumerated() {
//        guard let imageData = image.jpegData(compressionQuality: 0.8) else { continue }
//        let filename = "image\(index + 1).jpg"
//        body.append("--\(boundary)\r\n".data(using: .utf8)!)
//        body.append("Content-Disposition: form-data; name=\"images\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
//        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
//        body.append(imageData)
//        body.append("\r\n".data(using: .utf8)!)
//    }
//    
//    body.append("--\(boundary)--\r\n".data(using: .utf8)!)
//    
//    request.httpBody = body
//    
//    // Perform request
//    URLSession.shared.dataTask(with: request) { data, response, error in
//        if let error = error {
//            completion(.failure(error))
//            return
//        }
//        
//        guard let data = data else {
//            completion(.failure(APIError.noData))
//            return
//        }
//        
//        // DEBUG
//        if let raw = String(data: data, encoding: .utf8) {
//            print("RAW RESPONSE:\n", raw)
//        }
//        
//        do {
//            let decoded = try JSONDecoder().decode(AddContactResponse.self, from: data)
//            completion(.success(decoded))
//        } catch {
//            completion(.failure(error))
//        }
//    }.resume()
//}
//
////class AddContactAPI {
////    
////    func createContact(
////        blindId: Int,
////        name: String,
////        relation: String,
////        age: Int,
////        gender: String,
////        images: [UIImage],
////        completion: @escaping (Result<AddContactResponse, Error>) -> Void
////    ) {
////        let path = "/contacts/create-with-pics"
////        
////        let boundary = "Boundary-\(UUID().uuidString)"
////        let body = createMultipartBody(boundary: boundary,
////                                       params: [
////                                           "blind_id": "\(blindId)",
////                                           "name": name,
////                                           "relation": relation,
////                                           "age": "\(age)",
////                                           "gender": gender
////                                       ],
////                                       images: images)
////        
////        APIManager.shared.request(path: path, method: "POST", body: body) { data, _, error in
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
////            if let raw = String(data: data, encoding: .utf8) {
////                print("RAW RESPONSE:\n", raw)
////            }
////            
////            do {
////                let decoded = try JSONDecoder().decode(AddContactResponse.self, from: data)
////                if let error = decoded.error {
////                    print("Server returned error:", error, decoded.details ?? "")
////                    completion(.failure(APIError.custom(error)))
////                } else {
////                    completion(.success(decoded))
////                }
////            } catch {
////                print("Decoding failed:", error)
////                completion(.failure(error))
////            }
////        }
////    }
////    
//    // ✅ Move this outside of createContact
//    private func createMultipartBody(boundary: String, params: [String: String], images: [UIImage]) -> Data {
//        var body = Data()
//        
//        // Add form fields
//        for (key, value) in params {
//            body.append("--\(boundary)\r\n".data(using: .utf8)!)
//            body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
//            body.append("\(value)\r\n".data(using: .utf8)!)
//        }
//        
//        // Add images
//        for (index, image) in images.enumerated() {
//            guard let imageData = image.jpegData(compressionQuality: 0.8) else { continue }
//            let filename = "image\(index + 1).jpg"
//            
//            body.append("--\(boundary)\r\n".data(using: .utf8)!)
//            body.append("Content-Disposition: form-data; name=\"images\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
//            body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
//            body.append(imageData)
//            body.append("\r\n".data(using: .utf8)!)
//        }
//        
//        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
//        return body
//    }
// version version 33
import Foundation
import UIKit

// MARK: - Response Model
struct AddContactResponse: Codable {
    let message: String
    let contact_id: Int?
    let saved_images: [String]?
    let error: String?
    let details: String?
}

// MARK: - API
class AddContactAPI {
    
    func createContact(
        blindId: Int,
        name: String,
        relation: String,
        age: Int,
        gender: String,
        images: [UIImage],
        completion: @escaping (Result<AddContactResponse, Error>) -> Void
    ) {
        // Construct URL
        guard let url = URL(string: APIManager.shared.baseURL + "contacts/create-with-pics") else {
            completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        // Boundary
        let boundary = UUID().uuidString
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        // Build body
        let body = createMultipartBody(
            boundary: boundary,
            blindId: blindId,
            name: name,
            relation: relation,
            age: age,
            gender: gender,
            images: images
        )
        request.httpBody = body
        
        // Send request
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "", code: -2, userInfo: [NSLocalizedDescriptionKey: "No data received"])))
                return
            }
            
            // Debug print raw response
            if let rawString = String(data: data, encoding: .utf8) {
                print("RAW RESPONSE:", rawString)
            }
            
            do {
                let decoded = try JSONDecoder().decode(AddContactResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    // MARK: - Multipart Body Builder
    private func createMultipartBody(
        boundary: String,
        blindId: Int,
        name: String,
        relation: String,
        age: Int,
        gender: String,
        images: [UIImage]
    ) -> Data {
        var body = Data()
        let lineBreak = "\r\n"
        
        // Helper closure to append fields
        func appendField(_ name: String, _ value: String) {
            body.append("--\(boundary)\(lineBreak)")
            body.append("Content-Disposition: form-data; name=\"\(name)\"\(lineBreak)\(lineBreak)")
            body.append("\(value)\(lineBreak)")
        }
        
        // Add text fields
        appendField("blind_id", "\(blindId)")
        appendField("name", name)
        appendField("relation", relation)
        appendField("age", "\(age)")
        appendField("gender", gender)
        
        // Add images
        for (index, image) in images.enumerated() {
            if let imageData = image.jpegData(compressionQuality: 0.8) {
                body.append("--\(boundary)\(lineBreak)")
                body.append("Content-Disposition: form-data; name=\"images\"; filename=\"image\(index).jpg\"\(lineBreak)")
                body.append("Content-Type: image/jpeg\(lineBreak)\(lineBreak)")
                body.append(imageData)
                body.append(lineBreak)
            }
        }
        
        // Closing boundary
        body.append("--\(boundary)--\(lineBreak)")
        return body
    }
}

// MARK: - Data Extension
private extension Data {
    mutating func append(_ string: String) {
        if let data = string.data(using: .utf8) {
            append(data)
        }
    }
}
