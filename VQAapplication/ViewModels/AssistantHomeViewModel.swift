//
//  AssistantHomeViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


import Foundation

class AssistantHomeViewModel: ObservableObject {
    @Published var id: Int = 0
    @Published var name: String = ""
//    @Published var id: Int = 0
    @Published var age: Int = 0
    @Published var gender: String = ""
    @Published var isLoading: Bool = true
    
    init() {
        loadUser()
    }
    
    func loadUser() {
        // Simulate loading delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let defaults = UserDefaults.standard
            self.id = defaults.integer(forKey: "user_id")
            self.name = defaults.string(forKey: "user_name") ?? "Unknown"
            self.id = defaults.integer(forKey: "user_id")
            self.age = defaults.integer(forKey: "user_age")
            self.gender = defaults.string(forKey: "user_gender") ?? "N/A"
            
            self.isLoading = false
        }
    }
}
