//
//  BlindHistoryViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 25/09/2025.
//


//
//  BlindHistoryViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 24/09/2025.
//

import Foundation
import Combine

class BlindHistoryViewModel: ObservableObject {
    @Published var history: [BlindHistoryResponse] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let api = BlindHistoryAPI()
    
    // MARK: - Fetch history from API
    func fetchHistory() {
        self.isLoading = true
        self.errorMessage = nil
        
        api.fetchHistory { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let histories):
                    self?.history = histories
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
