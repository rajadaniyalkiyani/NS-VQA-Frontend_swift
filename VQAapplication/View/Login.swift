////import SwiftUI
////
////struct Login: View {
////    @State private var email: String = ""
////    @State private var password: String = ""
////    @State private var isChecked: Bool = false
////    @State private var isAdmin: Bool = false
////    @State private var isLoggedIn: Bool = false
////    @State private var errorMessage: String = ""
////    
////    // Store login response
////    @State private var loginResponse: LoginResponse? = nil
////    
////    // Colors
////
////    
////    var body: some View {
////        NavigationStack {
////            VStack(spacing: 20) {
////                // Top icons
////                HStack(spacing: 20) {
////                    Image(systemName: "eye.fill")
////                        .resizable()
////                        .scaledToFit()
////                        .frame(maxWidth: 150, maxHeight: 150)
////                        .foregroundColor(.black)
////                    
////                    Image(systemName: "person.fill.viewfinder")
////                        .resizable()
////                        .scaledToFit()
////                        .frame(maxWidth: 150, maxHeight: 100)
////                        .foregroundColor(.black)
////                }
////                .padding(.top, 40)
////                
////                Text("SEEFORME")
////                    .font(.largeTitle)
////                    .fontWeight(.bold)
////                    .foregroundColor(.black)
////                
////                // Error message
////                if !errorMessage.isEmpty {
////                    Text(errorMessage)
////                        .foregroundColor(.red)
////                        .fontWeight(.bold)
////                        .transition(.opacity)
////                }
////                
////                // Email field
////                HStack {
////                    Image(systemName: "envelope.fill")
////                        .foregroundColor(.gray)
////                        .padding(.leading, 10)
////                    TextField("Your Email Address", text: $email)
////                        .textInputAutocapitalization(.never)
////                        .keyboardType(.emailAddress)
////                        .padding(12)
////                }
////                .background(Color(.systemGray6))
////                .cornerRadius(10)
////                .padding(.horizontal)
////                
////                // Password field
////                HStack {
////                    Image(systemName: "exclamationmark.lock.fill")
////                        .foregroundColor(.gray)
////                        .padding(.leading, 10)
////                    SecureField("Enter Your Password", text: $password)
////                        .padding(12)
////                }
////                .background(Color(.systemGray6))
////                .cornerRadius(10)
////                .padding(.horizontal)
////                
////                // Checkbox
////                HStack(spacing: 10) {
////                    Button(action: { self.isChecked.toggle() }) {
////                        Image(systemName: isChecked ? "checkmark.square.fill" : "square")
////                            .foregroundColor(.blue)
////                            .font(.title2)
////                    }
////                    Text("I agree to the Terms and Conditions")
////                        .foregroundColor(.black)
////                }
////                .padding(.horizontal)
////                
////                // Login button
////                Button(action: { handleLogin() }) {
////                    Text("LOGIN")
////                        .font(.headline)
////                        .foregroundColor(.white)
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.black)
////                        .cornerRadius(10)
////                        .padding(.horizontal)
////                }
////                .disabled(!isChecked)
////                
////                Spacer()
////                
////                // Signup
////                HStack {
////                    Text("Don't have an account?")
////                        .foregroundColor(.black)
////                    NavigationLink(destination: Signup()) {
////                        Text("Sign up")
////                            .fontWeight(.bold)
////                            .foregroundColor(.blue)
////                    }
////                }
////                .padding(.bottom, 30)
////            }
////            .navigationBarTitleDisplayMode(.inline)
////            .background(AppColors.primaryColor)
////            .navigationTitle("Login Screen")
////            
////            // -------------------------
////            // Hidden NavigationLinks
////            // -------------------------
////            .navigationDestination(for: LoginResponse.self) { user in
////                AssistantHomeView(user: user)
////            }
////            .navigationDestination(isPresented: $isAdmin) {
////                AdminHome()
////            }
////        }
////    }
////    
////    // MARK: - Login Function
////    //    private func handleLogin() {
////    //        // Admin check
////    //        if email.lowercased() == "admin" && password == "admin123" {
////    //            self.isAdmin = true
////    //            return
////    //        }
////    //
////    //        // Login API
////    //        APIManager.shared.login(username: email, password: password) { result in
////    //            DispatchQueue.main.async {
////    //                switch result {
////    //                case .success(var user):
////    //                    // Fetch blind
////    //                    APIManager.shared.fetchBlind(for: user.id) { blindResult in
////    //                        DispatchQueue.main.async {
////    //                            switch blindResult {
////    //                            case .success(let blind):
////    //                                user.blind = blind
////    //
////    //                                // Fetch contacts
////    //                                APIManager.shared.fetchContacts(for: user.id) { contactsResult in
////    //                                    DispatchQueue.main.async {
////    //                                        switch contactsResult {
////    //                                        case .success(let contacts):
////    //                                            user.blind?.contacts = contacts
////    //                                            loginResponse = user
////    //                                            isLoggedIn = true
////    //                                        case .failure(let error):
////    //                                            errorMessage = "Contacts fetch failed: \(error.localizedDescription)"
////    //                                        }
////    //                                    }
////    //                                }
////    //
////    //                            case .failure(let error):
////    //                                errorMessage = "Blind fetch failed: \(error.localizedDescription)"
////    //                            }
////    //                        }
////    //                    }
////    //
////    //                case .failure(let error):
////    //                    errorMessage = "Login failed: \(error.localizedDescription)"
////    //                }
////    //            }
////    //        }
////    //    }
////    //}
////    private func handleLogin() {
////        if email.lowercased() == "admin" && password == "admin123" {
////            self.isAdmin = true
////            return
////        }
////        
////        APIManager.shared.login(username: email, password: password) { result in
////            DispatchQueue.main.async {
////                switch result {
////                case .success(let response):
////                    if response.message.lowercased().contains("success") {
////                        self.loginResponse = response
////                        // Navigate using NavigationLink(value:)
////                        self.navigationUser = response
////                    } else {
////                        self.errorMessage = response.message
////                    }
////                case .failure(let error):
////                    self.errorMessage = "Login failed: \(error.localizedDescription)"
////                }
////            }
////        }
////    }
////}
////htis is runnnign
//
////import SwiftUI
////
////struct Login: View {
////    @State private var email: String = ""
////    @State private var password: String = ""
////    @State private var isChecked: Bool = false
////    @State private var isAdmin: Bool = false
////    @State private var isLoggedIn: Bool = false   // ✅ for user navigation
////    @State private var errorMessage: String = ""
////    
////    // Store login response
////    @State private var loginResponse: LoginResponse? = nil
////    
////    // Colors
////    private struct AppColors {
////        static let primaryColor = Color(red: 201/255, green: 228/255, blue: 228/255)
////    }
////    
////    var body: some View {
////        NavigationStack {
////            VStack(spacing: 20) {
////                // Top icons
////                HStack(spacing: 20) {
////                    Image(systemName: "eye.fill")
////                        .resizable()
////                        .scaledToFit()
////                        .frame(maxWidth: 150, maxHeight: 150)
////                        .foregroundColor(.black)
////                    
////                    Image(systemName: "person.fill.viewfinder")
////                        .resizable()
////                        .scaledToFit()
////                        .frame(maxWidth: 150, maxHeight: 100)
////                        .foregroundColor(.black)
////                }
////                .padding(.top, 40)
////                
////                Text("SEEFORME")
////                    .font(.largeTitle)
////                    .fontWeight(.bold)
////                    .foregroundColor(.black)
////                
////                // Error message
////                if !errorMessage.isEmpty {
////                    Text(errorMessage)
////                        .foregroundColor(.red)
////                        .fontWeight(.bold)
////                        .transition(.opacity)
////                }
////                
////                // Email field
////                HStack {
////                    Image(systemName: "envelope.fill")
////                        .foregroundColor(.gray)
////                        .padding(.leading, 10)
////                    TextField("Your Email Address", text: $email)
////                        .textInputAutocapitalization(.never)
////                        .keyboardType(.emailAddress)
////                        .padding(12)
////                }
////                .background(Color(.systemGray6))
////                .cornerRadius(10)
////                .padding(.horizontal)
////                
////                // Password field
////                HStack {
////                    Image(systemName: "exclamationmark.lock.fill")
////                        .foregroundColor(.gray)
////                        .padding(.leading, 10)
////                    SecureField("Enter Your Password", text: $password)
////                        .padding(12)
////                }
////                .background(Color(.systemGray6))
////                .cornerRadius(10)
////                .padding(.horizontal)
////                
////                // Checkbox
////                HStack(spacing: 10) {
////                    Button(action: { self.isChecked.toggle() }) {
////                        Image(systemName: isChecked ? "checkmark.square.fill" : "square")
////                            .foregroundColor(.blue)
////                            .font(.title2)
////                    }
////                    Text("I agree to the Terms and Conditions")
////                        .foregroundColor(.black)
////                }
////                .padding(.horizontal)
////                
////                // Login button
////                Button(action: { handleLogin() }) {
////                    Text("LOGIN")
////                        .font(.headline)
////                        .foregroundColor(.white)
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.black)
////                        .cornerRadius(10)
////                        .padding(.horizontal)
////                }
////                .disabled(!isChecked) // enabled only when checked
////                
////                Spacer()
////                
////                // Signup
////                HStack {
////                    Text("Don't have an account?")
////                        .foregroundColor(.black)
////                    NavigationLink(destination: Signup()) {
////                        Text("Sign up")
////                            .fontWeight(.bold)
////                            .foregroundColor(.blue)
////                    }
////                }
////                .padding(.bottom, 30)
////            }
////            .navigationTitle("Login Screen")
////            .navigationBarTitleDisplayMode(.inline)
////            .background(AppColors.primaryColor)
////            
////            // -------------------------
////            // 🔹 Modern Navigation Destinations
////            // -------------------------
////            .navigationDestination(isPresented: $isAdmin) {
////                AdminHome()
////            }
////            .navigationDestination(isPresented: $isLoggedIn) {
////                if let resp = loginResponse {
////                    AssistantHomeView(user: resp)
////                } else {
////                    EmptyView()
////                }
////            }
////        }
////    }
////    
////    // MARK: - Login Function
////    private func handleLogin() {
////        // Check for admin locally
////        if email.lowercased() == "admin" && password == "admin123" {
////            self.isAdmin = true
////            return
////        }
////        
////        // Otherwise, call your API
////        APIManager.shared.login(username: email, password: password) { result in
////            DispatchQueue.main.async {
////                switch result {
////                case .success(let response):
////                    if response.message.lowercased().contains("success") {
////                        self.loginResponse = response   // store response
////                        self.isLoggedIn = true          // ✅ trigger navigation
////                    } else {
////                        self.errorMessage = response.message
////                    }
////                case .failure(let error):
////                    self.errorMessage = "Login failed: \(error.localizedDescription)"
////                }
////            }
////        }
////    }
////}
////
////#Preview { Login() }
//  
//
////version-3
//
////import SwiftUI
////
////struct Login: View {
////    @State private var email: String = ""
////    @State private var password: String = ""
////    @State private var isChecked: Bool = false
////    @State private var isAdmin: Bool = false
////    @State private var errorMessage: String = ""
////
////    // Login response & navigation
////    @State private var loginResponse: LoginResponse? = nil
////    @State private var navigationUser: LoginResponse? = nil
////
////    // Colors
////    
////
////    var body: some View {
//////        NavigationStack {
////            VStack(spacing: 20) {
////
////                // Top icons
////                HStack(spacing: 20) {
////                    Image(systemName: "eye.fill")
////                        .resizable()
////                        .scaledToFit()
////                        .frame(maxWidth: 150, maxHeight: 150)
////                        .foregroundColor(.black)
////
////                    Image(systemName: "person.fill.viewfinder")
////                        .resizable()
////                        .scaledToFit()
////                        .frame(maxWidth: 150, maxHeight: 100)
////                        .foregroundColor(.black)
////                }
////                .padding(.top, 40)
////
////                Text("SEEFORME")
////                    .font(.largeTitle)
////                    .fontWeight(.bold)
////                    .foregroundColor(.black)
////
////                // Error message
////                if !errorMessage.isEmpty {
////                    Text(errorMessage)
////                        .foregroundColor(.red)
////                        .fontWeight(.bold)
////                        .transition(.opacity)
////                }
////
////                // Email field
////                HStack {
////                    Image(systemName: "envelope.fill")
////                        .foregroundColor(.gray)
////                        .padding(.leading, 10)
////                    TextField("Your Email Address", text: $email)
////                        .textInputAutocapitalization(.never)
////                        .keyboardType(.emailAddress)
////                        .padding(12)
////                }
////                .background(Color(.systemGray6))
////                .cornerRadius(10)
////                .padding(.horizontal)
////
////                // Password field
////                HStack {
////                    Image(systemName: "exclamationmark.lock.fill")
////                        .foregroundColor(.gray)
////                        .padding(.leading, 10)
////                    SecureField("Enter Your Password", text: $password)
////                        .padding(12)
////                }
////                .background(Color(.systemGray6))
////                .cornerRadius(10)
////                .padding(.horizontal)
////
////                // Checkbox
////                HStack(spacing: 10) {
////                    Button(action: { self.isChecked.toggle() }) {
////                        Image(systemName: isChecked ? "checkmark.square.fill" : "square")
////                            .foregroundColor(.blue)
////                            .font(.title2)
////                    }
////                    Text("I agree to the Terms and Conditions")
////                        .foregroundColor(.black)
////                }
////                .padding(.horizontal)
////
////                // Login button
////                Button(action: { handleLogin() }) {
////                    Text("LOGIN")
////                        .font(.headline)
////                        .foregroundColor(.white)
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.black)
////                        .cornerRadius(10)
////                        .padding(.horizontal)
////                }
////                .disabled(!isChecked)
////
////                Spacer()
////
////                // Signup
////                HStack {
////                    Text("Don't have an account?")
////                        .foregroundColor(.black)
////                    NavigationLink(destination: Signup()) {
////                        Text("Sign up")
////                            .fontWeight(.bold)
////                            .foregroundColor(.blue)
////                    }
////                }
////                .padding(.bottom, 30)
////
////                // Hidden NavigationLink for AssistantHomeView
////                if let user = loginResponse {
////                    NavigationLink(value: user) { EmptyView() }
////                        .hidden()
////                }
////                
////            }
////            .background(AppColors.primaryColor.ignoresSafeArea())
////            .navigationTitle("Login Screen")
////            .navigationBarTitleDisplayMode(.inline)
////            .ignoresSafeArea(.keyboard, edges: .bottom)
////            // NavigationDestination for AssistantHomeView
//////            .navigationDestination(for: LoginResponse.self) { user in
//////                AssistantHomeView(user: user)
//////            }// Hidden NavigationLink for AdminHome
////            .navigationDestination(isPresented: $isAdmin) {
////                    AdminHome()
////                }
////                .navigationDestination(for: LoginResponse.self) { user in
////                    AssistantHomeView(user: user)
////                }
//////        }
////    }
////
////    // MARK: - Login Function
//////    private func handleLogin() {
//////        // Local admin check
//////        if email.lowercased() == "admin" && password == "admin123" {
//////            self.isAdmin = true
//////            return
//////        }
//////
//////        // API login
//////        APIManager.shared.login(username: email, password: password) { result in
//////            DispatchQueue.main.async {
//////                switch result {
//////                case .success(let response):
//////                    if response.message.lowercased().contains("success") {
//////                        self.loginResponse = response
//////                        self.navigationUser = response
//////                        // Fetch blind + contacts after login
//////                        fetchBlindData(assistantID: response.id)
//////                    } else {
//////                        self.errorMessage = response.message
//////                    }
//////                case .failure(let error):
//////                    self.errorMessage = "Login failed: \(error.localizedDescription)"
//////                }
//////            }
//////        }
//////    }
////
////    // MARK: - Fetch Blind Data + Contacts
//////    private func fetchBlindData(assistantID: Int) {
//////        APIManager.shared.fetchBlind(for: assistantID) { result in
//////            DispatchQueue.main.async {
//////                switch result {
//////                case .success(let blind):
//////                    // Update loginResponse with blind data
//////                    self.loginResponse?.blind = blind
//////                case .failure(let error):
//////                    print("Blind fetch failed: \(error.localizedDescription)")
//////                }
//////            }
//////        }
//////    }
////    
////    
////}
////
////#Preview{
////    NavigationView{
////        Login()
////    }
////}
//// MARK: version_4
//
//import SwiftUI
//
//struct Login: View {
//    @StateObject private var viewModel = LoginViewModel()
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            // Top icons
//            HStack(spacing: 20) {
//                Image(systemName: "eye.fill")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(maxWidth: 150, maxHeight: 150)
//                    .foregroundColor(.black)
//
//                Image(systemName: "person.fill.viewfinder")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(maxWidth: 150, maxHeight: 100)
//                    .foregroundColor(.black)
//            }
//            .padding(.top, 40)
//
//            Text("SEEFORME")
//                .font(.largeTitle)
//                .fontWeight(.bold)
//                .foregroundColor(.black)
//
//            // Error message
//            if !viewModel.errorMessage.isEmpty {
//                Text(viewModel.errorMessage)
//                    .foregroundColor(.red)
//                    .fontWeight(.bold)
//                    .transition(.opacity)
//            }
//
//            // Email field
//            HStack {
//                Image(systemName: "envelope.fill")
//                    .foregroundColor(.gray)
//                    .padding(.leading, 10)
//                TextField("Your Email Address", text: $viewModel.email)
//                    .textInputAutocapitalization(.never)
//                    .keyboardType(.emailAddress)
//                    .padding(12)
//            }
//            .background(Color(.systemGray6))
//            .cornerRadius(10)
//            .padding(.horizontal)
//
//            // Password field
//            HStack {
//                Image(systemName: "exclamationmark.lock.fill")
//                    .foregroundColor(.gray)
//                    .padding(.leading, 10)
//                SecureField("Enter Your Password", text: $viewModel.password)
//                    .padding(12)
//            }
//            .background(Color(.systemGray6))
//            .cornerRadius(10)
//            .padding(.horizontal)
//
//            // Checkbox
//            HStack(spacing: 10) {
//                Button(action: { viewModel.isChecked.toggle() }) {
//                    Image(systemName: viewModel.isChecked ? "checkmark.square.fill" : "square")
//                        .foregroundColor(.blue)
//                        .font(.title2)
//                }
//                Text("I agree to the Terms and Conditions")
//                    .foregroundColor(.black)
//            }
//            .padding(.horizontal)
//
//            // Login button
//            Button(action: { viewModel.handleLogin() }) {
//                Text("LOGIN")
//                    .font(.headline)
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.black)
//                    .cornerRadius(10)
//                    .padding(.horizontal)
//            }
//            .disabled(!viewModel.isChecked)
//
//            Spacer()
//
//            // Signup
//            HStack {
//                Text("Don't have an account?")
//                    .foregroundColor(.black)
//                NavigationLink(destination: Signup()) {
//                    Text("Sign up")
//                        .fontWeight(.bold)
//                        .foregroundColor(.blue)
//                }
//            }
//            .padding(.bottom, 30)
//
//            // Hidden navigation
//            if let user = viewModel.loginResponse {
//                NavigationLink(value: user) { EmptyView() }
//                    .hidden()
//            }
//        }
//        .background(AppColors.primaryColor.ignoresSafeArea())
//        .navigationTitle("Login Screen")
//        .navigationBarTitleDisplayMode(.inline)
//        .ignoresSafeArea(.keyboard, edges: .bottom)
//        .navigationDestination(isPresented: $viewModel.isAdmin) {
//            AdminHome()
//        }
//        .navigationDestination(for: LoginResponse.self) { user in
//            AssistantHomeView(user: user)
//        }
//    }
//}
//
//#Preview {
//    
//    NavigationView{
//        Login()
//    }
//}
// MARK: version 5
//import SwiftUI
////
//struct Login: View {
//    @StateObject private var viewModel = LoginViewModel()
//    @State private var navigateToTestView = false
//    
//    var body: some View {
//        NavigationStack{
//            VStack(spacing: 20) {
//                // Top icons
//                HStack(spacing: 20) {
//                    Image(systemName: "eye.fill")
//                        .resizable()
//                        .scaledToFit()
//                        .frame(maxWidth: 150, maxHeight: 150)
//                        .foregroundColor(.black)
//                    
//                    Image(systemName: "person.fill.viewfinder")
//                        .resizable()
//                        .scaledToFit()
//                        .frame(maxWidth: 150, maxHeight: 100)
//                        .foregroundColor(.black)
//                }
//                .padding(.top, 40)
//                
//                Text("SEEFORME")
//                    .font(.largeTitle)
//                    .fontWeight(.bold)
//                    .foregroundColor(.black)
//                
//                // Error message
//                //            if let error = viewModel.errorMessage {
//                //                Text(error)
//                //                    .foregroundColor(.red)
//                //                    .fontWeight(.bold)
//                //                    .transition(.opacity)
//                //            }
//                
//                // Email field
//                HStack {
//                    Image(systemName: "envelope.fill")
//                        .foregroundColor(.gray)
//                        .padding(.leading, 10)
//                    TextField("Your Email Address", text: $viewModel.email)
//                        .textInputAutocapitalization(.never)
//                        .keyboardType(.emailAddress)
//                        .padding(12)
//                }
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//                
//                // Password field
//                HStack {
//                    Image(systemName: "exclamationmark.lock.fill")
//                        .foregroundColor(.gray)
//                        .padding(.leading, 10)
//                    SecureField("Enter Your Password", text: $viewModel.password)
//                        .padding(12)
//                }
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//                
//                // Checkbox (Terms & Conditions)
//                /*
//                 HStack(spacing: 10) {
//                 Button(action: { viewModel.isChecked.toggle() }) {
//                 Image(systemName: viewModel.isChecked ? "checkmark.square.fill" : "square")
//                 .foregroundColor(.blue)
//                 .font(.title2)
//                 }
//                 Text("I agree to the Terms and Conditions")
//                 .foregroundColor(.black)
//                 }
//                 .padding(.horizontal)
//                 */
//                
//                // Login button
////                NavigationLink(destination: testView()){
////                    Text("LOGIN")
////                                            .font(.headline)
////                                            .foregroundColor(.white)
////                                            .frame(maxWidth: .infinity)
////                                            .padding()
////                                            .background(Color.black)
////                                            .cornerRadius(10)
////                                            .padding(.horizontal)
////                }
//                //                    EmptyView()
//                
//                //                })
//                NavigationLink(value: viewModel.loginResponse) {
//                    Text("LOGIN")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.black)
//                        .cornerRadius(10)
//                        .padding(.horizontal)
//                }
//                .simultaneousGesture(TapGesture().onEnded {
//                                    let email = viewModel.email.trimmingCharacters(in: .whitespacesAndNewlines)
//                                    let password = viewModel.password.trimmingCharacters(in: .whitespacesAndNewlines)
//
//                                    if email.isEmpty || password.isEmpty {
//                                        viewModel.errorMessage = "Please enter both email and password"
//                                    } else {
//                                        viewModel.handleLogin()
//                                        // Set navigate flag to true to trigger navigation
////                                        navigateToTestView = true
//                                    }
//                                })
//
////                            // Hidden NavigationLink controlled by the state
////                NavigationLink(destination: testView(), label: {
////                    EmptyView()
////                })
////                .simultaneousGesture(TapGesture().onEnded {
////                    let email = viewModel.email.trimmingCharacters(in: .whitespacesAndNewlines)
////                    let password = viewModel.password.trimmingCharacters(in: .whitespacesAndNewlines)
////                    
////                    if email.isEmpty || password.isEmpty {
////                        viewModel.errorMessage = "Please enter both email and password"
////                    } else {
//////                        viewModel.handleLogin()
////                        NavigationLink(Text("ths os "), destination: testView() )
////                    }
////                })
//                //.disabled(!viewModel.isChecked) // 🔴 Commented T&C check
//                
//                Spacer()
//                
//                // Signup
//                HStack {
//                    Text("Don't have an account?")
//                        .foregroundColor(.black)
//                    NavigationLink(destination: Signup()) {
//                        Text("Sign up")
//                            .fontWeight(.bold)
//                            .foregroundColor(.blue)
//                    }
//                }
//                .padding(.bottom, 30)
//                
//                // Hidden navigation
//                if let user = viewModel.loginResponse  {
//                    NavigationLink(value: user) { EmptyView() }
//                        .hidden()
//                        .onAppear{print("DEBUG: NavigationLink triggered with user \(user)")}
//                }
//            }
//            .background(AppColors.primaryColor.ignoresSafeArea())
//            .navigationTitle("Login Screen")
//            .navigationBarTitleDisplayMode(.inline)
//            //        .ignoresSafeArea(.keyboard, edges: .bottom)
//            .navigationDestination(isPresented: $viewModel.isAdmin) {
//                AdminHome()
//            }
//            .navigationDestination(for: LoginResponse.self) { user in
//                // debug print is fine here
////                            Text("DEBUG: Building AssistantHomeView for \(user.name)")
////                testView()
//                // return the view
//                AssistantHomeView(user: user)
//                
//            }
//        }
//    }
//}
////#Preview {
////        Login()
////    
////}
////
//struct Login_Preview: View {
//    var body: some View {
//        NavigationStack {
//            Login()
//        }
//    }
//}

