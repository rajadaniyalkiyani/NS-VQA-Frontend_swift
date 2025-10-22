////////import SwiftUI
////////import UIKit
////////
////////struct AddPersonView: View {
////////    @State private var name: String = ""
////////    @State private var relation: String = ""
////////    @State private var age: String = ""
////////    @State private var gender: String = "Male"
////////    
////////    // MARK: - Image Picker States
////////    @State private var selectedImage: UIImage? = nil
////////    @State private var isShowingImagePicker = false
////////    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
////////    
////////    var body: some View {
////////        VStack(spacing: 20) {
////////            
////////            // Title
////////            Text("Add Person")
////////                .font(.title)
////////                .fontWeight(.bold)
////////                .foregroundColor(.blue)
////////                .padding(.top, 20)
////////            
////////            // Input Fields
////////            Group {
////////                TextField("Name", text: $name)
////////                    .textFieldStyle(StyledTextField())
////////                
////////                TextField("Relation", text: $relation)
////////                    .textFieldStyle(StyledTextField())
////////                
////////                TextField("Age", text: $age)
////////                    .keyboardType(.numberPad)
////////                    .textFieldStyle(StyledTextField())
////////            }
////////            
////////            // Gender Buttons
////////            HStack(spacing: 15) {
////////                ForEach(["Male", "Female", "Other"], id: \.self) { option in
////////                    Button(action: { gender = option }) {
////////                        Text(option)
////////                            .fontWeight(.medium)
////////                            .frame(width: 80, height: 40)
////////                            .background(gender == option ? Color.blue : Color.gray.opacity(0.2))
////////                            .foregroundColor(gender == option ? .white : .black)
////////                            .cornerRadius(10)
////////                    }
////////                }
////////            }
////////            .padding(.top, 5)
////////            
////////            // Show selected image preview
////////            if let image = selectedImage {
////////                Image(uiImage: image)
////////                    .resizable()
////////                    .scaledToFit()
////////                    .frame(height: 200)
////////                    .cornerRadius(12)
////////                    .padding(.horizontal)
////////            }
////////            
////////            // Image Buttons
////////            HStack(spacing: 15) {
////////                Button(action: {
////////                    imageSource = .photoLibrary
////////                    isShowingImagePicker = true
////////                }) {
////////                    Label("Pick Images", systemImage: "folder")
////////                        .frame(maxWidth: .infinity)
////////                        .padding()
////////                        .background(Color.blue)
////////                        .foregroundColor(.white)
////////                        .cornerRadius(12)
////////                }
////////                
////////                Button(action: {
////////                    imageSource = .camera
////////                    isShowingImagePicker = true
////////                }) {
////////                    Label("Take Photo", systemImage: "camera")
////////                        .frame(maxWidth: .infinity)
////////                        .padding()
////////                        .background(Color.blue)
////////                        .foregroundColor(.white)
////////                        .cornerRadius(12)
////////                }
////////            }
////////            .padding(.horizontal)
////////            
////////            // Save Button
////////            Button(action: {
////////                // Save person data + image to backend
////////            }) {
////////                Label("Save", systemImage: "externaldrive.fill")
////////                    .frame(maxWidth: .infinity)
////////                    .padding()
////////                    .background(Color.red)
////////                    .foregroundColor(.white)
////////                    .cornerRadius(12)
////////                    .font(.headline)
////////            }
////////            .padding(.top, 15)
////////            
////////            Spacer()
////////        }
////////        .padding(.horizontal, 20)
////////        .background(AppColors.customBackground)
////////        .sheet(isPresented: $isShowingImagePicker) {
////////            ImagePicker(image: $selectedImage, sourceType: imageSource)
////////        }
////////    }
////////}
////////
////////// MARK: - Custom TextField Style
////////struct StyledTextField: TextFieldStyle {
////////    func _body(configuration: TextField<_Label>) -> some View {
////////        configuration
////////            .padding(12)
////////            .background(Color.white)
////////            .cornerRadius(10)
////////            .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////////            .padding(.horizontal)
////////    }
////////}
////////
////////#Preview {
////////    AddPersonView()
////////}
////////
//////////
////////// MARK: - Image Picker Wrapper
//////////
////////struct ImagePicker: UIViewControllerRepresentable {
////////    @Binding var image: UIImage?
////////    var sourceType: UIImagePickerController.SourceType
////////    
////////    @Environment(\.dismiss) private var dismiss
////////    
////////    func makeUIViewController(context: Context) -> UIImagePickerController {
////////        let picker = UIImagePickerController()
////////        picker.sourceType = sourceType
////////        picker.delegate = context.coordinator
////////        return picker
////////    }
////////    
////////    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
////////    
////////    func makeCoordinator() -> Coordinator {
////////        Coordinator(self)
////////    }
////////    
////////    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
////////        let parent: ImagePicker
////////        init(_ parent: ImagePicker) { self.parent = parent }
////////        
////////        func imagePickerController(_ picker: UIImagePickerController,
////////                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
////////            if let uiImage = info[.originalImage] as? UIImage {
////////                parent.image = uiImage
////////            }
////////            parent.dismiss()
////////        }
////////        
////////        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
////////            parent.dismiss()
////////        }
////////    }
////////}
////////import SwiftUI
////////import UIKit
////////
////////struct AddPersonView: View {
////////    @StateObject private var viewModel = AddContactViewModel()
////////    
////////    // Assume we get blindId from logged-in assistant
////////    private let blindId = UserDefaults.standard.integer(forKey: "user_id")
////////    
////////    // Image picker states
////////    @State private var isShowingImagePicker = false
////////    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
////////    
////////    var body: some View {
////////        VStack(spacing: 20) {
////////            
////////            // Title
////////            Text("Add Person")
////////                .font(.title)
////////                .fontWeight(.bold)
////////                .foregroundColor(.blue)
////////                .padding(.top, 20)
////////            
////////            // Input Fields
////////            Group {
////////                TextField("Name", text: $viewModel.name)
////////                    .textFieldStyle(StyledTextField())
////////                
////////                TextField("Relation", text: $viewModel.relation)
////////                    .textFieldStyle(StyledTextField())
////////                
////////                TextField("Age", text: $viewModel.age)
////////                    .keyboardType(.numberPad)
////////                    .textFieldStyle(StyledTextField())
////////            }
////////            
////////            // Gender Buttons
////////            HStack(spacing: 15) {
////////                ForEach(["Male", "Female", "Other"], id: \.self) { option in
////////                    Button(action: { viewModel.gender = option }) {
////////                        Text(option)
////////                            .fontWeight(.medium)
////////                            .frame(width: 80, height: 40)
////////                            .background(viewModel.gender == option ? Color.blue : Color.gray.opacity(0.2))
////////                            .foregroundColor(viewModel.gender == option ? .white : .black)
////////                            .cornerRadius(10)
////////                    }
////////                }
////////            }
////////            .padding(.top, 5)
////////            
////////            // Show selected image preview
////////            if let image = viewModel.images.first {
////////                Image(uiImage: image)
////////                    .resizable()
////////                    .scaledToFit()
////////                    .frame(height: 200)
////////                    .cornerRadius(12)
////////                    .padding(.horizontal)
////////            }
////////            
////////            // Image Buttons
////////            HStack(spacing: 15) {
////////                Button(action: {
////////                    imageSource = .photoLibrary
////////                    isShowingImagePicker = true
////////                }) {
////////                    Label("Pick Images", systemImage: "folder")
////////                        .frame(maxWidth: .infinity)
////////                        .padding()
////////                        .background(Color.blue)
////////                        .foregroundColor(.white)
////////                        .cornerRadius(12)
////////                }
////////                
////////                Button(action: {
////////                    imageSource = .camera
////////                    isShowingImagePicker = true
////////                }) {
////////                    Label("Take Photo", systemImage: "camera")
////////                        .frame(maxWidth: .infinity)
////////                        .padding()
////////                        .background(Color.blue)
////////                        .foregroundColor(.white)
////////                        .cornerRadius(12)
////////                }
////////            }
////////            .padding(.horizontal)
////////            
////////            // Save Button
////////            Button(action: {
////////                viewModel.createContact(blindId: blindId)
////////            }) {
////////                Label("Save", systemImage: "externaldrive.fill")
////////                    .frame(maxWidth: .infinity)
////////                    .padding()
////////                    .background(Color.red)
////////                    .foregroundColor(.white)
////////                    .cornerRadius(12)
////////                    .font(.headline)
////////            }
////////            .padding(.top, 15)
////////            .disabled(viewModel.isLoading)
////////            
////////            // Show Loading / Success / Error messages
////////            if viewModel.isLoading {
////////                ProgressView("Saving...")
////////                    .padding()
////////            }
////////            if let error = viewModel.errorMessage {
////////                Text(error)
////////                    .foregroundColor(.red)
////////                    .bold()
////////            }
////////            if let success = viewModel.successMessage {
////////                Text(success)
////////                    .foregroundColor(.green)
////////                    .bold()
////////            }
////////            
////////            Spacer()
////////        }
////////        .padding(.horizontal, 20)
////////        .background(AppColors.customBackground)
////////        .sheet(isPresented: $isShowingImagePicker) {
////////            ImagePicker(image: Binding(
////////                get: { viewModel.images.first },
////////                set: { if let newImage = $0 { viewModel.images = [newImage] } }
////////            ), sourceType: imageSource)
////////        }
////////    }
////////}
////////
////////// MARK: - Custom TextField Style
////////struct StyledTextField: TextFieldStyle {
////////    func _body(configuration: TextField<_Label>) -> some View {
////////        configuration
////////            .padding(12)
////////            .background(Color.white)
////////            .cornerRadius(10)
////////            .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////////            .padding(.horizontal)
////////    }
////////}
////////
////////#Preview {
////////    AddPersonView()
////////}
////////
////////// MARK: - Image Picker Wrapper
//////struct ImagePicker: UIViewControllerRepresentable {
//////    @Binding var image: UIImage?
//////    var sourceType: UIImagePickerController.SourceType
//////    
//////    @Environment(\.dismiss) private var dismiss
//////    
//////    func makeUIViewController(context: Context) -> UIImagePickerController {
//////        let picker = UIImagePickerController()
//////        picker.sourceType = sourceType
//////        picker.delegate = context.coordinator
//////        return picker
//////    }
//////    
//////    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
//////    
//////    func makeCoordinator() -> Coordinator { Coordinator(self) }
//////    
//////    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
//////        let parent: ImagePicker
//////        init(_ parent: ImagePicker) { self.parent = parent }
//////        
//////        func imagePickerController(_ picker: UIImagePickerController,
//////                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//////            if let uiImage = info[.originalImage] as? UIImage {
//////                parent.image = uiImage
//////            }
//////            parent.dismiss()
//////        }
//////        
//////        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
//////            parent.dismiss()
//////        }
//////    }
//////}
//////// version 22
//////import SwiftUI
//////import UIKit
//////
//////struct AddPersonView: View {
//////    let blindId: Int   // ← Added blindId property
//////
//////    @StateObject private var viewModel = AddContactViewModel()
//////    
//////    @State private var name: String = ""
//////    @State private var relation: String = ""
//////    @State private var age: String = ""
//////    @State private var gender: String = "Male"
//////    
//////    // MARK: - Image Picker States
//////    @State private var selectedImage: UIImage? = nil
//////    @State private var isShowingImagePicker = false
//////    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
//////    
//////    var body: some View {
//////        VStack(spacing: 20) {
//////            
//////            // Title
//////            Text("Add Person")
//////                .font(.title)
//////                .fontWeight(.bold)
//////                .foregroundColor(.blue)
//////                .padding(.top, 20)
//////            
//////            // Input Fields
//////            Group {
//////                TextField("Name", text: $viewModel.name)
//////                    .textFieldStyle(StyledTextField())
//////                
//////                TextField("Relation", text: $viewModel.relation)
//////                    .textFieldStyle(StyledTextField())
//////                
//////                TextField("Age", text: $viewModel.age)
//////                    .keyboardType(.numberPad)
//////                    .textFieldStyle(StyledTextField())
//////            }
//////            
//////            // Gender Buttons
//////            HStack(spacing: 15) {
//////                ForEach(["Male", "Female", "Other"], id: \.self) { option in
//////                    Button(action: { viewModel.gender = option }) {
//////                        Text(option)
//////                            .fontWeight(.medium)
//////                            .frame(width: 80, height: 40)
//////                            .background(viewModel.gender == option ? Color.blue : Color.gray.opacity(0.2))
//////                            .foregroundColor(viewModel.gender == option ? .white : .black)
//////                            .cornerRadius(10)
//////                    }
//////                }
//////            }
//////            .padding(.top, 5)
//////            
//////            // Show selected image preview
//////            if let image = selectedImage {
//////                Image(uiImage: image)
//////                    .resizable()
//////                    .scaledToFit()
//////                    .frame(height: 200)
//////                    .cornerRadius(12)
//////                    .padding(.horizontal)
//////            }
//////            
//////            // Image Buttons
//////            HStack(spacing: 15) {
//////                Button(action: {
//////                    imageSource = .photoLibrary
//////                    isShowingImagePicker = true
//////                }) {
//////                    Label("Pick Images", systemImage: "folder")
//////                        .frame(maxWidth: .infinity)
//////                        .padding()
//////                        .background(Color.blue)
//////                        .foregroundColor(.white)
//////                        .cornerRadius(12)
//////                }
//////                
//////                Button(action: {
//////                    imageSource = .camera
//////                    isShowingImagePicker = true
//////                }) {
//////                    Label("Take Photo", systemImage: "camera")
//////                        .frame(maxWidth: .infinity)
//////                        .padding()
//////                        .background(Color.blue)
//////                        .foregroundColor(.white)
//////                        .cornerRadius(12)
//////                }
//////            }
//////            .padding(.horizontal)
//////            
//////            // Save Button
//////            Button(action: {
//////                // Use the blindId passed to the view
//////                viewModel.createContact(blindId: blindId)
//////            }) {
//////                Label("Save", systemImage: "externaldrive.fill")
//////                    .frame(maxWidth: .infinity)
//////                    .padding()
//////                    .background(Color.red)
//////                    .foregroundColor(.white)
//////                    .cornerRadius(12)
//////                    .font(.headline)
//////            }
//////            .padding(.top, 15)
//////            
//////            Spacer()
//////        }
//////        .padding(.horizontal, 20)
//////        .background(AppColors.customBackground)
//////        .sheet(isPresented: $isShowingImagePicker) {
//////            ImagePicker(image: $selectedImage, sourceType: imageSource)
//////        }
//////    }
//////}
//////
//////// MARK: - Custom TextField Style
//////struct StyledTextField: TextFieldStyle {
//////    func _body(configuration: TextField<_Label>) -> some View {
//////        configuration
//////            .padding(12)
//////            .background(Color.white)
//////            .cornerRadius(10)
//////            .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//////            .padding(.horizontal)
//////    }
//////}
//////
//////
//////import SwiftUI
//////import UIKit
//////
//////struct AddPersonView: View {
//////    let blindId: Int
//////    @ObservedObject var contactViewModel: ContactViewModel   // 👈 shared VM
//////    @StateObject private var viewModel = AddContactViewModel()
//////    @Environment(\.dismiss) private var dismiss
//////    
//////    @State private var selectedImage: UIImage? = nil
//////    @State private var isShowingImagePicker = false
//////    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
//////    
//////    // ✅ Alert states
//////    @State private var showSuccessAlert = false
//////    @State private var showErrorAlert = false
//////    
//////    var body: some View {
//////        VStack(spacing: 20) {
//////            // Title
//////            Text("Add Person")
//////                .font(.title)
//////                .fontWeight(.bold)
//////                .foregroundColor(.blue)
//////                .padding(.top, 20)
//////            
//////            // Input Fields
//////            Group {
//////                TextField("Name", text: $viewModel.name)
//////                    .textFieldStyle(StyledTextField())
//////                
//////                TextField("Relation", text: $viewModel.relation)
//////                    .textFieldStyle(StyledTextField())
//////                
//////                TextField("Age", text: $viewModel.age)
//////                    .keyboardType(.numberPad)
//////                    .textFieldStyle(StyledTextField())
//////            }
//////            
//////            // Gender Buttons
//////            HStack(spacing: 15) {
//////                ForEach(["Male", "Female", "Other"], id: \.self) { option in
//////                    Button(action: { viewModel.gender = option }) {
//////                        Text(option)
//////                            .fontWeight(.medium)
//////                            .frame(width: 80, height: 40)
//////                            .background(viewModel.gender == option ? Color.blue : Color.gray.opacity(0.2))
//////                            .foregroundColor(viewModel.gender == option ? .white : .black)
//////                            .cornerRadius(10)
//////                    }
//////                }
//////            }
//////            .padding(.top, 5)
//////            
//////            // Show selected image preview
//////            if let image = selectedImage {
//////                Image(uiImage: image)
//////                    .resizable()
//////                    .scaledToFit()
//////                    .frame(height: 200)
//////                    .cornerRadius(12)
//////                    .padding(.horizontal)
//////            }
//////            
//////            // Image Buttons
//////            HStack(spacing: 15) {
//////                Button(action: {
//////                    imageSource = .photoLibrary
//////                    isShowingImagePicker = true
//////                }) {
//////                    Label("Pick Images", systemImage: "folder")
//////                        .frame(maxWidth: .infinity)
//////                        .padding()
//////                        .background(Color.blue)
//////                        .foregroundColor(.white)
//////                        .cornerRadius(12)
//////                }
//////                
//////                Button(action: {
//////                    imageSource = .camera
//////                    isShowingImagePicker = true
//////                }) {
//////                    Label("Take Photo", systemImage: "camera")
//////                        .frame(maxWidth: .infinity)
//////                        .padding()
//////                        .background(Color.blue)
//////                        .foregroundColor(.white)
//////                        .cornerRadius(12)
//////                }
//////            }
//////            .padding(.horizontal)
//////            
//////            // Save Button
//////            Button(action: {
//////                let request = ContactRequest(
//////                    name: viewModel.name,
//////                    relation: viewModel.relation,
//////                    age: viewModel.age,
//////                    gender: viewModel.gender,
//////                    blindId: blindId
//////                )
//////                
//////                contactViewModel.addContact(request)
//////                
//////                // ✅ Trigger alerts based on result
//////                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//////                    if contactViewModel.successMessage != nil {
//////                        showSuccessAlert = true
//////                    } else if contactViewModel.errorMessage != nil {
//////                        showErrorAlert = true
//////                    }
//////                }
//////            }) {
//////                Label("Save", systemImage: "externaldrive.fill")
//////                    .frame(maxWidth: .infinity)
//////                    .padding()
//////                    .background(Color.red)
//////                    .foregroundColor(.white)
//////                    .cornerRadius(12)
//////                    .font(.headline)
//////            }
//////            .padding(.top, 15)
//////            
//////            Spacer()
//////        }
//////        .padding(.horizontal, 20)
//////        .background(AppColors.customBackground)
//////        .sheet(isPresented: $isShowingImagePicker) {
//////            ImagePicker(image: $selectedImage, sourceType: imageSource)
//////        }
//////        // ✅ Success Alert
//////        .alert(isPresented: $showSuccessAlert) {
//////            Alert(
//////                title: Text("Success"),
//////                message: Text(contactViewModel.successMessage ?? "Saved"),
//////                dismissButton: .default(Text("OK")) {
//////                    contactViewModel.clearMessages()
//////                    dismiss() // 👈 auto dismiss view
//////                }
//////            )
//////        }
//////        // ✅ Error Alert
//////        .alert(isPresented: $showErrorAlert) {
//////            Alert(
//////                title: Text("Error"),
//////                message: Text(contactViewModel.errorMessage ?? "Something went wrong"),
//////                dismissButton: .default(Text("OK")) {
//////                    contactViewModel.clearMessages()
//////                }
//////            )
//////        }
//////    }
//////}
//////
//////// MARK: - Custom TextField Style
//////struct StyledTextField: TextFieldStyle {
//////    func _body(configuration: TextField<_Label>) -> some View {
//////        configuration
//////            .padding(12)
//////            .background(Color.white)
//////            .cornerRadius(10)
//////            .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//////            .padding(.horizontal)
//////    }
//////}
//// 
//////  MARK: updated again
////import SwiftUI
////import UIKit
////
////struct AddPersonView: View {
////    let blindId: Int
////    @ObservedObject var contactViewModel: ContactViewModel   // shared VM for the list
////    @StateObject private var viewModel = AddContactViewModel()
////    @Environment(\.dismiss) private var dismiss
////    
////    @State private var selectedImage: UIImage? = nil
////    @State private var isShowingImagePicker = false
////    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
////    
////    // ✅ Alert states
////    @State private var showSuccessAlert = false
////    @State private var showErrorAlert = false
////    
////    var body: some View {
////        VStack(spacing: 20) {
////            // Title
////            Text("Add Person")
////                .font(.title)
////                .fontWeight(.bold)
////                .foregroundColor(.blue)
////                .padding(.top, 20)
////            
////            // Input Fields
////            Group {
////                TextField("Name", text: $viewModel.name)
////                    .textFieldStyle(StyledTextField())
////                
////                TextField("Relation", text: $viewModel.relation)
////                    .textFieldStyle(StyledTextField())
////                
////                TextField("Age", text: $viewModel.age)
////                    .keyboardType(.numberPad)
////                    .textFieldStyle(StyledTextField())
////            }
////            
////            // Gender Buttons
////            HStack(spacing: 15) {
////                ForEach(["Male", "Female", "Other"], id: \.self) { option in
////                    Button(action: { viewModel.gender = option }) {
////                        Text(option)
////                            .fontWeight(.medium)
////                            .frame(width: 80, height: 40)
////                            .background(viewModel.gender == option ? Color.blue : Color.gray.opacity(0.2))
////                            .foregroundColor(viewModel.gender == option ? .white : .black)
////                            .cornerRadius(10)
////                    }
////                }
////            }
////            .padding(.top, 5)
////            
////            // Show selected images preview
////            ScrollView(.horizontal, showsIndicators: false) {
////                HStack {
////                    ForEach(Array(viewModel.images.enumerated()), id: \.offset) { index, img in
////                        Image(uiImage: img)
////                            .resizable()
////                            .scaledToFill()
////                            .frame(width: 100, height: 100)
////                            .cornerRadius(12)
////                            .clipped()
////                            .overlay(
////                                Button(action: { viewModel.removeImage(at: index) }) {
////                                    Image(systemName: "xmark.circle.fill")
////                                        .foregroundColor(.white)
////                                        .background(Color.black.opacity(0.6))
////                                        .clipShape(Circle())
////                                }
////                                .padding(5),
////                                alignment: .topTrailing
////                            )
////                    }
////                }
////                .padding(.horizontal)
////            }
////            
////            // Image Buttons
////            HStack(spacing: 15) {
////                Button(action: {
////                    imageSource = .photoLibrary
////                    isShowingImagePicker = true
////                }) {
////                    Label("Pick Images", systemImage: "folder")
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.blue)
////                        .foregroundColor(.white)
////                        .cornerRadius(12)
////                }
////                
////                Button(action: {
////                    imageSource = .camera
////                    isShowingImagePicker = true
////                }) {
////                    Label("Take Photo", systemImage: "camera")
////                        .frame(maxWidth: .infinity)
////                        .padding()
////                        .background(Color.blue)
////                        .foregroundColor(.white)
////                        .cornerRadius(12)
////                }
////            }
////            .padding(.horizontal)
////            
////            // Save Button
////            Button(action: {
////                viewModel.createContact(blindId: blindId)
////                
////                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
////                    if viewModel.successMessage != nil {
////                        showSuccessAlert = true
////                        // refresh list on success
////                        contactViewModel.loadContacts()
////                    } else if viewModel.errorMessage != nil {
////                        showErrorAlert = true
////                    }
////                }
////            }) {
////                Label("Save", systemImage: "externaldrive.fill")
////                    .frame(maxWidth: .infinity)
////                    .padding()
////                    .background(Color.red)
////                    .foregroundColor(.white)
////                    .cornerRadius(12)
////                    .font(.headline)
////            }
////            .padding(.top, 15)
////            
////            Spacer()
////        }
////        .padding(.horizontal, 20)
////        .background(AppColors.customBackground)
////        .sheet(isPresented: $isShowingImagePicker) {
////            ImagePicker(image: $selectedImage, sourceType: imageSource)
////        }
////        // whenever selectedImage changes, add to VM
////        .onChange(of: selectedImage) { newImage in
////            if let img = newImage {
////                viewModel.addImage(img)
////                selectedImage = nil // reset for multiple picks
////            }
////        }
////        // ✅ Success Alert
////        .alert(isPresented: $showSuccessAlert) {
////            Alert(
////                title: Text("Success"),
////                message: Text(viewModel.successMessage ?? "Saved"),
////                dismissButton: .default(Text("OK")) {
////                    viewModel.successMessage = nil
////                    dismiss() // close sheet
////                }
////            )
////        }
////        // ✅ Error Alert
////        .alert(isPresented: $showErrorAlert) {
////            Alert(
////                title: Text("Error"),
////                message: Text(viewModel.errorMessage ?? "Something went wrong"),
////                dismissButton: .default(Text("OK")) {
////                    viewModel.errorMessage = nil
////                }
////            )
////        }
////    }
////}
////
////// MARK: - Custom TextField Style
////struct StyledTextField: TextFieldStyle {
////    func _body(configuration: TextField<_Label>) -> some View {
////        configuration
////            .padding(12)
////            .background(Color.white)
////            .cornerRadius(10)
////            .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
////            .padding(.horizontal)
////    }
////}
////
//import SwiftUI
//
//struct AddPersonView: View {
//    @StateObject var viewModel = AddContactViewModel()
//    @ObservedObject var contactViewModel: ContactViewModel
//    let blindId: Int
//
//    @State private var selectedImage: UIImage? = nil
//    @State private var isShowingImagePicker = false
//    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
//
//    @State private var showSuccessAlert = false
//    @State private var showErrorAlert = false
//
//    var body: some View {
//        VStack(spacing: 20) {
//            header
//            inputFields
//            genderButtons
//            SelectedImagesView(images: viewModel.images) { index in
//                viewModel.removeImage(at: index)
//            }
//            imageButtons
//            saveButton
//            Spacer()
//        }
//        .padding(.horizontal, 20)
//        .background(AppColors.customBackground)
//        .sheet(isPresented: $isShowingImagePicker) {
//            ImagePicker(image: $selectedImage, sourceType: imageSource)
//        }
//        .onChange(of: selectedImage) { newImage in
//            if let img = newImage {
//                viewModel.addImage(img)
//                selectedImage = nil
//            }
//        }
//        .alert(isPresented: $showSuccessAlert) { successAlert }
//        .alert(isPresented: $showErrorAlert) { errorAlert }
//    }
//}
//
//// MARK: - Subviews
//
//private extension AddPersonView {
//    var header: some View {
//        Text("Add Person")
//            .font(.title)
//            .fontWeight(.bold)
//            .foregroundColor(.blue)
//            .padding(.top, 20)
//    }
//
//    var inputFields: some View {
//        Group {
//            TextField("Name", text: $viewModel.name)
//                .textFieldStyle(StyledTextField())
//            TextField("Relation", text: $viewModel.relation)
//                .textFieldStyle(StyledTextField())
//            TextField("Age", text: $viewModel.age)
//                .keyboardType(.numberPad)
//                .textFieldStyle(StyledTextField())
//        }
//    }
//
//    var genderButtons: some View {
//        HStack(spacing: 15) {
//            ForEach(["Male", "Female", "Other"], id: \.self) { option in
//                Button { viewModel.gender = option } label: {
//                    Text(option)
//                        .fontWeight(.medium)
//                        .frame(width: 80, height: 40)
//                        .background(viewModel.gender == option ? Color.blue : Color.gray.opacity(0.2))
//                        .foregroundColor(viewModel.gender == option ? .white : .black)
//                        .cornerRadius(10)
//                }
//            }
//        }
//        .padding(.top, 5)
//    }
//
//    var imageButtons: some View {
//        HStack(spacing: 20) {
//            Button(action: {
//                imageSource = .photoLibrary
//                isShowingImagePicker = true
//            }) {
//                Label("Pick Photo", systemImage: "photo")
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.blue)
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//            }
//
//            Button(action: {
//                imageSource = .camera
//                isShowingImagePicker = true
//            }) {
//                Label("Take Photo", systemImage: "camera")
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.green)
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//            }
//        }
//    }
//
//    var saveButton: some View {
//        Button(action: saveContact) {
//            Label("Save", systemImage: "externaldrive.fill")
//                .frame(maxWidth: .infinity)
//                .padding()
//                .background(Color.red)
//                .foregroundColor(.white)
//                .cornerRadius(12)
//                .font(.headline)
//        }
//        .padding(.top, 15)
//    }
//
//    var successAlert: Alert {
//        Alert(
//            title: Text("Success"),
//            message: Text(viewModel.successMessage ?? "Person added successfully."),
//            dismissButton: .default(Text("OK")) {
//                viewModel.clearMessages()
//            }
//        )
//    }
//
//    var errorAlert: Alert {
//        Alert(
//            title: Text("Error"),
//            message: Text(viewModel.errorMessage ?? "An error occurred."),
//            dismissButton: .default(Text("OK")) {
//                viewModel.clearMessages()
//            }
//        )
//    }
//
//    func saveContact() {
//        viewModel.createContact(blindId: blindId)
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//            if viewModel.successMessage != nil {
//                showSuccessAlert = true
//                contactViewModel.loadContacts()
//            } else if viewModel.errorMessage != nil {
//                showErrorAlert = true
//            }
//        }
//    }
//}
//
//// MARK: - Subview for Selected Images
//
//struct SelectedImagesView: View {
//    let images: [UIImage]
//    let onRemove: (Int) -> Void
//
//    var body: some View {
//        ScrollView(.horizontal, showsIndicators: false) {
//            HStack {
//                ForEach(Array(images.enumerated()), id: \.offset) { index, img in
//                    Image(uiImage: img)
//                        .resizable()
//                        .scaledToFill()
//                        .frame(width: 100, height: 100)
//                        .cornerRadius(12)
//                        .clipped()
//                        .overlay(
//                            Button(action: { onRemove(index) }) {
//                                Image(systemName: "xmark.circle.fill")
//                                    .foregroundColor(.white)
//                                    .background(Color.black.opacity(0.6))
//                                    .clipShape(Circle())
//                            }
//                            .padding(5),
//                            alignment: .topTrailing
//                        )
//                }
//            }
//            .padding(.horizontal)
//        }
//    }
//}
//
//// MARK: - Preview
//
//struct AddPersonView_Previews: PreviewProvider {
//    static var previews: some View {
//        AddPersonView(contactViewModel: ContactViewModel(), blindId: 1)
//    }
//}
