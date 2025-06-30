import SwiftUI
import FirebaseAuth

enum MainTab {
    case tasks, profile, restapi
}

struct ContentView: View {
    @State private var isSignedIn = Auth.auth().currentUser != nil
    @State private var selectedTab: MainTab = .tasks

    var body: some View {
        if isSignedIn {
            MainView(isSignedIn: $isSignedIn, selectedTab: $selectedTab)
        } else {
            AuthView(isSignedIn: $isSignedIn)
        }
    }
}

struct MainView: View {
    @Binding var isSignedIn: Bool
    @Binding var selectedTab: MainTab

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                Text("Tasks")
                    .font(.title2)
                    .bold()
                Spacer()
                Button("Home") {
                    selectedTab = .tasks
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 8)
                .background(Color.gray.opacity(0.15))
                .foregroundColor(.black)
                .cornerRadius(6)

                Button("RestAPI") {
                    selectedTab = .restapi
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 8)
                .background(Color.green.opacity(0.15))
                .foregroundColor(.green)
                .cornerRadius(6)

                Button("Profile") {
                    selectedTab = .profile
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 8)
                .background(Color.blue.opacity(0.15))
                .foregroundColor(.blue)
                .cornerRadius(6)

                Button("Sign Out") {
                    do {
                        try Auth.auth().signOut()
                        isSignedIn = false
                    } catch { }
                }
                .foregroundColor(.red)
                .padding(.vertical, 4)
                .padding(.horizontal, 8)
            }
            .padding([.top, .horizontal], 12)

            Group {
                switch selectedTab {
                case .profile:
                    ProfileView()
                case .restapi:
                    RestAPIView()
                case .tasks:
                    TaskListView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            Spacer(minLength: 0)
        }
    }
}
