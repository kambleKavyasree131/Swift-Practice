import Foundation

struct User: Codable,Identifiable,Equatable {
    let id: Int
    var name: String
    var active:Bool
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        active = try container.decodeIfPresent(Bool.self, forKey: .active) ?? true
    }
}


struct UserPayload: Encodable {
    let name: String
    let active: Bool
}
