//
//  AddVocabularyViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 20/09/2025.
//


//import Foundation
//
//class AddVocabularyViewModel: ObservableObject {
//    @Published var postag: String = ""
//    @Published var word: String = ""
//    @Published var successMessage: String?
//    @Published var errorMessage: String?
//    @Published var isLoading: Bool = false
//
//    func addVocabulary() {
//        guard !postag.isEmpty, !word.isEmpty else {
//            self.errorMessage = "Both POS tag and word are required"
//            return
//        }
//
//        isLoading = true
//        APIManager.shared.addVocabulary(postag: postag, word: word) { [weak self] result in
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

import Foundation

class AddVocabularyViewModel: ObservableObject {
    @Published var postag: String = ""
    @Published var word: String = ""
    @Published var successMessage: String?
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    private let vocabAPI = VocabularyAPI()   // ✅ use VocabularyAPI
    
    func addVocabulary() {
        guard !postag.isEmpty, !word.isEmpty else {
            self.errorMessage = "Both POS tag and word are required"
            return
        }

        isLoading = true
        vocabAPI.addVocabulary(postag: postag, word: word) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let message):
                    self?.successMessage = message
                    self?.errorMessage = nil
                    self?.postag = ""
                    self?.word = ""
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    self?.successMessage = nil
                }
            }
        }
    }
}
