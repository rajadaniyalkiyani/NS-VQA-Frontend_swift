import SwiftUI
//
////struct CardView: View {
////    var iconName: String
////    var title: String
////    var name: String
////    var age: String
////    var gender: String
////    
////    var body: some View {
////        HStack {
////            // Icon
////            Image(systemName: iconName)
////                .resizable()
////                .frame(width: 50, height: 50)
////                .padding()
////                .background(Color.white)
////                .clipShape(Circle())
////                .shadow(radius: 4)
////            
////            // Text information
////            VStack(alignment: .leading, spacing: 4) {
////                Text(title)
////                    .font(.headline)
////                    .foregroundColor(.blue)
////                Text(name)
////                Text(age)
////                Text(gender)
////            }
////            .padding(.leading, 8)
////        }
////        .padding()
////        .background(Color.white)
////        .cornerRadius(12)
////        .shadow(radius: 4)
////        .frame(maxWidth: .infinity)
////    }
////}
//
//struct CardView: View {
//    var body: some View {
        
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Imran Raza")
//                    .bold()
//                Text("ID:total amazing")
//                Text("Relation:this is the end")
//                Text("")
//            }
//            .padding()
////            .foregroundColor(Color.green)
//
//            Spacer()
//
//            Image("image")
//                .resizable()
//                .aspectRatio(contentMode: .fit)
//                .shadow(color: Color.gray, radius: 10)
//                .padding()
//                .cornerRadius(30)
//        }
//        .frame(maxWidth: .infinity)
//        .background(Color.yellow)
//        .cornerRadius(30)
//        .shadow(radius: 4, x: 0, y: 5)
//        .padding(1)
//        
//    }
//}

struct Home: View {
//    @State private var text:String = ""
    var body: some View {
        NavigationView{
//            VStack {
//                HStack{
//                    Image(systemName: "Search.fill") // your icon
//                        .foregroundColor(.black)
//                        .padding(4)
//                    TextField("Search here", text: $text)
//                        .padding(8)
//                        
//                }
//                .background(Color(.systemGray6))
//                .cornerRadius(14)
//                .padding(.horizontal)
//                .shadow(radius: 15)
//                VStack {
////                    HStack(spacing: 16) {
////                                // First Card: Assistant
////                                CardView(
////                                    iconName: "eye", // Use your appropriate icon
////                                    title: "Assistant",
////                                    name: "Ali Khan",
////                                    age: "30 yrs",
////                                    gender: "Male"
////                                )
////                                // Second Card: Blind
////                                CardView(
////                                    iconName: "eye.slash", // Use your appropriate icon
////                                    title: "Blind",
////                                    name: "Ahmed Raza",
////                                    age: "22 yrs",
////                                    gender: "Male"
////                                )
////                            }
////                            .padding()
////                            .background(Color(.systemGray6))
//                    ScrollView {
//                        
//                        VStack{
//                            Text("Contacts")
//                                .bold()
//                                .foregroundColor(Color.white)
//                            ForEach(0..<9){ _ in CardView()
//                                
//                            }
//                            .padding()
//                            .cornerRadius(30)
//                        }
//                        //                    .navigationTitle("Home Page")
//                        //                    .navigationBarTitleDisplayMode(.inline)
//                        //                    .foregroundColor(.black)
//                        //                    .background(Color.cyan)
//                        //                    .cornerRadius(30)
//                    }
//                    .frame(width: 380,height: 210 )
//                    .background(Color.black)
//                    .cornerRadius(20)
//                }
//                Spacer()
//                HStack{
////                    NavigationLink(
////                        destination: ){
//                            VStack{
//                                Image(systemName:"house.fill")
//                                Text("Home")
//                            }
////                        }
//                    Spacer()
//                    
//                    NavigationLink(
//                        destination: addblinddata()){
//                            VStack{
//                                Image(systemName:"eye.slash")
//                                Text("Add Blind Info")
//                            }
//                        }
//                    
//                    Spacer()
//                    
//                    NavigationLink(
//                        destination: AddPerson()){
//                            VStack{
//                                Image(systemName:"person.fill.badge.plus")
//                                Text("Add Persons")
//                            }
//                        }
//                    Spacer()
//                    
//                    NavigationLink(
//                        destination: Settingview()){
//                            VStack{
//                                Image(systemName:"gearshape.fill")
//                                Text("setting")
//                            }
//                        }
//                }
//                .padding(2)
//                    
//                    
//                
            }
            .padding(8)
            .navigationTitle("Home Page")
            .navigationBarTitleDisplayMode(.inline)
            .foregroundColor(.black)
            .background(AppColors.customBackground)
            .cornerRadius(30)
//            
//        }
    }
}
//

#Preview {
    Home()
}
