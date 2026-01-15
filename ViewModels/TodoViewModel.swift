import Foundation

final class TodoViewModel: ObservableObject {
    @Published private(set) var items: [TodoItem] = []
    @Published var draftTitle: String = ""

    private let persistence: PersistenceManager

    init(persistence: PersistenceManager = .shared) {
        self.persistence = persistence
        self.items = persistence.loadTodos()
        normalizeOrder()
    }

    func addTodo() {
        let trimmed = draftTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let newItem = TodoItem(title: trimmed)
        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
            items.insert(newItem, at: 0)
        }
        draftTitle = ""
        persist()
    }

    func toggleCompletion(for item: TodoItem) {
        guard let index = items.firstIndex(of: item) else { return }
        items[index].isCompleted.toggle()
        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
            normalizeOrder()
        }
        persist()
    }

    func delete(at offsets: IndexSet) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
            items.remove(atOffsets: offsets)
        }
        persist()
    }

    func update(item: TodoItem, with title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, let index = items.firstIndex(of: item) else { return }
        items[index].title = trimmed
        persist()
    }

    func delete(item: TodoItem) {
        guard let index = items.firstIndex(of: item) else { return }
        withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
            items.remove(at: index)
        }
        persist()
    }

    private func persist() {
        persistence.saveTodos(items)
    }

    private func normalizeOrder() {
        items.sort { lhs, rhs in
            if lhs.isCompleted == rhs.isCompleted {
                return lhs.createdAt > rhs.createdAt
            }
            return !lhs.isCompleted && rhs.isCompleted
        }
    }
}
