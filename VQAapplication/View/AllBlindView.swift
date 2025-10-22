//import SwiftUI
//
//// MARK: - Data Models
//// Struct for the blind person.
//struct Blind: Identifiable {
//    let id = UUID()
//    let name: String
//    let age: Int
//    let gender: String
//}
//
//// Struct for the assigned assistant.
//struct Assistant: Identifiable {
//    let id: Int
//    let name: String
//}
//
//// Struct to combine a blind person with their assigned assistant.
//struct BlindAssignment: Identifiable {
//    let id = UUID()
//    let blind: Blind
//    let assistant: Assistant
//}
//
//// MARK: - View
//struct AssignedBlindsView: View {
//    // Sample data to populate the scrollable list.
//    let assignments: [BlindAssignment] = [
//        BlindAssignment(
//            blind: Blind(name: "Ahmed Raza", age: 22, gender: "Male"),
//            assistant: Assistant(id: 1, name: "Ali Khan")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Hina Fatima", age: 21, gender: "Female"),
//            assistant: Assistant(id: 2, name: "Sara Ahmed")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Usman Ali", age: 25, gender: "Male"),
//            assistant: Assistant(id: 3, name: "Bilal Imran")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Ayesha Khan", age: 23, gender: "Female"),
//            assistant: Assistant(id: 4, name: "Fatima Noor")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Omar Siddiqui", age: 27, gender: "Male"),
//            assistant: Assistant(id: 5, name: "Zain Malik")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Daniyal", age: 23, gender: "Male"),
//            assistant: Assistant(id: 6, name: "Shazia Khan")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Huma Shah", age: 24, gender: "Female"),
//            assistant: Assistant(id: 7, name: "Rehan Baig")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Kamran Siddiqui", age: 28, gender: "Male"),
//            assistant: Assistant(id: 8, name: "Zoya Butt")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Rabia Hassan", age: 26, gender: "Female"),
//            assistant: Assistant(id: 9, name: "Adil Rehman")
//        ),
//        BlindAssignment(
//            blind: Blind(name: "Irfan Zaidi", age: 29, gender: "Male"),
//            assistant: Assistant(id: 10, name: "Sana Aslam")
//        )
//    ]
//    
//    var body: some View {
//        NavigationView {
//            List {
//                ForEach(assignments) { assignment in
//                    AssignmentRow(assignment: assignment)
//                        .listRowBackground(Color.clear)
//                }
//                .listRowSeparator(.hidden)
//            }
//            .listStyle(.plain)
//            .navigationTitle("All Blinds & Assigned Assistants")
//            .navigationBarTitleDisplayMode(.inline)
//            .background(Color(.systemGray6))
//        }
//    }
//}
//
//// MARK: - Subview for each list item
//struct AssignmentRow: View {
//    let assignment: BlindAssignment
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 10) {
//            HStack(spacing: 5) {
//                Image(systemName: "person.fill.questionmark")
//                    .foregroundColor(Color(red: 25/255, green: 75/255, blue: 130/255))
//                Text("Blind:")
//                    .fontWeight(.bold)
//                Text("\(assignment.blind.name) (\(assignment.blind.age), \(assignment.blind.gender))")
//            }
//            .font(.subheadline)
//            
//            HStack(spacing: 5) {
//                Image(systemName: "hand.raised.fill")
//                    .foregroundColor(Color(red: 204/255, green: 135/255, blue: 30/255))
//                Text("Assistant:")
//                    .fontWeight(.bold)
//                Text("\(assignment.assistant.name) (ID: \(assignment.assistant.id))")
//            }
//            .font(.subheadline)
//        }
//        .padding()
//        .frame(maxWidth: .infinity, alignment: .leading)
//        .background(Color.white)
//        .cornerRadius(10)
//        .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 2)
//        .padding(.horizontal)
//        .padding(.vertical, 5)
//    }
//}
//
//// MARK: - Preview
//struct AssignedBlindsView_Previews: PreviewProvider {
//    static var previews: some View {
//        AssignedBlindsView()
//    }
//}

// MARK: dummy version 2
//import SwiftUI
//
//import SwiftUI
//
//// Data model for a Blind user
//struct Blind: Identifiable {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//}
//
//// Data model for an Assistant
//struct Assistant1: Identifiable {
//    let id: Int
//    let name: String
//}
//
//// Data model to represent the assignment
//struct BlindAssignment: Identifiable {
//    let id = UUID()
//    let blind: Blind
//    let assistant: Assistant1
//}
//
//// Dummy data for the list
//let dummyAssignments = [
//    BlindAssignment(blind: Blind(id: 1, name: "Ahmed Raza", age: 22, gender: "Male"), assistant: Assistant1(id: 1, name: "Ali Khan")),
//    BlindAssignment(blind: Blind(id: 2, name: "Hina Fatima", age: 21, gender: "Female"), assistant: Assistant1(id: 2, name: "Sara Ahmed")),
//    BlindAssignment(blind: Blind(id: 3, name: "Usman Ali", age: 25, gender: "Male"), assistant: Assistant1(id: 3, name: "Bilal Imran")),
//    BlindAssignment(blind: Blind(id: 4, name: "Ayesha Khan", age: 23, gender: "Female"), assistant: Assistant1(id: 4, name: "Fatima Noor")),
//    BlindAssignment(blind: Blind(id: 5, name: "Omar Siddiqui", age: 27, gender: "Male"), assistant: Assistant1(id: 5, name: "Zain Malik")),
//    BlindAssignment(blind: Blind(id: 6, name: "Daniyal", age: 23, gender: "Male"), assistant: Assistant1(id: 6, name: "Shazia Khan")),
//    BlindAssignment(blind: Blind(id: 7, name: "DummyBlind", age: 28, gender: "Male"), assistant: Assistant1(id: 7, name: "DummyAssistant"))
//]
//
//// The main view that displays the UI
//struct AllBlindView: View {
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 0) {
//                // Header for the main content
//                Text("All Blinds & Assigned Assistants")
//                    .font(.title2)
//                    .fontWeight(.bold)
//                    .padding()
//                    .multilineTextAlignment(.center)
//                
//                // The scrollable list of assignments
//                ScrollView {
//                    VStack(spacing: 16) {
//                        ForEach(dummyAssignments) { assignment in
//                            AssignmentCardView(assignment: assignment)
//                        }
//                    }
//                    .padding()
//                }
//            }
//            .navigationTitle("SeeAllBlinds")
//            .navigationBarTitleDisplayMode(.inline)
//            .background(AppColors.customBackground)
//        }
//    }
//}
//
//// A reusable view for each assignment card
//struct AssignmentCardView: View {
//    let assignment: BlindAssignment
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            HStack {
//                Text(" Blind: ")
//                    .fontWeight(.bold)
//                Text("\(assignment.blind.name) (\(assignment.blind.age), \(assignment.blind.gender))")
//            }
//            .font(.subheadline)
//            .foregroundColor(.black)
//            
//            HStack {
//                Text(" Assistant: ")
//                    .fontWeight(.bold)
//                Text("\(assignment.assistant.name) (ID: \(assignment.assistant.id))")
//            }
//            .font(.subheadline)
//            .foregroundColor(.black)
//        }
//        .padding()
//        .frame(maxWidth: .infinity, alignment: .leading)
//        .background(Color.white)
//        .cornerRadius(12)
//        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
//    }
//}
//
//// Preview provider for Xcode Canvas
//struct AllBlindView_Previews: PreviewProvider {
//    static var previews: some View {
//        AllBlindView()
//    }
//}
// MARK: this real data UI
//import SwiftUI
//
//// Data model for a Blind user (kept for UI mapping)
//struct Blind: Identifiable {
//    let id: Int
//    let name: String
//    let age: Int
//    let gender: String
//}
//
//// Data model for an Assistant (kept for UI mapping)
//struct Assistant1: Identifiable {
//    let id: Int
//    let name: String
//}
//
//// Data model to represent the assignment (used in UI cards)
//struct BlindAssignment: Identifiable {
//    let id = UUID()
//    let blind: Blind
//    let assistant: Assistant1
//}
//
//// The main view that displays the UI
//struct AllBlindView: View {
//    @StateObject private var viewModel = SEEALLBlindViewModel()
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 0) {
//                // Header for the main content
//                Text("All Blinds & Assigned Assistants")
//                    .font(.title2)
//                    .fontWeight(.bold)
//                    .padding()
//                    .multilineTextAlignment(.center)
//                
//                // Handle loading and errors
//                if viewModel.isLoading {
//                    ProgressView("Loading...")
//                        .padding()
//                } else if let error = viewModel.errorMessage {
//                    Text("❌ \(error)")
//                        .foregroundColor(.red)
//                        .padding()
//                } else {
//                    // The scrollable list of assignments
//                    ScrollView {
//                        VStack(spacing: 16) {
//                            ForEach(viewModel.blinds.map { response in
//                                BlindAssignment(
//                                    blind: Blind(
//                                        id: response.blind_id,
//                                        name: response.blind_name,
//                                        age: 0,       // API doesn’t provide age
//                                        gender: ""    // API doesn’t provide gender
//                                    ),
//                                    assistant: Assistant1(
//                                        id: response.assistant_id,
//                                        name: response.assistant_name
//                                    )
//                                )
//                            }) { assignment in
//                                AssignmentCardView(assignment: assignment)
//                            }
//                        }
//                        .padding()
//                    }
//                }
//            }
//            .navigationTitle("SeeAllBlinds")
//            .navigationBarTitleDisplayMode(.inline)
//            .background(AppColors.customBackground)
//            .onAppear {
//                viewModel.fetchAllBlinds()
//            }
//        }
//    }
//}
//
//// A reusable view for each assignment card
//struct AssignmentCardView: View {
//    let assignment: BlindAssignment
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            HStack {
//                Text(" Blind: ")
//                    .fontWeight(.bold)
//                Text("\(assignment.blind.name)")
//            }
//            .font(.subheadline)
//            .foregroundColor(.black)
//            
//            HStack {
//                Text(" Assistant: ")
//                    .fontWeight(.bold)
//                Text("\(assignment.assistant.name) (ID: \(assignment.assistant.id))")
//            }
//            .font(.subheadline)
//            .foregroundColor(.black)
//        }
//        .padding()
//        .frame(maxWidth: .infinity, alignment: .leading)
//        .background(Color.white)
//        .cornerRadius(12)
//        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
//    }
//}
//
//// Preview provider for Xcode Canvas
//struct AllBlindView_Previews: PreviewProvider {
//    static var previews: some View {
//        AllBlindView()
//    }
//}
import SwiftUI

struct AllBlindView: View {
    @StateObject private var viewModel = SEEALLBlindViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                Text("All Blinds & Assigned Assistants")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                    .multilineTextAlignment(.center)
                
                // Handle loading & errors
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .padding()
                } else if let error = viewModel.errorMessage {
                    Text("❌ \(error)")
                        .foregroundColor(.red)
                        .padding()
                } else {
                    // Scrollable list
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(viewModel.blinds) { blind in
                                AssignmentCardView(blind: blind)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("SeeAllBlinds")
            .navigationBarTitleDisplayMode(.inline)
            .background(AppColors.customBackground.ignoresSafeArea())
            .onAppear {
                viewModel.fetchAllBlinds()
            }
        }
    }
}

// A reusable card for each blind with assistant
struct AssignmentCardView: View {
    let blind: BlindWithAssistantResponse
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Blind:")
                    .fontWeight(.bold)
                Text("\(blind.blind_name), Age: \(blind.blind_age), Gender: \(blind.blind_gender)")
            }
            .font(.subheadline)
            .foregroundColor(.black)
            
            HStack {
                Text("Assistant:")
                    .fontWeight(.bold)
                Text("\(blind.assistant_name) (ID: \(blind.assistant_id))")
            }
            .font(.subheadline)
            .foregroundColor(.black)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
    }
}

// Preview provider
struct AllBlindView_Previews: PreviewProvider {
    static var previews: some View {
        AllBlindView()
    }
}
