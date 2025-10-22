//////import SwiftUI
//////
//////// MARK: - Profile Card Component
//////struct ProfileCard: View {
//////    let role: String
//////    let name: String
//////    let id: String
//////    let age: String
//////    let gender: String
//////    let color: Color
//////    
//////    var body: some View {
//////        VStack(alignment: .leading, spacing: 8) {
//////            Text(role)
//////                .font(.headline)
//////                .foregroundColor(.white)
//////                .padding(6)
//////                .background(color)
//////                .cornerRadius(8)
//////            
//////            Text(name)
//////                .font(.title3)
//////                .bold()
//////            
//////            Text(id)
//////                .font(.subheadline)
//////                .foregroundColor(.gray)
//////            
//////            Text("Age: \(age)")
//////                .font(.subheadline)
//////            Text("Gender: \(gender)")
//////                .font(.subheadline)
//////        }
//////        .padding()
//////        .frame(maxWidth: .infinity, alignment: .leading)
//////        .background(Color.white)
//////        .cornerRadius(12)
//////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//////    }
//////}
//////
//////// MARK: - Main Assistant Home View
//////struct AssistantHomeView: View {
//////    var user: LoginResponse   // Assistant data
//////    
//////    var body: some View {
//////        NavigationStack {
//////            VStack(spacing: 20) {
//////                
//////                // ✅ Assistant & Blind Cards
//////                HStack(spacing: 15) {
//////                    ProfileCard(
//////                        role: "Assistant",
//////                        name: user.name,
//////                        id: "ID: \(user.id)",
//////                        age: "\(user.age) yrs",
//////                        gender: user.gender,
//////                        color: .blue
//////                    )
//////                    
//////                    if let blind = user.blind {
//////                        ProfileCard(
//////                            role: "Blind",
//////                            name: blind.name,
//////                            id: "ID: \(blind.id)",
//////                            age: "\(blind.age) yrs",
//////                            gender: blind.gender,
//////                            color: .black
//////                        )
//////                    } else {
//////                        ProfileCard(
//////                            role: "Blind",
//////                            name: "N/A",
//////                            id: "Unknown",
//////                            age: "--",
//////                            gender: "--",
//////                            color: .black
//////                        )
//////                    }
//////                }
//////                .padding(.horizontal)
//////                
//////                // Contacts Section (from API)
//////                VStack(alignment: .leading, spacing: 10) {
//////                    Text("Contacts")
//////                        .bold()
//////                        .foregroundColor(.white)
//////                        .padding(.top, 8)
//////                    
//////                    ScrollView {
//////                        VStack(spacing: 15) {
//////                            if let contacts = user.blind?.contacts, !contacts.isEmpty {
//////                                ForEach(contacts) { person in
//////                                    HStack(alignment: .top, spacing: 10) {
//////                                        Image(systemName: "person.crop.circle")
//////                                            .resizable()
//////                                            .frame(width: 40, height: 40)
//////                                            .foregroundColor(.gray)
//////                                        
//////                                        VStack(alignment: .leading, spacing: 4) {
//////                                            Text(person.name)
//////                                                .font(.headline)
//////                                            Text("Relation: \(person.relation)")
//////                                            Text("Age: \(person.age)")
//////                                            Text("Gender: \(person.gender)")
//////                                        }
//////                                        Spacer()
//////                                    }
//////                                    .padding()
//////                                    .background(Color.white)
//////                                    .cornerRadius(12)
//////                                    .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//////                                }
//////                            } else {
//////                                Text("No contacts available")
//////                                    .foregroundColor(.white)
//////                            }
//////                        }
//////                        .padding(.vertical, 5)
//////                    }
//////                    .frame(height: 250)
//////                }
//////                .padding()
//////                .background(Color.black)
//////                .cornerRadius(20)
//////                .padding(.horizontal)
//////                
//////                Spacer()
//////                
//////                // Bottom Buttons
//////                VStack(spacing: 12) {
//////                    NavigationLink(destination: AddPersonView()) {
//////                        Label("Add Person", systemImage: "checkmark.square.fill")
//////                            .frame(maxWidth: .infinity)
//////                            .padding()
//////                            .background(Color.red)
//////                            .foregroundColor(.white)
//////                            .cornerRadius(12)
//////                    }
//////                    
//////                    NavigationLink(destination: InteractionLogView()) {
//////                        Label("Interaction Log", systemImage: "book.closed.fill")
//////                            .frame(maxWidth: .infinity)
//////                            .padding()
//////                            .background(Color.blue)
//////                            .foregroundColor(.white)
//////                            .cornerRadius(12)
//////                    }
//////                }
//////                .padding(.horizontal)
//////                .padding(.bottom, 10)
//////            }
//////            .frame(maxWidth: .infinity, maxHeight: .infinity)
//////            .background(Color(.systemGray6).ignoresSafeArea())
//////            .navigationTitle("AssistantHome")
//////            .navigationBarTitleDisplayMode(.inline)
//////        }
//////    }
//////}
//////
//////// MARK: - Preview
//////#Preview {
//////    AssistantHomeView(
//////        user: LoginResponse(
//////            id: 1,
//////            name: "Ali Khan",
//////            age: 28,
//////            gender: "Male",
//////            message: "Login successful",
//////            blind: Blind(
//////                id: 2,
//////                name: "Ahmed Raza",
//////                age: 22,
//////                gender: "Male",
//////                contacts: []  // start empty
//////            )
//////        )
//////    )
//////}
//////version 2
////
//////import SwiftUI
//////
//////// MARK: - Profile Card Component
//////struct ProfileCard: View {
//////    let role: String
//////    let name: String
//////    let id: String
//////    let age: String
//////    let gender: String
//////    let color: Color
//////    
//////    var body: some View {
//////        VStack(alignment: .leading, spacing: 8) {
//////            Text(role)
//////                .font(.headline)
//////                .foregroundColor(.white)
//////                .padding(6)
//////                .background(color)
//////                .cornerRadius(8)
//////            
//////            Text(name)
//////                .font(.title3)
//////                .bold()
//////            
//////            Text(id)
//////                .font(.subheadline)
//////                .foregroundColor(.gray)
//////            
//////            Text("Age: \(age)")
//////                .font(.subheadline)
//////            Text("Gender: \(gender)")
//////                .font(.subheadline)
//////        }
//////        .padding()
//////        .frame(maxWidth: .infinity, alignment: .leading)
//////        .background(Color.white)
//////        .cornerRadius(12)
//////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//////    }
//////}
//////
//////// MARK: - Assistant Home View
//////struct AssistantHomeView: View {
//////    @State var user: LoginResponse   // Assistant data
//////    @State private var errorMessage: String = ""
//////    
//////    var body: some View {
//////        NavigationStack {
//////            VStack(spacing: 20) {
//////                
//////                // Assistant & Blind cards
//////                HStack(spacing: 15) {
//////                    ProfileCard(
//////                        role: "Assistant",
//////                        name: user.name,
//////                        id: "ID: \(user.id)",
//////                        age: "\(user.age) yrs",
//////                        gender: user.gender,
//////                        color: .blue
//////                    )
//////                    
//////                    if let blind = user.blind {
//////                        ProfileCard(
//////                            role: "Blind",
//////                            name: blind.name,
//////                            id: "ID: \(blind.id)",
//////                            age: "\(blind.age) yrs",
//////                            gender: blind.gender,
//////                            color: .black
//////                        )
//////                    } else {
//////                        ProfileCard(
//////                            role: "Blind",
//////                            name: "N/A",
//////                            id: "Unknown",
//////                            age: "--",
//////                            gender: "--",
//////                            color: .black
//////                        )
//////                    }
//////                }
//////                .padding(.horizontal)
//////                
//////                // Contacts Section
//////                VStack(alignment: .leading, spacing: 10) {
//////                    Text("Contacts")
//////                        .bold()
//////                        .foregroundColor(.white)
//////                        .padding(.top, 8)
//////                    
//////                    ScrollView {
//////                        VStack(spacing: 15) {
//////                            if let contacts = user.blind?.contacts, !contacts.isEmpty {
//////                                ForEach(contacts) { person in
//////                                    HStack(alignment: .top, spacing: 10) {
//////                                        Image(systemName: "person.crop.circle")
//////                                            .resizable()
//////                                            .frame(width: 40, height: 40)
//////                                            .foregroundColor(.gray)
//////                                        
//////                                        VStack(alignment: .leading, spacing: 4) {
//////                                            Text(person.name)
//////                                                .font(.headline)
//////                                            Text("Relation: \(person.relation)")
//////                                            Text("Age: \(person.age)")
//////                                            Text("Gender: \(person.gender)")
//////                                        }
//////                                        Spacer()
//////                                    }
//////                                    .padding()
//////                                    .background(Color.white)
//////                                    .cornerRadius(12)
//////                                    .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//////                                }
//////                            } else {
//////                                Text("No contacts available")
//////                                    .foregroundColor(.white)
//////                            }
//////                        }
//////                        .padding(.vertical, 5)
//////                    }
//////                    .frame(height: 250)
//////                }
//////                .padding()
//////                .background(Color.black)
//////                .cornerRadius(20)
//////                .padding(.horizontal)
//////                
//////                Spacer()
//////                
//////                // Bottom Buttons
//////                VStack(spacing: 12) {
//////                    NavigationLink(destination: AddPersonView()) {
//////                        Label("Add Person", systemImage: "checkmark.square.fill")
//////                            .frame(maxWidth: .infinity)
//////                            .padding()
//////                            .background(Color.red)
//////                            .foregroundColor(.white)
//////                            .cornerRadius(12)
//////                    }
//////                    
//////                    NavigationLink(destination: InteractionLogView()) {
//////                        Label("Interaction Log", systemImage: "book.closed.fill")
//////                            .frame(maxWidth: .infinity)
//////                            .padding()
//////                            .background(Color.blue)
//////                            .foregroundColor(.white)
//////                            .cornerRadius(12)
//////                    }
//////                }
//////                .padding(.horizontal)
//////                .padding(.bottom, 10)
//////                
//////            }
//////            .frame(maxWidth: .infinity, maxHeight: .infinity)
//////            .background(Color(.systemGray6).ignoresSafeArea())
//////            .navigationTitle("AssistantHome")
//////            .navigationBarTitleDisplayMode(.inline)
//////        }
//////    }
//////}
//////
//////// MARK: - Preview
//////#Preview {
//////    AssistantHomeView(
//////        user: LoginResponse(
//////            id: 1,
//////            name: "Ali Khan",
//////            age: 28,
//////            gender: "Male",
//////            message: "Login successful",
//////            blind: Blind(
//////                id: 2,
//////                name: "Ahmed Raza",
//////                age: 22,
//////                gender: "Male",
//////                contacts: []
//////            )
//////        )
//////    )
//////}
////
////
//////version 3
////import SwiftUI
////
////// MARK: - Profile Card Component
////struct ProfileCard: View {
////    let role: String
////    let name: String
////    let id: String
////    let age: String
////    let gender: String
////    let color: Color
////    
////    var body: some View {
////        VStack(alignment: .leading, spacing: 8) {
////            Text(role)
////                .font(.headline)
////                .foregroundColor(.white)
////                .padding(6)
////                .background(color)
////                .cornerRadius(8)
////            
////            Text(name)
////                .font(.title3)
////                .bold()
////            
////            Text(id)
////                .font(.subheadline)
////                .foregroundColor(.gray)
////            
////            Text("Age: \(age)")
////                .font(.subheadline)
////            Text("Gender: \(gender)")
////                .font(.subheadline)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(12)
////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////    }
////}
////
////// MARK: - Main Assistant Home View
////struct AssistantHomeView: View {
////    @State var user: LoginResponse  // Assistant data
////    @State private var isLoadingBlind = true
////    
////    var body: some View {
////        NavigationStack {
////            VStack(spacing: 20) {
////                
////                // Assistant & Blind Cards
////                HStack(spacing: 15) {
////                    ProfileCard(
////                        role: "Assistant",
////                        name: user.name,
////                        id: "ID: \(user.id)",
////                        age: "\(user.age) yrs",
////                        gender: user.gender,
////                        color: .blue
////                    )
////                    
//////                    if let blind = user.blind {
//////                        ProfileCard(
//////                            role: "Blind",
//////                            name: blind.name,
//////                            id: "ID: \(blind.id)",
//////                            age: "\(blind.age) yrs",
//////                            gender: blind.gender,
//////                            color: .black
//////                        )
//////                    }
//////                    else {
//////                        ProfileCard(
//////                            role: "Blind",
//////                            name: isLoadingBlind ? "Loading..." : "N/A",
//////                            id: "Unknown",
//////                            age: "--",
//////                            gender: "--",
//////                            color: .black
//////                        )
//////                    }
////                }
////                .padding(.horizontal)
////                
////                // Contacts Section
////                VStack(alignment: .leading, spacing: 10) {
////                    Text("Contacts")
////                        .bold()
////                        .foregroundColor(.white)
////                        .padding(.top, 8)
////                    
////                    ScrollView {
////                        VStack(spacing: 15) {
//////                            if let contacts = user.blind?.contacts, !contacts.isEmpty {
//////                                ForEach(contacts) { person in
////                                    HStack(alignment: .top, spacing: 10) {
////                                        Image(systemName: "person.crop.circle")
////                                            .resizable()
////                                            .frame(width: 40, height: 40)
////                                            .foregroundColor(.gray)
////                                        
////                                        VStack(alignment: .leading, spacing: 4) {
//////                                            Text(person.name)
//////                                                .font(.headline)
//////                                            Text("Relation: \(person.relation)")
//////                                            Text("Age: \(person.age)")
//////                                            Text("Gender: \(person.gender)")
////                                        }
////                                        Spacer()
////                                    }
////                                    .padding()
////                                    .background(Color.white)
////                                    .cornerRadius(12)
////                                    .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////                                }
////                            }
//////                    else if isLoadingBlind {
//////                                Text("Loading contacts...")
//////                                    .foregroundColor(.white)
//////                            } else {
//////                                Text("No contacts available")
//////                                    .foregroundColor(.white)
//////                            }
////                        }
////                        .padding(.vertical, 5)
////                    }
////                    .frame(height: 250)
////                }
////                .padding()
////                .background(Color.black)
////                .cornerRadius(20)
////                .padding(.horizontal)
////                
////                Spacer()
////                
////                // Bottom Buttons
////                VStack(spacing: 12) {
////                    NavigationLink(destination: AddPersonView()) {
////                        Label("Add Person", systemImage: "checkmark.square.fill")
////                            .frame(maxWidth: .infinity)
////                            .padding()
////                            .background(Color.red)
////                            .foregroundColor(.white)
////                            .cornerRadius(12)
////                    }
////                    
////                    NavigationLink(destination: InteractionLogView()) {
////                        Label("Interaction Log", systemImage: "book.closed.fill")
////                            .frame(maxWidth: .infinity)
////                            .padding()
////                            .background(Color.blue)
////                            .foregroundColor(.white)
////                            .cornerRadius(12)
////                    }
////                }
////                .padding(.horizontal)
////                .padding(.bottom, 10)
//////            }
////            .frame(maxWidth: .infinity, maxHeight: .infinity)
////            .background(Color(.systemGray6).ignoresSafeArea())
////            .navigationTitle("AssistantHome")
////            .navigationBarTitleDisplayMode(.inline)
//////            .onAppear {
//////                fetchBlindAndContacts()
//////            }
////        }
////    }
////    
////    // MARK: - Fetch Blind & Contacts
//////    private func fetchBlindAndContacts() {
//////        isLoadingBlind = true
//////        APIManager.shared.fetchBlind(for: user.id) { result in
//////            DispatchQueue.main.async {
//////                switch result {
//////                case .success(let blind):
//////                    user.blind = blind
//////                case .failure(let error):
//////                    print("Blind fetch failed: \(error.localizedDescription)")
//////                }
//////                isLoadingBlind = false
//////            }
//////        }
//////    }
//////}
////
////// MARK: - Preview
////#Preview {
////    AssistantHomeView(
////        user: LoginResponse(
////            id: 1,
////            name: "Ali Khan",
////            age: 28,
////            gender: "Male",
////            message: "Login successful"
//////            blind: "nil"
////        )
////    )
////}
////import SwiftUI
////
////struct AssistantHomeView: View {
////    let user: LoginResponse  // Must match type passed from NavigationLink
////    
////    var body: some View {
////        VStack(spacing: 20) {
////            Text("Welcome, \(user.name)")
////                .font(.largeTitle)
////                .fontWeight(.bold)
////            
////            Text("Age: \(user.age)")
////            Text("Gender: \(user.gender)")
////            
////            Spacer()
////        }
////        .padding()
////        .navigationTitle("Assistant Home")
////        .navigationBarTitleDisplayMode(.inline)
////    }
////}
////#Preview {
////    AssistantHomeView(user: Login)
////}
//// MARK: this is login version
////import SwiftUI
////
////struct ProfileCard: View {
////    let role: String
////    let name: String
////    let id: String
////    let age: String
////    let gender: String
////    let color: Color
////
////    var body: some View {
////        VStack(alignment: .leading, spacing: 8) {
////            Text(role)
////                .font(.headline)
////                .foregroundColor(.white)
////                .padding(6)
////                .background(color)
////                .cornerRadius(8)
////
////            Text(name)
////                .font(.title3)
////                .bold()
////
////            Text(id)
////                .font(.subheadline)
////                .foregroundColor(.gray)
////
////            Text("Age: \(age)")
////                .font(.subheadline)
////            Text("Gender: \(gender)")
////                .font(.subheadline)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(12)
////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////    }
////}
////
////struct AssistantHomeView: View {
////    var user: LoginResponse   // ⚡️ No need to make this @State, it’s just passed in
////    @State private var isLoadingBlind = true
////    
////    var body: some View {
////        VStack(spacing: 20) {
////            
////            // Assistant Card
////            HStack(spacing: 15) {
////                ProfileCard(
////                    role: "Assistant",
////                    name: user.name,
////                    id: "ID: \(user.id)",
////                    age: "\(user.age) yrs",
////                    gender: user.gender,
////                    color: .blue
////                )
////            }
////            .padding(.horizontal)
////            
////            // Contacts Section
////            VStack(alignment: .leading, spacing: 10) {
////                Text("Contacts")
////                    .bold()
////                    .foregroundColor(.white)
////                    .padding(.top, 8)
////                
////                ScrollView {
////                    VStack(spacing: 15) {
////                        Text("No contacts available") // placeholder
////                            .foregroundColor(.white)
////                    }
////                    .padding(.vertical, 5)
////                }
////                .frame(height: 250)
////            }
////            .padding()
////            .background(Color.black)
////            .cornerRadius(20)
////            .padding(.horizontal)
////            
////            Spacer()
////            
////            // Bottom Buttons
////            VStack(spacing: 12) {
////                NavigationLink(destination: AddPersonView()) {
////                    Label("Add Person", systemImage: "checkmark.square.fill")
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.red)
////                        .foregroundColor(.white)
////                        .cornerRadius(12)
////                }
////                
////                NavigationLink(destination: InteractionLogView()) {
////                    Label("Interaction Log", systemImage: "book.closed.fill")
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.blue)
////                        .foregroundColor(.white)
////                        .cornerRadius(12)
////                }
////            }
////            .padding(.horizontal)
////            .padding(.bottom, 10)
////        }
////        .frame(maxWidth: .infinity, maxHeight: .infinity)
////        .background(Color(.systemGray6).ignoresSafeArea())
////        .navigationTitle("AssistantHome")
////        .navigationBarTitleDisplayMode(.inline)
////    }
////}
////
////// MARK: - Preview
////#Preview {
////    NavigationStack {
////        AssistantHomeView(
////            user: LoginResponse(
////                id: 1,
////                name: "Ali Khan",
////                age: 28,
////                gender: "Male",
////                message: "Login successful"
////            )
////        )
////    }
////}
////
////// MARK: this is save version  version
////import SwiftUI
////struct AssistantHomeView: View {
////    var user: LoginResponse
////    
////    var body: some View {
////        VStack {
////            Text("Welcome, \(user.name)")
////        }
////        .navigationTitle("AssistantHome")
////    }
////}
//// MARK: This is version 3.3
////import SwiftUI
////
////struct ProfileCard: View {
////    let role: String
////    let name: String
////    let id: String
////    let age: String
////    let gender: String
////    let color: Color
////
////    var body: some View {
////        VStack(alignment: .leading, spacing: 8) {
////            Text(role)
////                .font(.headline)
////                .foregroundColor(.white)
////                .padding(6)
////                .background(color)
////                .cornerRadius(8)
////
////            Text(name)
////                .font(.title3)
////                .bold()
////
////            Text(id)
////                .font(.subheadline)
////                .foregroundColor(.gray)
////
////            Text("Age: \(age)")
////                .font(.subheadline)
////            Text("Gender: \(gender)")
////                .font(.subheadline)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(12)
////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////    }
////}
////
////struct AssistantHomeView: View {
////    var user: LoginResponse   // Passed in from LoginView
////    
////    var body: some View {
////        VStack(spacing: 20) {
////            
////            // Assistant Card
////            HStack(spacing: 15) {
////                ProfileCard(
////                    role: "Assistant",
////                    name: user.name ?? "Unknown",
////                    id: "ID: \(user.id ?? 0)",
////                    age: "\(user.age ?? 0) yrs",
////                    gender: user.gender ?? "N/A",
////                    color: .blue
////                )
////            }
////            .padding(.horizontal)
////            
////            // Contacts Section
////            VStack(alignment: .leading, spacing: 10) {
////                Text("Contacts")
////                    .bold()
////                    .foregroundColor(.white)
////                    .padding(.top, 8)
////                
////                ScrollView {
////                    VStack(spacing: 15) {
////                        Text("No contacts available") // placeholder
////                            .foregroundColor(.white)
////                    }
////                    .padding(.vertical, 5)
////                }
////                .frame(height: 250)
////            }
////            .padding()
////            .background(Color.black)
////            .cornerRadius(20)
////            .padding(.horizontal)
////            
////            Spacer()
////            
////            // Bottom Buttons
////            VStack(spacing: 12) {
////                NavigationLink(destination: AddPersonView()) {
////                    Label("Add Person", systemImage: "checkmark.square.fill")
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.red)
////                        .foregroundColor(.white)
////                        .cornerRadius(12)
////                }
////                
////                NavigationLink(destination: InteractionLogView()) {
////                    Label("Interaction Log", systemImage: "book.closed.fill")
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.blue)
////                        .foregroundColor(.white)
////                        .cornerRadius(12)
////                }
////            }
////            .padding(.horizontal)
////            .padding(.bottom, 10)
////        }
////        .frame(maxWidth: .infinity, maxHeight: .infinity)
////        .background(Color(.systemGray6).ignoresSafeArea())
////        .navigationTitle("AssistantHome")
////        .navigationBarTitleDisplayMode(.inline)
////    }
////}
////
////// MARK: - Preview
////#Preview {
////    NavigationStack {
////        AssistantHomeView(
////            user: LoginResponse(
////                id: 1,
////                name: "Ali Khan",
////                age: 28,
////                gender: "Male",
////                message: "Login successful"
////            )
////        )
////    }
////}
////
//// MARK: version 3.3.1
////import SwiftUI
////
////
////struct ProfileCard: View {
////    let role: String
////    let name: String
////    let id: String
////    let age: String
////    let gender: String
////    let color: Color
////
////    var body: some View {
////        VStack(alignment: .leading, spacing: 8) {
////            Text(role)
////                .font(.headline)
////                .foregroundColor(.white)
////                .padding(6)
////                .background(color)
////                .cornerRadius(8)
////
////            Text(name)
////                .font(.title3)
////                .bold()
////
////            Text(id)
////                .font(.subheadline)
////                .foregroundColor(.gray)
////
////            Text("Age: \(age)")
////                .font(.subheadline)
////            Text("Gender: \(gender)")
////                .font(.subheadline)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(12)
////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////    }
////}
////
////struct AssistantHomeView: View {
////    @StateObject private var viewModel = AssistantHomeViewModel()
////    
////    var body: some View {
////        VStack(spacing: 20) {
////            
////            if viewModel.isLoading {
////                ProgressView("Loading...")
////                    .padding()
////            } else {
////                // Assistant Card
////                HStack(spacing: 15) {
////                    ProfileCard(
////                        role: "Assistant",
////                        name: viewModel.name,
////                        id: "ID: \(viewModel.id)",
////                        age: "\(viewModel.age) yrs",
////                        gender: viewModel.gender,
////                        color: .blue
////                    )
////                }
////                .padding(.horizontal)
////                
////                // Contacts Section
////                VStack(alignment: .leading, spacing: 10) {
////                    Text("Contacts")
////                        .bold()
////                        .foregroundColor(.white)
////                        .padding(.top, 8)
////                    
////                    ScrollView {
////                        VStack(spacing: 15) {
////                            Text("No contacts available") // placeholder
////                                .foregroundColor(.white)
////                        }
////                        .padding(.vertical, 5)
////                    }
////                    .frame(height: 250)
////                }
////                .padding()
////                .background(Color.black)
////                .cornerRadius(20)
////                .padding(.horizontal)
////                
////                Spacer()
////                
////                // Bottom Buttons
////                VStack(spacing: 12) {
////                    NavigationLink(destination: AddPersonView()) {
////                        Label("Add Person", systemImage: "checkmark.square.fill")
////                            .frame(maxWidth: .infinity)
////                            .padding()
////                            .background(Color.red)
////                            .foregroundColor(.white)
////                            .cornerRadius(12)
////                    }
////                    
////                    NavigationLink(destination: InteractionLogView()) {
////                        Label("Interaction Log", systemImage: "book.closed.fill")
////                            .frame(maxWidth: .infinity)
////                            .padding()
////                            .background(Color.blue)
////                            .foregroundColor(.white)
////                            .cornerRadius(12)
////                    }
////                }
////                .padding(.horizontal)
////                .padding(.bottom, 10)
////            }
////        }
////        .frame(maxWidth: .infinity, maxHeight: .infinity)
////        .background(Color(.systemGray6).ignoresSafeArea())
////        .navigationTitle("AssistantHome")
////        .navigationBarTitleDisplayMode(.inline)
////    }
////}
////
////#Preview {
////    NavigationStack {
////        AssistantHomeView()
////    }
////}
//
//// MARK: version data with blinds and assistant
////import SwiftUI
////
////struct ProfileCard: View {
////    let role: String
////    let name: String
////    let id: String
////    let age: String
////    let gender: String
////    let color: Color
////
////    var body: some View {
////        VStack(alignment: .leading, spacing: 8) {
////            Text(role)
////                .font(.headline)
////                .foregroundColor(.white)
////                .padding(6)
////                .background(color)
////                .cornerRadius(8)
////
////            Text(name)
////                .font(.title3)
////                .bold()
////
////            Text(id)
////                .font(.subheadline)
////                .foregroundColor(.gray)
////
////            Text("Age: \(age)")
////                .font(.subheadline)
////            Text("Gender: \(gender)")
////                .font(.subheadline)
////        }
////        .padding()
////        .frame(maxWidth: .infinity, alignment: .leading)
////        .background(Color.white)
////        .cornerRadius(12)
////        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////    }
////}
////
////struct AssistantHomeView: View {
////    @StateObject private var viewModel = AssistantHomeViewModel()
////    @StateObject private var blindVM = BlindViewModel()
////    
////    var body: some View {
////        VStack(spacing: 20) {
////            
////            if viewModel.isLoading || blindVM.isLoading {
////                ProgressView("Loading...")
////                    .padding()
////            } else {
////                // Assistant + Blinds Card HStack
////                ScrollView(.horizontal, showsIndicators: false) {
////                    HStack(spacing: 15) {
////                        // Assistant Card
////                        ProfileCard(
////                            role: "Assistant",
////                            name: viewModel.name,
////                            id: "ID: \(viewModel.id)",
////                            age: "\(viewModel.age) yrs",
////                            gender: viewModel.gender,
////                            color: .blue
////                        )
////                        
////                        // Blind Cards
////                        ForEach(blindVM.blinds) { blind in
////                            ProfileCard(
////                                role: "Blind",
////                                name: blind.name,
////                                id: "ID: \(blind.id)",
////                                age: "\(blind.age) yrs",
////                                gender: blind.gender,
////                                color: .gray
////                            )
////                        }
////                    }
////                    .padding(.horizontal)
////                }
////                
////                // Contacts Section
////                VStack(alignment: .leading, spacing: 10) {
////                    Text("Contacts")
////                        .bold()
////                        .foregroundColor(.white)
////                        .padding(.top, 8)
////                    
////                    ScrollView {
////                        VStack(spacing: 15) {
////                            Text("No contacts available") // placeholder
////                                .foregroundColor(.white)
////                        }
////                        .padding(.vertical, 5)
////                    }
////                    .frame(height: 250)
////                }
////                .padding()
////                .background(Color.black)
////                .cornerRadius(20)
////                .padding(.horizontal)
////                
////                Spacer()
////                
////                // Bottom Buttons
////                VStack(spacing: 12) {
////                    NavigationLink(destination: AddPersonView()) {
////                        Label("Add Person", systemImage: "checkmark.square.fill")
////                            .frame(maxWidth: .infinity)
////                            .padding()
////                            .background(Color.red)
////                            .foregroundColor(.white)
////                            .cornerRadius(12)
////                    }
////                    
////                    NavigationLink(destination: InteractionLogView()) {
////                        Label("Interaction Log", systemImage: "book.closed.fill")
////                            .frame(maxWidth: .infinity)
////                            .padding()
////                            .background(Color.blue)
////                            .foregroundColor(.white)
////                            .cornerRadius(12)
////                    }
////                }
////                .padding(.horizontal)
////                .padding(.bottom, 10)
////            }
////        }
////        .frame(maxWidth: .infinity, maxHeight: .infinity)
////        .background(Color(.systemGray6).ignoresSafeArea())
////        .navigationTitle("AssistantHome")
////        .navigationBarTitleDisplayMode(.inline)
////        .onAppear {
////            blindVM.loadBlinds()
////        }
////    }
////}
////
////#Preview {
////    NavigationStack {
////        AssistantHomeView()
////    }
////}
//
//// MARK: version data with blinds and assistant and contact
//import SwiftUI
//
//struct ProfileCard: View {
//    let role: String
//    let name: String
//    let id: String
//    let age: String
//    let gender: String
//    let color: Color
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            Text(role)
//                .font(.headline)
//                .foregroundColor(.white)
//                .padding(6)
//                .background(color)
//                .cornerRadius(8)
//
//            Text(name)
//                .font(.title3)
//                .bold()
//
//            Text(id)
//                .font(.subheadline)
//                .foregroundColor(.gray)
//
//            Text("Age: \(age)")
//                .font(.subheadline)
//            Text("Gender: \(gender)")
//                .font(.subheadline)
//        }
//        .padding()
//        .frame(maxWidth: .infinity, alignment: .leading)
//        .background(Color.white)
//        .cornerRadius(12)
//        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//    }
//}
//
//struct ContactCardView: View {
//    let contact: ContactResponse
//    
//    var body: some View {
//        HStack(spacing: 12) {
//            // Contact picture
//            if let url = URL(string: contact.pic_path) {
//                AsyncImage(url: url) { image in
//                    image.resizable()
//                         .scaledToFill()
//                } placeholder: {
//                    Color.gray
//                }
//                .frame(width: 50, height: 50)
//                .clipShape(Circle())
//            } else {
//                Circle()
//                    .fill(Color.gray)
//                    .frame(width: 50, height: 50)
//            }
//            
//            VStack(alignment: .leading, spacing: 4) {
//                Text(contact.contact_name)
//                    .foregroundColor(.white)
//                    .fontWeight(.bold)
//                
//                Text("Relation: \(contact.relation)")
//                    .foregroundColor(.white)
//                    .font(.subheadline)
//                
//                Text("Blind: \(contact.blind_name)")
//                    .foregroundColor(.white)
//                    .font(.subheadline)
//            }
//            
//            Spacer()
//        }
//        .padding()
//        .background(Color.gray.opacity(0.2))
//        .cornerRadius(12)
//    }
//}
//
//struct AssistantHomeView: View {
//    @StateObject private var viewModel = AssistantHomeViewModel()
//    @StateObject private var blindVM = BlindViewModel()
//    @StateObject private var contactVM = ContactViewModel()
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            
//            if viewModel.isLoading || blindVM.isLoading || contactVM.isLoading {
//                ProgressView("Loading...")
//                    .padding()
//            } else {
//                // Assistant + Blinds Card HStack
//                ScrollView(.horizontal, showsIndicators: false) {
//                    HStack(spacing: 15) {
//                        ProfileCard(
//                            role: "Assistant",
//                            name: viewModel.name,
//                            id: "ID: \(viewModel.id)",
//                            age: "\(viewModel.age) yrs",
//                            gender: viewModel.gender,
//                            color: .blue
//                        )
//                        
//                        ForEach(blindVM.blinds) { blind in
//                            ProfileCard(
//                                role: "Blind",
//                                name: blind.name,
//                                id: "ID: \(blind.id)",
//                                age: "\(blind.age) yrs",
//                                gender: blind.gender,
//                                color: .gray
//                            )
//                        }
//                    }
//                    .padding(.horizontal)
//                }
//                
//                // Contacts Section
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("Contacts")
//                        .bold()
//                        .foregroundColor(.white)
//                        .padding(.top, 8)
//                    
//                    ScrollView {
//                        VStack(spacing: 12) {
//                            if contactVM.contacts.isEmpty {
//                                Text("No contacts available")
//                                    .foregroundColor(.white)
//                                    .padding()
//                            } else {
//                                ForEach(contactVM.contacts) { contact in
//                                    ContactCardView(contact: contact)
//                                }
//                            }
//                        }
//                        .padding(.vertical, 5)
//                    }
//                    .frame(height: 250)
//                }
//                .padding()
//                .background(Color.black)
//                .cornerRadius(20)
//                .padding(.horizontal)
//                
//                Spacer()
//                
//                // Bottom Buttons
//                VStack(spacing: 12) {
//                    NavigationLink(destination: AddPersonView(blindId:viewModel.id)) {
//                        Label("Add Person", systemImage: "checkmark.square.fill")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.red)
//                            .foregroundColor(.white)
//                            .cornerRadius(12)
//                    }
//                    
//                    NavigationLink(destination: InteractionLogView()) {
//                        Label("Interaction Log", systemImage: "book.closed.fill")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.blue)
//                            .foregroundColor(.white)
//                            .cornerRadius(12)
//                    }
//                }
//                .padding(.horizontal)
//                .padding(.bottom, 10)
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color(.systemGray6).ignoresSafeArea())
//        .navigationTitle("AssistantHome")
//        .navigationBarTitleDisplayMode(.inline)
//        .onAppear {
//            blindVM.loadBlinds()
//            contactVM.loadContacts()
//        }
//    }
//}
//
//#Preview {
//    NavigationStack {
//        AssistantHomeView()
//    }
//}
// verison wiht pics
//
//  AssistantHomeView.swift
//  VQAapplication
//
//  Created by Macbook Pro on 22/09/2025.
//
//
//import SwiftUI
//
//struct ProfileCard: View {
//    let role: String
//    let name: String
//    let id: String
//    let age: String
//    let gender: String
//    let color: Color
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            Text(role)
//                .font(.headline)
//                .foregroundColor(.white)
//                .padding(6)
//                .background(color)
//                .cornerRadius(8)
//
//            Text(name)
//                .font(.title3)
//                .bold()
//
//            Text(id)
//                .font(.subheadline)
//                .foregroundColor(.gray)
//
//            Text("Age: \(age)")
//                .font(.subheadline)
//
//            Text("Gender: \(gender)")
//                .font(.subheadline)
//        }
//        .padding()
//        .frame(maxWidth: .infinity, alignment: .leading)
//        .background(Color.white)
//        .cornerRadius(12)
//        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//    }
//}
//
//struct ContactCardView: View {
//    let contact: ContactResponse
//    
//    var body: some View {
//        HStack(spacing: 12) {
//          
//            // ✅ Contact picture (prepend baseURL for full path)
//            if let path = contact.pic_path,
//               let url = URL(string: APIManager.shared.baseURL + path) {
//                AsyncImage(url: url) { phase in
//                    switch phase {
//                    case .empty:
//                        ProgressView()
//                            .frame(width: 50, height: 50)
//                    case .success(let image):
//                        image.resizable()
//                             .scaledToFill()
//                             .frame(width: 50, height: 50)
//                             .clipShape(Circle())
//                    case .failure:
//                        Image(systemName: "person.crop.circle.fill")
//                            .resizable()
//                            .scaledToFit()
//                            .frame(width: 50, height: 50)
//                            .foregroundColor(.gray)
//                    @unknown default:
//                        EmptyView()
//                    }
//                }
//            } else {
//                Circle()
//                    .fill(Color.gray)
//                    .frame(width: 50, height: 50)
//            }
//            
//            VStack(alignment: .leading, spacing: 4) {
//                Text(contact.contact_name)
//                    .foregroundColor(.white)
//                    .fontWeight(.bold)
//                
//                Text("Relation: \(contact.relation)")
//                    .foregroundColor(.white)
//                    .font(.subheadline)
//                
//                Text("Blind: \(contact.blind_name)")
//                    .foregroundColor(.white)
//                    .font(.subheadline)
//            }
//            
//            Spacer()
//        }
//        .padding()
//        .background(Color.gray.opacity(0.2))
//        .cornerRadius(12)
//    }
//}
//
//struct AssistantHomeView: View {
//    @StateObject private var viewModel = AssistantHomeViewModel()
//    @StateObject private var blindVM = BlindViewModel()
//    @StateObject private var contactVM = ContactViewModel()
//    
//    var body: some View {
//        VStack(spacing: 20) {
//        if viewModel.isLoading || blindVM.isLoading || contactVM.isLoading {
//                ProgressView("Loading...")
//                    .padding()
//            } else {
//                // Assistant + Blinds Card HStack
//                ScrollView(.horizontal, showsIndicators: false) {
//                    HStack(spacing: 15) {
//                        ProfileCard(
//                            role: "Assistant",
//                            name: viewModel.name,
//                            id: "ID: \(viewModel.id)",
//                            age: "\(viewModel.age) yrs",
//                            gender: viewModel.gender,
//                            color: .blue
//                        )
//                        
//                        ForEach(blindVM.blinds) { blind in
//                            ProfileCard(
//                                role: "Blind",
//                                name: blind.name,
//                                id: "ID: \(blind.id)",
//                                age: "\(blind.age) yrs",
//                                gender: blind.gender,
//                                color: .gray
//                            )
//                        }
//                    }
//                    .padding(.horizontal)
//                }
//                
//                // Contacts Section
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("Contacts")
//                        .bold()
//                        .foregroundColor(.white)
//                        .padding(.top, 8)
//                    
//                    ScrollView {
//                        VStack(spacing: 12) {
//                            if let error = contactVM.errorMessage {
//                                Text(error)
//                                    .foregroundColor(.red)
//                                    .padding()
//                            } else if contactVM.contacts.isEmpty {
//                                Text("No contacts available")
//                                    .foregroundColor(.white)
//                                    .padding()
//                            } else {
//                                ForEach(contactVM.contacts) { contact in
//                                    ContactCardView(contact: contact)
//                                }
//                            }
//                        }
//                        .padding(.vertical, 5)
//                    }
//                    .frame(height: 250)
//                }
//                .padding()
//                .background(Color.black)
//                .cornerRadius(20)
//                .padding(.horizontal)
//                
//                Spacer()
//                
//                // Bottom Buttons
//                VStack(spacing: 12) {
//                    NavigationLink(destination: AddPersonView(blindId: viewModel.id)) {
//                        Label("Add Person", systemImage: "checkmark.square.fill")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.red)
//                            .foregroundColor(.white)
//                            .cornerRadius(12)
//                    }
//                    
//                    NavigationLink(destination: InteractionLogView()) {
//                        Label("Interaction Log", systemImage: "book.closed.fill")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.blue)
//                            .foregroundColor(.white)
//                            .cornerRadius(12)
//                    }
//                }
//                .padding(.horizontal)
//                .padding(.bottom, 10)
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color(.systemGray6).ignoresSafeArea())
//        .navigationTitle("AssistantHome")
//        .navigationBarTitleDisplayMode(.inline)
//        .onAppear {
//            blindVM.loadBlinds()
//            contactVM.loadContacts()   //  load contacts on UI load
//        }
//    }
//}
//
//#Preview {
//    NavigationStack {
//        AssistantHomeView()
//    }
//}
//
// MARK: this is updated form
//import SwiftUI
//
//struct ProfileCard: View {
//    let role: String
//    let name: String
//    let id: String
//    let age: String
//    let gender: String
//    let color: Color
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            Text(role)
//                .font(.headline)
//                .foregroundColor(.white)
//                .padding(6)
//                .background(color)
//                .cornerRadius(8)
//
//            Text(name)
//                .font(.title3)
//                .bold()
//
//            Text(id)
//                .font(.subheadline)
//                .foregroundColor(.gray)
//
//            Text("Age: \(age)")
//                .font(.subheadline)
//
//            Text("Gender: \(gender)")
//                .font(.subheadline)
//        }
//        .padding()
//        .frame(maxWidth: .infinity, alignment: .leading)
//        .background(Color.white)
//        .cornerRadius(12)
//        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//    }
//}
//
//struct ContactCardView: View {
//    let contact: ContactResponse
//    
//    var body: some View {
//        HStack(spacing: 12) {
//            // ✅ Contact picture (prepend baseURL for full path)
//            if let path = contact.pic_path,
//               let url = URL(string: APIManager.shared.baseURL + path) {
//                AsyncImage(url: url) { phase in
//                    switch phase {
//                    case .empty:
//                        ProgressView()
//                            .frame(width: 50, height: 50)
//                    case .success(let image):
//                        image.resizable()
//                             .scaledToFill()
//                             .frame(width: 50, height: 50)
//                             .clipShape(Circle())
//                    case .failure:
//                        Image(systemName: "person.crop.circle.fill")
//                            .resizable()
//                            .scaledToFit()
//                            .frame(width: 50, height: 50)
//                            .foregroundColor(.gray)
//                    @unknown default:
//                        EmptyView()
//                    }
//                }
//            } else {
//                Circle()
//                    .fill(Color.gray)
//                    .frame(width: 50, height: 50)
//            }
//            
//            VStack(alignment: .leading, spacing: 4) {
//                Text(contact.contact_name)
//                    .foregroundColor(.white)
//                    .fontWeight(.bold)
//                
//                Text("Relation: \(contact.relation)")
//                    .foregroundColor(.white)
//                    .font(.subheadline)
//                
//                Text("Blind: \(contact.blind_name)")
//                    .foregroundColor(.white)
//                    .font(.subheadline)
//            }
//            
//            Spacer()
//        }
//        .padding()
//        .background(Color.gray.opacity(0.2))
//        .cornerRadius(12)
//    }
//}
//
//struct AssistantHomeView: View {
//    @StateObject private var viewModel = AssistantHomeViewModel()
//    @StateObject private var blindVM = BlindViewModel()
//    @StateObject private var contactVM = ContactViewModel()
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            if viewModel.isLoading || blindVM.isLoading || contactVM.isLoading {
//                ProgressView("Loading...")
//                    .padding()
//            } else {
//                AssistantBlindsSection(viewModel: viewModel, blindVM: blindVM)
//                ContactsSection(contactVM: contactVM)
//                BottomButtons(contactVM: contactVM, viewModel: viewModel)
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color(.systemGray6).ignoresSafeArea())
//        .navigationTitle("AssistantHome")
//        .navigationBarTitleDisplayMode(.inline)
//        .onAppear {
//            blindVM.loadBlinds()
//        }
//        .onChange(of: blindVM.blinds) { blinds in
//            if let firstBlind = blinds.first {
//                contactVM.fetchContacts(blindId: firstBlind.id)
//            }
//        }
//    }
//}
//struct AssistantBlindsSection: View {
//    let viewModel: AssistantHomeViewModel
//    let blindVM: BlindViewModel
//    
//    var body: some View {
//        ScrollView(.horizontal, showsIndicators: false) {
//            HStack(spacing: 15) {
//                ProfileCard(
//                    role: "Assistant",
//                    name: viewModel.name,
//                    id: "ID: \(viewModel.id)",
//                    age: "\(viewModel.age) yrs",
//                    gender: viewModel.gender,
//                    color: .blue
//                )
//                
//                ForEach(blindVM.blinds) { blind in
//                    ProfileCard(
//                        role: "Blind",
//                        name: blind.name,
//                        id: "ID: \(blind.id)",
//                        age: "\(blind.age) yrs",
//                        gender: blind.gender,
//                        color: .gray
//                    )
//                }
//            }
//            .padding(.horizontal)
//        }
//    }
//}
//struct ContactsSection: View {
//    @ObservedObject var contactVM: ContactViewModel
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 10) {
//            Text("Contacts")
//                .bold()
//                .foregroundColor(.white)
//                .padding(.top, 8)
//            
//            ScrollView {
//                VStack(spacing: 12) {
//                    if let error = contactVM.errorMessage {
//                        Text(error)
//                            .foregroundColor(.red)
//                            .padding()
//                    } else if contactVM.contacts.isEmpty {
//                        Text("No contacts available")
//                            .foregroundColor(.white)
//                            .padding()
//                    } else {
//                        ForEach(contactVM.contacts) { contact in
//                            ContactCardView(contact: contact)
//                        }
//                    }
//                }
//                .padding(.vertical, 5)
//            }
//            .frame(height: 250)
//        }
//        .padding()
//        .background(Color.black)
//        .cornerRadius(20)
//        .padding(.horizontal)
//    }
//}
//struct BottomButtons: View {
//    @ObservedObject var contactVM: ContactViewModel
//    let viewModel: AssistantHomeViewModel
//    
//    var body: some View {
//        VStack(spacing: 12) {
//            NavigationLink(destination:
//                Text("Add Contact Screen Placeholder")
//                // Or your AddContactView(blindId: viewModel.id, contactViewModel: contactVM)
//            ) {
//                Label("Add Contact", systemImage: "checkmark.square.fill")
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.red)
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//            }
//            
//            NavigationLink(destination: InteractionLogView()) {
//                Label("Interaction Log", systemImage: "book.closed.fill")
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.blue)
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//            }
//        }
//        .padding(.horizontal)
//        .padding(.bottom, 10)
//    }
//}
//
//#Preview {
//    NavigationStack {
//        AssistantHomeView()
//    }
//}
//

