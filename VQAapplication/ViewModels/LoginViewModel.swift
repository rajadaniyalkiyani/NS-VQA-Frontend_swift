//////
//////  LoginViewModel.swift
//////  VQAapplication
//////
//////  Created by Macbook Pro on 20/09/2025.
//////
////// MARK: verison-1
//////
//////class LoginViewModel: ObservableObject {
//////    @Published var assistant: LoginResponse?
//////    @Published var blind: Blind?
//////    @Published var contacts: [Contact] = []
//////    @Published var errorMessage: String?
//////
//////    func login(username: String, password: String) {
//////        APIManager.shared.loginAndFetchData(username: username, password: password) { result in
//////            DispatchQueue.main.async {
//////                switch result {
//////                case .failure(let error):
//////                    self.errorMessage = error.localizedDescription
//////                    print("❌ Error:", error)
//////                    
//////                case .success(let data):
//////                    self.assistant = data.assistant
//////                    self.blind = data.blind
//////                    self.contacts = data.contacts
//////                    
//////                    print("✅ Assistant:", data.assistant.name)
//////                    print("✅ Blind:", data.blind.name)
//////                    print("✅ Contacts:", data.contacts.count)
//////                }
//////            }
//////        }
//////    }
//////}
////// MARK: verison-2
////import Foundation
////
////class LoginViewModel: ObservableObject {
////    @Published var email: String = ""
////    @Published var password: String = ""
////    @Published var isChecked: Bool = false
////    @Published var isAdmin: Bool = false
////    @Published var errorMessage: String = ""
////    
////    // Navigation + data
////    @Published var loginResponse: LoginResponse? = nil
////    
////    func handleLogin() {
////        // Local admin check
////        if email.lowercased() == "admin" && password == "admin123" {
////            self.isAdmin = true
////            return
////        }
////        
////        // API login with merged call
////        APIManager.shared.loginAndFetchData(username: email, password: password) { result in
////            DispatchQueue.main.async {
////                switch result {
////                case .failure(let error):
////                    self.errorMessage = "Login failed: \(error.localizedDescription)"
////                    
////                case .success(let data):
////                    self.loginResponse = data.assistant
////                    // attach blind + contacts to response if you want
////                    self.loginResponse?.blind = data.blind
////                    self.loginResponse?.blind?.contacts = data.contacts
////                }
////            }
////        }
////    }
////}
//// MARK: this is the saperate file just for login version 3
////import Foundation
////
////class LoginViewModel: ObservableObject {
////    @Published var username: String = ""
////    @Published var password: String = ""
////    @Published var isLoading: Bool = false
////    @Published var errorMessage: String?
////    @Published var loginResponse: LoginResponse?
////    @Published var isAdmin: Bool = false   // ✅ add this
////
////    private let api = LoginAPI()
////
////    func login() {
////        guard !username.isEmpty, !password.isEmpty else {
////            self.errorMessage = "Please enter username and password"
////            return
////        }
////
////        isLoading = true
////        errorMessage = nil
////
////        api.login(username: username, password: password) { [weak self] result in
////            DispatchQueue.main.async {
////                self?.isLoading = false
////                switch result {
////                case .success(let response):
////                    self?.loginResponse = response
////                case .failure(let error):
////                    self?.errorMessage = error.localizedDescription
////                }
////            }
////        }
////    }
////}
//// MARK: version 2
//import Foundation
//import SwiftUI
//
//class LoginViewModel: ObservableObject {
//    @Published var email: String = ""
//    @Published var password: String = ""
//    @Published var isChecked: Bool = false
//    @Published var isAdmin: Bool = false
//    @Published var loginResponse: LoginResponse? = nil
//    @Published var errorMessage: String = ""
//    @Published var isLoading: Bool = false
//    var loginResponse2: UserResponse?
//    
//    // MARK: - Handle login
//    //    func handleLogin() {
//    //        let username = email.trimmingCharacters(in: .whitespacesAndNewlines)
//    //        let pwd = password.trimmingCharacters(in: .whitespacesAndNewlines)
//    //
//    //        // ✅ Validation check for empty fields
//    //        if username.isEmpty || pwd.isEmpty {
//    //            errorMessage = "Please enter both email and password."
//    //            return
//    //        }
//    //
//    //        guard !username.isEmpty, !pwd.isEmpty else {
//    //            errorMessage = "Please enter both email and password."
//    //            return
//    //        }
//    //
//    //        // 1️⃣ Admin login check
//    //        if username.lowercased() == "admin" && pwd == "admin123" {
//    //            DispatchQueue.main.async {
//    //                self.isAdmin = true
//    //                self.errorMessage = ""
//    //            }
//    //            return
//    //        }
//    //
//    //        // 2️⃣ Normal user login via API
//    //        isLoading = true
//    //        errorMessage = ""
//    //
//    //        //        LoginAPI().login(username: username, password: pwd) { [weak self] result in
//    //        //            DispatchQueue.main.async {
//    //        //                self?.isLoading = false
//    //        //                switch result {
//    //        //                case .success(let response):
//    //        //                    self?.loginResponse = response
//    //        //                    self?.errorMessage = ""
//    //        //                case .failure(let error):
//    //        //                    self?.loginResponse = nil
//    //        //                    self?.errorMessage = error.localizedDescription
//    //        //                }
//    //        //            }
//    ////        LoginAPI().login(username: username, password: pwd) { [weak self] result in
//    ////            DispatchQueue.main.async {
//    ////                switch result {
//    ////                case .success(let response):
//    ////                    self?.loginResponse = response   // ✅ must be assigned here
//    ////                    print("DEBUG: loginResponse set -> \(response)")
//    ////                    self?.errorMessage = ""
//    ////                case .failure(let error):
//    ////                    self?.loginResponse = nil
//    ////                    self?.errorMessage = error.localizedDescription
//    ////                }
//    ////            }
//    ////        }
//    //        LoginAPI().login(username: username, password: pwd) { [weak self] result in
//    //            DispatchQueue.main.async {
//    //                switch result {
//    //                case .success(let response):
//    //                    self?.loginResponse = response   // ✅ must be assigned here
//    //                    print("DEBUG: loginResponse set -> \(response)")
//    //                    self?.errorMessage = ""
//    //                case .failure(let error):
//    //                    self?.loginResponse = nil
//    //                    self?.errorMessage = error.localizedDescription
//    //                }
//    //
//    //            }
//    //        }
//    //    }
//    func handleLogin() {
//        let username = email.trimmingCharacters(in: .whitespacesAndNewlines)
//        let pwd = password.trimmingCharacters(in: .whitespacesAndNewlines)
//        
//        // Validation for empty fields
//        if username.isEmpty || pwd.isEmpty {
//            errorMessage = "Please enter both email and password."
//            return
//        }
//        
//        // Admin login check
//        if username.lowercased() == "admin" && pwd == "admin123" {
//            DispatchQueue.main.async {
//                self.isAdmin = true
//                self.errorMessage = ""
//            }
//            return
//        }
//        
//        // Simulate success for all other cases
//        DispatchQueue.main.async {
//            // Dummy response data
//            let dummyResponse = UserResponse(id: 1, name: "Dummy User", age: 25, gender: "Other", message: "Login successful")
//            self.loginResponse2 = dummyResponse
//            self.errorMessage = ""
//            // Set any other flags if needed
//            print("Simulated login success with dummy data.")
//        }
//    }
//}
////}
//
//struct UserResponse {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//    let message: String
//}
//
// MARK: this is again doing version 3.3
//
//import SwiftUI
//import Foundation
//
//class LoginViewModel: ObservableObject {
//    @Published var username: String = ""
//    @Published var password: String = ""
//    @Published var user: LoginResponse? = nil
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    @Published var isAdmin: Bool = false   // ✅ NEW
//    
//    private let api = LoginAPI()
//    
//    func login() {
//        // ✅ Hardcoded admin login check
//        if username == "admin" && password == "admin123" {
//            self.isAdmin = true
//            return
//        }
//        
//        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
//              !password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
//            self.errorMessage = "Please enter both username and password."
//            return
//        }
//        
//        isLoading = true
//        errorMessage = nil
//        user = nil
//        
//        api.login(username: username, password: password) { [weak self] result in
//            DispatchQueue.main.async {
//                self?.isLoading = false
//                switch result {
//                case .success(let response):
//                    self?.user = response
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//}

// MARK: version 3.3.1
import Foundation
import Combine

class LoginViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var isLoggedIn: Bool = false   // ✅ NEW
    @Published var isAdmin: Bool = false      // ✅ keep admin option
    
    private let api = LoginAPI()
    
    func login() {
        // ✅ Hardcoded admin login
        if username == "admin" && password == "admin123" {
            self.isAdmin = true
            return
        }
        
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            self.errorMessage = "Please enter both username and password."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        api.login(username: username, password: password) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let response):
                                    // ✅ Save user details for AssistantHomeViewModel
                                    let defaults = UserDefaults.standard
                                    defaults.set(response.name, forKey: "user_name")
                                    defaults.set(response.id, forKey: "user_id")
                                    defaults.set(response.age, forKey: "user_age")
                                    defaults.set(response.gender, forKey: "user_gender")
//                case .success(_):
                    // ✅ Don’t store user, just mark logged in
                    self?.isLoggedIn = true
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}


