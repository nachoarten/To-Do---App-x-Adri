import Foundation

final class PersistenceManager {
    static let shared = PersistenceManager()
    private let storageKey = "todo_items_v2"
    private let userDefaults: UserDefaults

    private init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func loadTodos() -> [TodoItem] {
        guard let data = userDefaults.data(forKey: storageKey) else {
            return []
        }
        return (try? JSONDecoder().decode([TodoItem].self, from: data)) ?? []
    }

    func saveTodos(_ items: [TodoItem]) {
        guard let data = try? JSONEncoder().encode(items) else { return }
        userDefaults.set(data, forKey: storageKey)
    }
}