// MARK:  this is updated version
import SwiftUI

// MARK: - Main View

struct AssistantHomeView: View {
    @StateObject private var viewModel = AssistantHomeViewModel()
    @StateObject private var blindVM = BlindViewModel()
    @StateObject private var contactVM = ContactViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            
            if viewModel.isLoading || blindVM.isLoading || contactVM.isLoading {
                ProgressView("Loading...")
                    .padding()
            } else {
                    VStack(spacing: 24) {
                        HStack(alignment: .center, spacing: 10){
                            // Assistant Profile Card
                            ProfileCard(
                                role: "Assistant",
                                name: viewModel.name,
                                id: "ID: \(viewModel.id)",
                                age: "\(viewModel.age) yrs",
                                gender: viewModel.gender,
                                color: .blue
                            )
//                            .padding(.horizontal)
                            
                            // Blinds Section
                            AssistantBlindsSection(viewModel: viewModel, blindVM: blindVM)
                            Spacer()
                        }.padding(.horizontal)
                        
                        // Contacts Section
                        ContactsSection(contactVM: contactVM)
                        
                        // Bottom Buttons
                        BottomButtons(contactVM: contactVM, viewModel: viewModel)
                    }
                    .padding(.vertical)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGray6).ignoresSafeArea())
        .navigationTitle("Assistant Home")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            blindVM.loadBlinds()
        }
        .onChange(of: blindVM.blinds.count) { _ in
            if let firstBlind = blindVM.blinds.first {
                contactVM.fetchContacts(blindId: firstBlind.id)
            }
        }
    }
}

