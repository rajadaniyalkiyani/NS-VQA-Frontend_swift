//
//  AddRuleViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 20/09/2025.
//
//version-1
//class AddRuleViewModel: ObservableObject {
//
//    @Published var question: String = ""          // User input
//    @Published var isLoading: Bool = false        // For showing a spinner
//    @Published var successMessage: String? = nil  // Success feedback
//    @Published var errorMessage: String? = nil    // Error feedback
//
//    // MARK: - Add Rule Function
//    func addRule() {
//        guard !question.isEmpty else {
//            self.errorMessage = "Please enter a question."
//            return
//        }
//
//        isLoading = true
//        errorMessage = nil
//        successMessage = nil
//
//        APIManager.shared.addRule(question: question) { [weak self] result in
//            guard let self = self else { return }
//            self.isLoading = false
//
//            switch result {
//            case .success(let message):
//                self.successMessage = message
//                self.question = "" // Clear input after success
//            case .failure(let error):
//                self.errorMessage = error.localizedDescription
//            }
//        }
//    }
//}
//version-2

//import Foundation
//import SwiftUI
//
//// MARK: - AddRuleViewModel
//
//import Foundation
//import Combine
//
//class AddRuleViewModel: ObservableObject {
//    @Published var question: String = ""
//    @Published var successMessage: String?
//    @Published var errorMessage: String?
//    init(){}
//
//    func addRule(question: String) {
//        APIManager.shared.addRule(question: question) { [weak self] result in
//            DispatchQueue.main.async { // <-- Make sure updates happen on main thread
//                switch result {
//                case .success(let message):
//                    self?.successMessage = message
//                    self?.errorMessage = nil
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                    self?.successMessage = nil
//                }
//            }
//        }
//    }
//}
//version-3
//import Foundation
//
//class AddRuleViewModel: ObservableObject {
//    @Published var question: String = ""
//    @Published var successMessage: String?
//    @Published var errorMessage: String?
//    @Published var isLoading: Bool = false
//
//    func addRule() {
//        guard !question.isEmpty else {
//            self.errorMessage = "Question cannot be empty"
//            return
//        }
//
//        isLoading = true
//        APIManager.shared.addRule(question: question) { [weak self] result in
//            DispatchQueue.main.async {
//                self?.isLoading = false
//                switch result {
//                case .success(let message):
//                    self?.successMessage = message
//                    self?.errorMessage = nil
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                    self?.successMessage = nil
//                }
//            }
//        }
//    }
//}
// MARK: varsion 4
import Foundation

class AddRuleViewModel: ObservableObject {
    @Published var question: String = ""
    @Published var successMessage: String?
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    private let rulesAPI = RulesAPI()   // ✅ use RulesAPI
    
    func addRule() {
        guard !question.isEmpty else {
            self.errorMessage = "Question cannot be empty"
            return
        }

        isLoading = true
        rulesAPI.addRule(question: question) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let message):
                    self?.successMessage = message
                    self?.errorMessage = nil
                    self?.question = "" // clear input after success
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    self?.successMessage = nil
                }
            }
        }
    }
}
