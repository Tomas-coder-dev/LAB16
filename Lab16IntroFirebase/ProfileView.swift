import SwiftUI
import FirebaseAuth

struct ProfileView: View {
    @State private var userProfile: UserProfile?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Profile")
                .font(.title)
                .bold()
            if let user = userProfile {
                Text("Email: \(user.email)")
                Text("UID: \(user.uid)")
                Text("Creado: \(user.creationDate)")
            } else {
                Text("No user info available.")
            }
            Spacer()
        }
        .padding()
        .onAppear(perform: loadUserProfile)
    }

    func loadUserProfile() {
        if let user = Auth.auth().currentUser {
            let date = user.metadata.creationDate?.description ?? "-"
            userProfile = UserProfile(email: user.email ?? "-", uid: user.uid, creationDate: date)
        }
    }
}