// MARK: THIS IS SAVE VERSION
//import SwiftUI
//struct Login: View {
//    @State private var loginResponse: LoginResponse?
//
//    var body: some View {
//        NavigationStack {
//            VStack {
//                // ... login form ...
//                Button("Login") {
//                    performLogin()
//                }
//
//                // Hidden link
//                NavigationLink(value: loginResponse, label: { EmptyView() })
//                    .hidden()
//            }
//            // IMPORTANT: must be on the same NavigationStack
//            .navigationDestination(for: LoginResponse.self) { user in
//                AssistantHomeView(user: user)
//            }
//        }
//    }
//
//    private func performLogin() {
//        // After API call succeeds
//        DispatchQueue.main.async {
//            loginResponse = LoginResponse(
//                id: 1,
//                name: "Ali Khan",
//                age: 28,
//                gender: "Male",
//                message: "Login successful"
//            )
//            print("DEBUG: loginResponse set -> \(loginResponse!)")
//        }
//    }
//}
//
// MARK: this is again version 3.3
//import SwiftUI
//
//struct Login: View {
//    @StateObject private var viewModel = LoginViewModel()
//    
//    var body: some View {
//        NavigationStack {
//            VStack(spacing: 20) {
//                // Top icons
//                HStack(spacing: 20) {
//                    Image(systemName: "eye.fill")
//                        .resizable()
//                        .scaledToFit()
//                        .frame(maxWidth: 150, maxHeight: 150)
//                        .foregroundColor(.black)
//                    
//                    Image(systemName: "person.fill.viewfinder")
//                        .resizable()
//                        .scaledToFit()
//                        .frame(maxWidth: 150, maxHeight: 100)
//                        .foregroundColor(.black)
//                }
//                .padding(.top, 40)
//                
//                Text("SEEFORME")
//                    .font(.largeTitle)
//                    .fontWeight(.bold)
//                    .foregroundColor(.black)
//                
//                // Error message
//                if let error = viewModel.errorMessage {
//                    Text(error)
//                        .foregroundColor(.red)
//                        .fontWeight(.bold)
//                        .transition(.opacity)
//                }
//                
//                // Username field
//                HStack {
//                    Image(systemName: "envelope.fill")
//                        .foregroundColor(.gray)
//                        .padding(.leading, 10)
//                    TextField("Your Username", text: $viewModel.username)
//                        .textInputAutocapitalization(.never)
//                        .keyboardType(.default)
//                        .padding(12)
//                }
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//                
//                // Password field
//                HStack {
//                    Image(systemName: "exclamationmark.lock.fill")
//                        .foregroundColor(.gray)
//                        .padding(.leading, 10)
//                    SecureField("Enter Your Password", text: $viewModel.password)
//                        .padding(12)
//                }
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//                
//                // Login button
//                Button(action: {
//                    viewModel.login()
//                }) {
//                    if viewModel.isLoading {
//                        ProgressView()
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.black)
//                            .cornerRadius(10)
//                            .padding(.horizontal)
//                    } else {
//                        Text("LOGIN")
//                            .font(.headline)
//                            .foregroundColor(.white)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.black)
//                            .cornerRadius(10)
//                            .padding(.horizontal)
//                    }
//                }
//                
//                Spacer()
//                
//                // Signup
//                HStack {
//                    Text("Don't have an account?")
//                        .foregroundColor(.black)
//                    NavigationLink(destination: Signup()) {
//                        Text("Sign up")
//                            .fontWeight(.bold)
//                            .foregroundColor(.blue)
//                    }
//                }
//                .padding(.bottom, 30)
//                
//                // Hidden navigation link → navigates when login is successful
//                if let user = viewModel.user {
//                    NavigationLink(value: user) { EmptyView() }
//                        .hidden()
//                }
//            }
//            .background(AppColors.primaryColor.ignoresSafeArea())
//            .navigationTitle("Login Screen")
//            .navigationBarTitleDisplayMode(.inline)
//            .navigationDestination(isPresented: $viewModel.isAdmin) {
//                AdminHome()
//            }
//            .navigationDestination(for: LoginResponse.self) { user in
//                AssistantHomeView(user: user)
//            }
//        }
//    }
//}
//
//struct Login_Preview: View {
//    var body: some View {
//        NavigationStack {
//            Login()
//        }
//    }
//}

