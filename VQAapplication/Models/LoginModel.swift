//import Foundation
//struct LoginResponse: Codable, Identifiable {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    let message: String
//    
//    // Add blind info and contacts if API provides
//    var blind: Blind?
//}
//
//// Blind model
//struct Blind: Codable, Identifiable {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    var contacts: [Contact]?
//}
//
//// Contact model
//struct Contact: Codable, Identifiable {
//    let id: UUID = UUID()        // automatically generated, not in JSON
//    let name: String
//    let relation: String
//    let age: Int
//    let gender: String
//    
//    // tell Codable to ignore id
//    enum CodingKeys: String, CodingKey {
//        case name, relation, age, gender
//    }
////}
////
//import Foundation
//
////// MARK: - Login Response
//struct LoginResponse: Codable,Hashable , Identifiable {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    let message: String
////    var blind: Blind?   // optional
//}
//
//struct LoginResponse1: Codable,Hashable , Identifiable {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    let message: String
//    var blind: Blind?   // optional
//}
// MARK: - Blind
//struct Blind: Codable, Identifiable ,Hashable{
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    var contacts: [Contact]?   // optional
////}
//
//// MARK: - Contact
//struct Contact: Codable, Identifiable ,Hashable{
//    let id: Int
//    let name: String
//    let relation: String
//    let age: Int
//    let gender: String
//}
// MARK: combine login , assitant, blind , and its contact
//struct AssistantHomeData {
//    let assistant: LoginResponse
//    let blind: Blind
//    let contacts: [Contact]
//}

//RAW RESPONSE:
// {
//  "age": 28,
//  "gender": "Male",
//  "id": 1,
//  "message": "Login successful",
//  "name": "Ali Khan"
//}
