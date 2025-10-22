//
//  SEEALLBlindViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


//
//  SEEALLBlindViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//
//
//import Foundation
//import Combine
//
//class SEEALLBlindViewModel: ObservableObject {
//    
//    // MARK: - Published Properties
//    @Published var blinds: [BlindWithAssistantResponse] = []
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    
//    // MARK: - API
//    private let api = SEEALLBlindAPI()
//    
//    // MARK: - Fetch All
//    func fetchAllBlinds() {
//        isLoading = true
//        errorMessage = nil
//        blinds = []
//        
//        api.fetchAll { [weak self] result in
//            DispatchQueue.main.async {
//                self?.isLoading = false
//                switch result {
//                case .success(let response):
//                    self?.blinds = response
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//}
import Foundation
import Combine

class SEEALLBlindViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var blinds: [BlindWithAssistantResponse] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    // MARK: - API
    private let api = SEEALLBlindAPI()
    
    // MARK: - Fetch All Blinds
    func fetchAllBlinds() {
        isLoading = true
        errorMessage = nil
        blinds = []
        
        api.fetchAll { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false
                
                switch result {
                case .success(let response):
                    print("✅ Blinds Fetched: \(response.count)")
                    self.blinds = response
                case .failure(let error):
                    print("❌ Error fetching blinds:", error)
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
