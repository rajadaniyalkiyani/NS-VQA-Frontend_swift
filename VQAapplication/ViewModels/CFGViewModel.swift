////
////  CFGViewModel.swift
////  VQAapplication
////
////  Created by Macbook Pro on 20/09/2025.
////
//
//
//import Foundation
//import Combine
//
////class CFGViewModel: ObservableObject {
////    @Published var rules: [CFGRule] = []
////    @Published var errorMessage: String?
////
////    private let apiManager = APIManager.shared
////
////    // Fetch all rules from API
////    func fetchCFGRules() {
////        apiManager.fetchCFGRules { [weak self] fetchedRules in
////            if let fetchedRules = fetchedRules {
////                self?.rules = fetchedRules
////            } else {
////                self?.errorMessage = "Failed to fetch rules."
////            }
////        }
////    }
//class CFGViewModel: ObservableObject {
//    @Published var rules: [CFGRule] = []
//
//    func fetchCFGRules() {
//        APIManager.shared.fetchCFGRules { result in
//            DispatchQueue.main.async {
//                switch result {
//                case .success(let rules):
//                    self.rules = rules
//                case .failure(let error):
//                    print("Failed to fetch CFG rules:", error)
//                }
//            }
//        }
//    }
//
//
//    // Add a new rule based on a question
////    func addRule(from question: String) {
////        // Call your API to add rule, assuming you have an `addRule` method in APIManager
////        apiManager.addRule(question: question) { [weak self] success in
////            if success {
////                self?.fetchRules() // Refresh list after adding
////            } else {
////                self?.errorMessage = "Failed to add rule."
////            }
////        }
////    }
//}
//MARK: version 2
import Foundation

class CFGViewModel: ObservableObject {
    @Published var rules: [CFGRule] = []
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    private let cfgAPI = CFGRulesAPI()   // ✅ use CFGRulesAPI
    
    func fetchCFGRules() {
        isLoading = true
        cfgAPI.fetchCFGRules { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let rules):
                    self?.rules = rules
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