// MARK: - Blinds Section

struct AssistantBlindsSection: View {
    @ObservedObject var viewModel: AssistantHomeViewModel
    @ObservedObject var blindVM: BlindViewModel
    
    var body: some View {
//        VStack(alignment: .leading, spacing: 12) {
//        VS
            ScrollView(.horizontal, showsIndicators: false) {
//                HStack(spacing:2) {
                    ForEach(blindVM.blinds) { blind in
                        ProfileCard(
                            role: "Blind",
                            name: blind.name,
                            id: "ID: \(blind.id)",
                            age: "\(blind.age) yrs",
                            gender: blind.gender,
                            color: .gray
                        )
                        .frame(width: 260)
                    }
//                }
//                .padding(.horizontal)
            }
        }
    }
//}

// MARK: - Contacts Section

struct ContactsSection: View {
    @ObservedObject var contactVM: ContactViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Contacts")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.top, 8)
            
            ScrollView {
                VStack(spacing: 12) {
                    if let error = contactVM.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                    } else if contactVM.contacts.isEmpty {
                        Text("No contacts available")
                            .foregroundColor(.white)
                            .padding()
                    } else {
                        ForEach(contactVM.contacts) { contact in
                            ContactCardView(contact: contact)
                        }
                    }
                }
                .padding(.vertical, 5)
            }
            .frame(height: 250)
        }
        .padding()
        .background(Color.black)
        .cornerRadius(20)
        .padding(.horizontal)
    }
}

