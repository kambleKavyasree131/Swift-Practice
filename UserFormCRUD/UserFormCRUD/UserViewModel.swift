import Foundation
import Combine

@MainActor
final class UserViewModel: ObservableObject {
    @Published private(set) var users: [User] = []
    @Published var name = ""
    @Published var isActive = true
    @Published var selectedUserID: Int?
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published var statusMessage: String?
    private let api = APIService()
    
    var isEditing: Bool {
        selectedUserID != nil
    }
    
    func loadUser() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            users=try await api.fetchUsers()
            statusMessage = "Loaded \(users.count) users."
        }catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func saveUser() async {
        let value = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else {
            return
        }
        if let id = selectedUserID {
            // Existing record: call PUT
        }else {
            // New record: call POST
        }
    }
    
    func select(_ user: User) {
        selectedUserID = user.id
        name = user.name
        isActive = user.active
    }
    func deleteUser(_ user: User) async {
        try? await api.deleteUser(id: user.id)
        users.removeAll { $0.id == user.id }
    }
    func clearForm() {
        selectedUserID = nil
        name = ""
        isActive = true
    }
}


