//
//  CFGValidateViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


//
//  CFGValidateViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//

import Foundation
import Combine

class CFGValidateViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var question: String = ""
    @Published var validationMessage: String? = nil
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    // MARK: - API
    private let api = CFGValidateAPI()
    
    // MARK: - Validate Function
    func validateQuestion() {
        guard !question.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            self.errorMessage = "Please enter a question."
            return
        }
        
        isLoading = true
        errorMessage = nil
        validationMessage = nil
        
        api.validate(question: question) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let response):
                    self?.validationMessage = response.message
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
