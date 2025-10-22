//
//  AddContactView.swift
//  VQAapplication
//
//  Created by Macbook Pro on 02/10/2025.
//


//import SwiftUI

//struct AddContactView: View {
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
//private extension AddContactView {
//    var header: some View {
//        Text("Add Contact")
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
//            message: Text(viewModel.successMessage ?? "Contact added successfully."),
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
//struct AddContactView_Previews: PreviewProvider {
//    static var previews: some View {
//        AddContactView(contactViewModel: ContactViewModel(), blindId: 1)
//    }
//}
