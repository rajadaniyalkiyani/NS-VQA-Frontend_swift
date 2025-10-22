//
//  AddContactViewModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//


import SwiftUI

class AddContactViewModel: ObservableObject {
    // Input fields
    @Published var name: String = ""
    @Published var relation: String = ""
    @Published var age: String = ""
    @Published var gender: String = ""
    @Published var images: [UIImage] = []
    
    // State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var successMessage: String?
    @Published var createdContactId: Int?
    
    private let api = AddContactAPI()
    
    // MARK: - Validate Inputs
    func validateInputs() -> Bool {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty,
              !relation.trimmingCharacters(in: .whitespaces).isEmpty,
              !age.trimmingCharacters(in: .whitespaces).isEmpty,
              !gender.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "All fields are required"
            return false
        }
        return true
    }
    
    // MARK: - Create Contact
    func createContact(blindId: Int) {
        guard validateInputs() else { return }
        guard let ageInt = Int(age) else {
            errorMessage = "Age must be a number"
            return
        }
        
        isLoading = true
        errorMessage = nil
        successMessage = nil
        
        api.createContact(
            blindId: blindId,
            name: name,
            relation: relation,
            age: ageInt,
            gender: gender,
            images: images
        ) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let response):
                    self?.createdContactId = response.contact_id
                    self?.successMessage = response.message
                    print("Saved images: \(String(describing: response.saved_images))")
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    print("Error creating contact:", error)
                }
            }
        }
    }
    
    // MARK: - Add Image
    func addImage(_ image: UIImage) {
        images.append(image)
    }
    
    // MARK: - Remove Image
    func removeImage(at index: Int) {
        guard images.indices.contains(index) else { return }
        images.remove(at: index)
    }
}
