//////
//////  AllAssistantView.swift
//////  VQAapplication
//////
//////  Created by Macbook Pro on 21/09/2025.
//////
////
////import SwiftUI
////
////// MARK: - Data Model
////// A simple struct to represent an assistant with Identifiable conformance
////// so it can be used within a ForEach loop.
//////struct Assistant: Identifiable {
//////    let id = UUID()
//////    let name: String
//////    let age: Int
//////    let gender: String
//////    let username: String
//////}
////
////// MARK: - View
////struct AllAssistantView: View {
////    // Sample data to populate the list. Added more items to make it scrollable.
////    let assistants = [
////        Assistant(name: "Ali Khan", age: 30, gender: "Male", username: "ali_k@gmail.com"),
////        Assistant(name: "Sara Ahmed", age: 28, gender: "Female", username: "sara_a@gmail.com"),
////        Assistant(name: "Bilal Imran", age: 35, gender: "Male", username: "bilal_i@gmail.com"),
////        Assistant(name: "Fatima Noor", age: 26, gender: "Female", username: "fatima_n@gmail.com"),
////        Assistant(name: "Hassan Raza", age: 32, gender: "Male", username: "hassan_r@gmail.com"),
////        Assistant(name: "Ayesha Malik", age: 29, gender: "Female", username: "ayesha_m@gmail.com"),
////        Assistant(name: "Usman Ali", age: 24, gender: "Male", username: "usman_a@gmail.com"),
////        Assistant(name: "Sana Latif", age: 31, gender: "Female", username: "sana_l@gmail.com"),
////        Assistant(name: "Zain Khan", age: 27, gender: "Male", username: "zain_k@gmail.com"),
////        Assistant(name: "Hina Tariq", age: 33, gender: "Female", username: "hina_t@gmail.com"),
////        Assistant(name: "Farhan Jafri", age: 25, gender: "Male", username: "farhan_j@gmail.com")
////    ]
////    
////    var body: some View {
////        NavigationView {
////            List {
////                ForEach(assistants) { assistant in
////                    AssistantRow(assistant: assistant)
////                        .listRowBackground(Color.clear)
////                }
////                .listRowSeparator(.hidden)
////            }
////            .listStyle(.plain)
////            .navigationTitle("👫 All Assistants")
////            .navigationBarTitleDisplayMode(.inline)
////            .background(Color(.systemGray6))
////        }
////    }
////}
////
////// MARK: - Subview for each list item
////// This view represents a single assistant's card
////struct AssistantRow: View {
////    let assistant: Assistant
////    
////    var body: some View {
////        VStack(alignment: .leading, spacing: 5) {
////            Text(assistant.name)
////                .font(.title2)
////                .fontWeight(.bold)
////            
////            Group {
////                Text("Age: \(assistant.age)")
////                Text("Gender: \(assistant.gender)")
////                Text("Username: \(assistant.username)")
////            }
////            .font(.subheadline)
////            .foregroundColor(.secondary)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(10)
////        .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 2)
////        .padding(.horizontal)
////        .padding(.vertical, 5)
////    }
////}
////
////// MARK: - Preview
////struct AssistantsView_Previews: PreviewProvider {
////    static var previews: some View {
////        AllAssistantView()
////    }
////}
//
//// MARK: dummy version 1
////import SwiftUI
////
////struct Assistant: Identifiable {
////    let id = UUID()
////    let name: String
////    let age: Int
////    let gender: String
////    let username: String
////}
////
////struct AllAssistantView: View {
////    // Sample data
////    let assistants = [
////        Assistant(name: "Ali Khan", age: 30, gender: "Male", username: "ali_k@gmail.com"),
////        Assistant(name: "Sara Ahmed", age: 28, gender: "Female", username: "sara_a@gmail.com"),
////        Assistant(name: "Bilal Imran", age: 35, gender: "Male", username: "bilal_i@gmail.com"),
////        Assistant(name: "Fatima Noor", age: 26, gender: "Female", username: "fatima_n@gmail.com")
////    ]
////    
////    var body: some View {
////        NavigationView {
////            VStack(alignment: .leading) {
////                // Header with back button and title
////                // List of assistants
////                VStack{
////                    ScrollView {
////                        
////                            ForEach(assistants) { assistant in
////                                AssistantCard(assistant: assistant)
////                                    .padding(.horizontal)
////                            }
////                        }
////                    
////                }
////                .frame(maxWidth: .infinity , maxHeight: 800)
////            }
////            .navigationTitle("👫 All Assistants")
////            .background(Color(.systemGroupedBackground))
////            .edgesIgnoringSafeArea(.top)
//////            .navigationBarHidden(true)
////        }
////    }
////}
////
////struct AssistantCard: View {
////    let assistant: Assistant
////    
////    var body: some View {
////        VStack(alignment: .leading, spacing: 8) {
////            Text(assistant.name)
////                .font(.system(size: 16))
////                .fontWeight(.bold)
////                .foregroundColor(.black)
////            
////            Text("Age: \(assistant.age)")
////                .font(.system(size: 14))
////                .foregroundColor(.black)
////            
////            Text("Gender: \(assistant.gender)")
////                .font(.system(size: 14))
////                .foregroundColor(.black)
////            
////            Text("Username: \(assistant.username)")
////                .font(.system(size: 14))
////                .foregroundColor(.black)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(10)
////        .shadow(radius: 3)
////        .padding(.horizontal, 5)
////    }
////}
////
////struct AllAssistantView_Previews: PreviewProvider {
////    static var previews: some View {
////        AllAssistantView()
////    }
////}
//// MARK: dummy version 2
//
import SwiftUI

