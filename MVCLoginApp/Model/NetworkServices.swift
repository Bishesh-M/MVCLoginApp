import Foundation

class NetworkServices {

    static let shared = NetworkServices()

    private init() {}

    func login(user: User) -> Bool {
        return user.username == "admin" &&
               user.password == "1234"
    }
}
