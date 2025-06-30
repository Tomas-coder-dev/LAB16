import SwiftUI

struct RestAPIView: View {
    @State private var apiUsers: [APIUser] = []

    var body: some View {
        VStack(alignment: .leading) {
            Text("REST API Users")
                .font(.title)
                .bold()
            List(apiUsers, id: \.id) { user in
                VStack(alignment: .leading) {
                    Text("Name: \(user.name)")
                    Text("Username: \(user.username)")
                    Text("Email: \(user.email)")
                }
            }
            .listStyle(PlainListStyle())
        }
        .onAppear(perform: fetchAPIUsers)
    }

    func fetchAPIUsers() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else { return }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            if let data = data {
                if let users = try? JSONDecoder().decode([APIUser].self, from: data) {
                    DispatchQueue.main.async {
                        self.apiUsers = users
                    }
                }
            }
        }.resume()
    }
}