// MARK: - Bottom Buttons

struct BottomButtons: View {
    @ObservedObject var contactVM: ContactViewModel
    @ObservedObject var viewModel: AssistantHomeViewModel
    
    var body: some View {
        VStack(spacing: 12) {
            NavigationLink(destination:Text("thisis add contact")
//                            AddPersonView()
            ) {
                Label("Add Contact", systemImage: "person.badge.plus")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            
            NavigationLink(destination: InteractionLogView()) {
                Label("Interaction Log", systemImage: "book.closed.fill")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 10)
    }
}

// MARK: - Profile Card

struct ProfileCard: View {
    let role: String
    let name: String
    let id: String
    let age: String
    let gender: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 2) {
            HStack {
                Image(systemName:  "eye.fill")
                    .resizable()
                    .frame(width: 52, height: 52)
                    .foregroundColor(.white)
                    .padding(10)
                    .background(color)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.headline)
                    Text("\(id) • \(age)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text(gender)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            .padding(.horizontal, 10)
            
            HStack {
                Spacer()
                Text(role)
                    .font(.caption)
                    .bold()
                    .padding(.vertical, 6)
                    .padding(.horizontal, 12)
                    .background(Color(.systemGray5))
                    .cornerRadius(12)
            }
            .padding(.horizontal, 10)
            .padding(.bottom, 8)
        }
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 4)
        .padding(.vertical, 8)
    }
}

// MARK: - Contact Card View

struct ContactCardView: View {
    let contact: ContactResponse
    
    var body: some View {
        HStack {
            Circle()
                .frame(width: 46, height: 46)
                .overlay(Text(String(contact.contact_name.prefix(1))).font(.headline))
            VStack(alignment: .leading) {
                Text(contact.contact_name).bold()
                Text(contact.relation)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Button(action: {}) {
                Image(systemName: "phone.fill")
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Interaction Log Placeholder



// MARK: - Preview

struct AssistantHomeView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            AssistantHomeView()
        }
    }
}

