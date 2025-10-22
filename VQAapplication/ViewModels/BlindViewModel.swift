//
//  BlindViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


import Foundation
import Combine

class BlindViewModel: ObservableObject {
    @Published var blinds: [BlindResponse] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let api = BlindAPI()
    
    func loadBlinds() {
        let defaults = UserDefaults.standard
        let assistantId = defaults.integer(forKey: "user_id")
        
        guard assistantId != 0 else {
            self.errorMessage = "Assistant ID not found."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        api.fetchBlinds(assistantId: assistantId) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let blinds):
                    self?.blinds = blinds
                    print("Blinds from backend:")
                                        blinds.forEach { blind in
                                            print("ID: \(blind.id), Name: \(blind.name), Age: \(blind.age), Gender: \(blind.gender)")
                                        }
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
