////
////  ContactViewModel.swift
////  VQAapplication
////
////  Created by Macbook Pro on 22/09/2025.
////
//
//import Foundation
//import Combine
//
//class ContactViewModel: ObservableObject {
//    @Published var contacts: [ContactResponse] = []
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    
//    private let api = ContactAPI()
//    
//    func loadContacts() {
//        isLoading = true
//        errorMessage = nil
//        
//        api.fetchContacts { [weak self] result in
//            DispatchQueue.main.async {
//                guard let self = self else { return }
//                self.isLoading = false
//                
//                switch result {
//                case .success(let contacts):
//                    // ✅ store contacts
//                    self.contacts = contacts
//                    if contacts.isEmpty {
//                        self.errorMessage = "No contacts found for this assistant."
//                    }
//                case .failure(let error):
//                    // ✅ improved error handling
//                    if let apiError = error as? APIError {
//                        switch apiError {
//                        case .noData:
//                            self.errorMessage = "No data received from server."
//                        case .invalidURL:
//                            self.errorMessage = "Invalid API URL."
//                        case .invalidResponse:
//                            self.errorMessage = "Server returned an invalid response."
//                        case .custom(let msg):
//                            self.errorMessage = msg
//                        }
//                    } else {
//                        self.errorMessage = error.localizedDescription
//                    }
//                }
//            }
//        }
//    }
//}
// MARK: updated
//import Foundation
//import Combine
//
//class ContactViewModel: ObservableObject {
//    @Published var contacts: [ContactResponse] = []
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    @Published var successMessage: String? = nil   // 👈 for popup alerts
//    
//    private let api = ContactAPI()
//    private var cancellables = Set<AnyCancellable>()
//    
//    // Load contacts
//    func loadContacts() {
//        isLoading = true
//        errorMessage = nil
//        
//        api.fetchContacts { [weak self] result in
//            DispatchQueue.main.async {
//                self?.isLoading = false
//                switch result {
//                case .success(let contacts):
//                    self?.contacts = contacts
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//
//    
//    // Add new contact
//    func addContact(_ request: ContactRequest) {
//        isLoading = true
//        errorMessage = nil
//        successMessage = nil
//        
//        api.addContact(request) { [weak self] result in
//            DispatchQueue.main.async {
//                self?.isLoading = false
//                switch result {
//                case .success(let newContact):
//                    self?.contacts.append(newContact)
//                    self?.successMessage = "Contact saved successfully!"
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//
//    
//    // Call this after dismissing alert
//    func clearMessages() {
//        errorMessage = nil
//        successMessage = nil
//    }
//}
//
//import Foundation
//import Combine
//
//class ContactViewModel: ObservableObject {
//    @Published var contacts: [ContactResponse] = []
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    
//    private let api = ContactAPI()
//    
//    // Fetch contacts for a blind user
//    func fetchContacts() {
//        isLoading = true
//        errorMessage = nil
//        
//        api.fetchContacts { [weak self] result in
//            DispatchQueue.main.async {
//                self?.isLoading = false
//                switch result {
//                case .success(let contacts):
//                    self?.contacts = contacts
//                case .failure(let error):
//                    self?.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//    
//    // Clear messages (in case you still want alerts here later)
//    func clearMessages() {
//        errorMessage = nil
//    }
//}
// too updated again
//import Foundation
//import Combine
//
//class ContactViewModel: ObservableObject {
//    @Published var contacts: [ContactResponse] = []
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    @Published var successMessage: String? = nil   // kept for compatibility if needed
//
//    private let api = ContactAPI()
//
//    // MARK: - Legacy-friendly: load contacts for the logged-in assistant
//    // Use this from AssistantHomeView.onAppear { contactViewModel.loadContacts() }
//    func loadContacts() {
//        isLoading = true
//        errorMessage = nil
//
//        api.fetchContactsByAssistant { [weak self] result in
//            DispatchQueue.main.async {
//                guard let self = self else { return }
//                self.isLoading = false
//                switch result {
//                case .success(let contacts):
//                    self.contacts = contacts
//                case .failure(let error):
//                    self.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//
//    // MARK: - Fetch contacts for a specific blind (useful after create)
//    // Call contactViewModel.fetchContacts(blindId: someId)
//    func fetchContacts(blindId: Int) {
//        isLoading = true
//        errorMessage = nil
//
//        api.fetchContactsByBlind(blindId: blindId) { [weak self] result in
//            DispatchQueue.main.async {
//                guard let self = self else { return }
//                self.isLoading = false
//                switch result {
//                case .success(let contacts):
//                    self.contacts = contacts
//                case .failure(let error):
//                    self.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//   
//
//    // MARK: - Convenience reload (if you sometimes want to pass blindId)
//    func reload(blindId: Int? = nil) {
//        if let id = blindId {
//            fetchContacts(blindId: id)
//        } else {
//            loadContacts()
//        }
//    }
//
//    // MARK: - Clear messages
//    func clearMessages() {
//        errorMessage = nil
//        successMessage = nil
//    }
//}

//update too again with assistantid
//import Foundation
//import Combine
//
//class ContactViewModel: ObservableObject {
//    @Published var contacts: [ContactResponse] = []
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String? = nil
//    @Published var successMessage: String? = nil   // for alerts
//
//    private let api = ContactAPI()
//
//    // MARK: - Fetch contacts for an assistant
//    func fetchContactsByAssistant(assistantId: Int) {
//        isLoading = true
//        errorMessage = nil
//
//        api.fetchContactsByAssistant(assistantId: assistantId) { [weak self] result in
//            DispatchQueue.main.async {
//                guard let self = self else { return }
//                self.isLoading = false
//                switch result {
//                case .success(let contacts):
//                    self.contacts = contacts
//                    if contacts.isEmpty {
//                        self.errorMessage = "No contacts found for this assistant."
//                    }
//                case .failure(let error):
//                    self.errorMessage = error.localizedDescription
//                }
//            }
//        }
//    }
//
//    // MARK: - Clear messages
//    func clearMessages() {
//        errorMessage = nil
//        successMessage = nil
//    }
//}
//
import Foundation
import Combine

class ContactViewModel: ObservableObject {
    @Published var contacts: [ContactResponse] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var successMessage: String? = nil   // optional, can be used for UI messages

    private let api = ContactAPI()

    // MARK: - Fetch contacts for a specific blind
    func fetchContacts(blindId: Int) {
        isLoading = true
        errorMessage = nil

        api.fetchContacts(blindId: blindId) { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false
                switch result {
                case .success(let contacts):
                    self.contacts = contacts
                    print("Blinds from backend:")
                                        contacts.forEach { contact in
                                            print("ID: \(contact.contact_id), \(contact.contact_name)")
                                        }
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    // MARK: - Clear UI messages
    func clearMessages() {
        errorMessage = nil
        successMessage = nil
    }
}

