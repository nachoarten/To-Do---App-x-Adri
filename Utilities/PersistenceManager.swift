import Foundation

final class PersistenceManager {
    static let shared = PersistenceManager()
    private let storageKey = "todo_items_v1"
    private let userDefaults: UserDefaults

    private init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func loadTodos() -> [TodoItem] {
        guard let data = userDefaults.data(forKey: storageKey) else {
            return []
        }
        do {
            return try JSONDecoder().decode([TodoItem].self, from: data)
        } catch {
            return []
        }
    }

    func saveTodos(_ items: [TodoItem]) {
        do {
            let data = try JSONEncoder().encode(items)
            userDefaults.set(data, forKey: storageKey)
        } catch {
            // Ignore errors to keep UX simple.
        }
    }
}
