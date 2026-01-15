import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TodoViewModel()
    @State private var editingItem: TodoItem?
    @State private var isAddButtonPressed = false

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            VStack(spacing: 12) {
                header
                if viewModel.items.isEmpty {
                    emptyState
                } else {
                    todoList
                }
            }
            .padding(.top, 12)
        }
        .safeAreaInset(edge: .bottom) {
            addBar
        }
        .sheet(item: $editingItem) { item in
            AddTodoView(title: "Editar tarea", initialText: item.title) { newTitle in
                viewModel.update(item: item, with: newTitle)
            }
        }
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("Mis Tareas")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)

            HStack(spacing: 6) {
                Circle()
                    .fill(AppTheme.accent.opacity(0.6))
                    .frame(width: 4, height: 4)
                Rectangle()
                    .fill(AppTheme.accent.opacity(0.3))
                    .frame(width: 36, height: 1)
                Circle()
                    .fill(AppTheme.accent.opacity(0.35))
                    .frame(width: 3, height: 3)
            }
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 4)
    }

    private var todoList: some View {
        List {
            ForEach(viewModel.items) { item in
                TodoRowView(
                    item: item,
                    onToggle: { viewModel.toggleCompletion(for: item) },
                    onEdit: { editingItem = item }
                )
                .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 10))
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    Button(role: .destructive) {
                        viewModel.delete(item: item)
                    } label: {
                        Label("Eliminar", systemImage: "trash")
                    }
                }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .animation(.spring(response: 0.35, dampingFraction: 0.85), value: viewModel.items)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 34, weight: .light))
                .foregroundColor(AppTheme.accent.opacity(0.7))
                .padding(.bottom, 4)
            Text("Tu lista está tranquila.")
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
            Text("Agrega una tarea para empezar.")
                .font(.system(size: 14, weight: .regular, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 32)
    }

    private var addBar: some View {
        HStack(spacing: 12) {
            TextField("Nueva tarea", text: $viewModel.draftTitle)
                .textFieldStyle(.plain)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
                .padding(.vertical, 12)
                .padding(.horizontal, 16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(AppTheme.surface)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .strokeBorder(AppTheme.accent.opacity(0.2), lineWidth: 1)
                )
                .submitLabel(.done)
                .onSubmit {
                    viewModel.addTodo()
                }

            Button {
                isAddButtonPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
                    isAddButtonPressed = false
                }
                viewModel.addTodo()
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(AppTheme.surface)
                    .frame(width: 42, height: 42)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(AppTheme.accent)
                    )
            }
            .scaleEffect(isAddButtonPressed ? 1.06 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.65), value: isAddButtonPressed)
            .accessibilityLabel("Agregar tarea")
        }
        .padding(.horizontal, 22)
        .padding(.top, 10)
        .padding(.bottom, 16)
        .background(
            AppTheme.background
                .shadow(color: AppTheme.textPrimary.opacity(0.06), radius: 12, y: -4)
        )
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .preferredColorScheme(.light)
    }
}
