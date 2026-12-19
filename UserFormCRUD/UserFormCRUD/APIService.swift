
import Foundation

enum APIError: Error, LocalizedError {
    case invalidResponse
    case httpError(Int)
    var errorDescription: String? {
        switch self {
        case .invalidResponse: return "Invalid response from server"
        case .httpError(let code): return "Server error: \(code)"
        }
    }
}

final class APIService {
    private let baseURL = URL(string: "https://jsonplaceholder.typicode.com/users")!

    private func send<T: Decodable>(_ request: URLRequest, decode: T.Type) async throws -> T {
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            throw APIError.httpError(http.statusCode)
        }
        return try JSONDecoder().decode(T.self, from: data)
    }

    func fetchUsers() async throws -> [User] {
        var request = URLRequest(url: baseURL)
        request.httpMethod = "GET"
        let users = try await send(request, decode: [User].self)
        return users
    }

    func createUser(name: String, active: Bool) async throws -> User {
        var request = URLRequest(url: baseURL)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(
            UserPayload(name: name, active: active)
        )
        return try await send(request, decode: User.self)
    }

    func updateUser(id: Int, name: String, active: Bool) async throws -> User {
        let url = baseURL.appendingPathComponent(String(id))
        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(
            UserPayload(name: name, active: active)
        )
        return try await send(request, decode: User.self)
    }

    func deleteUser(id: Int) async throws {
        let url = baseURL.appendingPathComponent(String(id))
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        let (_, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            throw APIError.httpError(http.statusCode)
        }
    }
}