// A simple data model for an assistant
struct Assistant: Identifiable {
    let id = UUID()
    let name: String
    let age: Int
    let gender: String
    let username: String
}

// Dummy data for the list
let dummyAssistants = [
    Assistant(name: "Ali Khan", age: 30, gender: "Male", username: "ali_k@gmail.com"),
    Assistant(name: "Sara Ahmed", age: 28, gender: "Female", username: "sara_a@gmail.com"),
    Assistant(name: "Bilal Imran", age: 35, gender: "Male", username: "bilal_i@gmail.com"),
    Assistant(name: "Fatima Noor", age: 26, gender: "Female", username: "fatima_n@gmail.com"),
    Assistant(name: "Kamal Hassan", age: 42, gender: "Male", username: "kamal_h@gmail.com"),
    Assistant(name: "Aisha Khan", age: 29, gender: "Female", username: "aisha_k@gmail.com"),
    Assistant(name: "Usman Tariq", age: 33, gender: "Male", username: "usman_t@gmail.com")
]

// The main view that displays the UI
struct AllAssistantView: View {
    var body: some View {
        NavigationView {
            VStack {
                // Main content header
                HStack(alignment: .center, spacing: 8) {
                    Text("👨‍👩‍👧‍👦")
                        .font(.largeTitle)
                    Text("All Assistants")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                .padding(.top)
                
                // The scrollable list of assistants
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(dummyAssistants) { assistant in
                            AssistantCardView(assistant: assistant)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("👨‍👩‍👧‍👦SeeAllAssistants")
            .navigationBarTitleDisplayMode(.inline)
            .background(AppColors.customBackground)
        }
    }
}

// A reusable view for each assistant's card
struct AssistantCardView: View {
    let assistant: Assistant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(assistant.name)
                .font(.headline)
                .fontWeight(.bold)
            
            Text("Age: \(assistant.age)")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            Text("Gender: \(assistant.gender)")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            Text("Username: \(assistant.username)")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
    }
}

// Preview provider for Xcode Canvas
struct AllAssistantView_Previews: PreviewProvider {
    static var previews: some View {
        AllAssistantView()
    }
}