// MARK: VERSION 3.3.1
import SwiftUI

struct Login: View {
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                // Top icons
                HStack(spacing: 20) {
                    Image(systemName: "eye.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 150, maxHeight: 150)
                        .foregroundColor(.black)
                    
                    Image(systemName: "person.fill.viewfinder")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 150, maxHeight: 100)
                        .foregroundColor(.black)
                }
                .padding(.top, 40)
                
                Text("SEEFORME")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                // Error message
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .fontWeight(.bold)
                        .transition(.opacity)
                }
                
                // Username field
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.gray)
                        .padding(.leading, 10)
                    TextField("Your Username or Email", text: $viewModel.username)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.default)
                        .padding(12)
                }
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Password field
                HStack {
                    Image(systemName: "exclamationmark.lock.fill")
                        .foregroundColor(.gray)
                        .padding(.leading, 10)
                    SecureField("Enter Your Password", text: $viewModel.password)
                        .padding(12)
                }
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Login button
                Button(action: {
                    viewModel.login()
                }) {
                    if viewModel.isLoading {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.black)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    } else {
                        Text("LOGIN")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.black)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                }
                
                Spacer()
                
                // Signup
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(.black)
                    NavigationLink(destination: Signup()) {
                        Text("Sign up")
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                    }
                }
                .padding(.bottom, 30)
                
                // ✅ Hidden navigation based on login flags
//                NavigationLink(destination: AdminHome(), isActive: $viewModel.isAdmin) {
//                    EmptyView()
//                }
                .navigationDestination(isPresented: $viewModel.isAdmin) {
                        AdminHome()
                }
                .navigationDestination(isPresented: $viewModel.isLoggedIn) {
                        AssistantHomeView()
                }
//                NavigationLink(destination: AssistantHomeView(), isActive: $viewModel.isLoggedIn) {
//                    EmptyView()
//                }
            }
            .background(AppColors.primaryColor.ignoresSafeArea())
            .navigationTitle("Login Screen")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct Login_Preview: View {
    var body: some View {
        NavigationStack {
            Login()
        }
    }
}

