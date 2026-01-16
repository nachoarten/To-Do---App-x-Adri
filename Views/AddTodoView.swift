import SwiftUI

struct AddTodoView: View {
    let title: String
    let initialText: String
    let onSave: (String) -> Void

    @Environment(\.dismiss) private var dismiss
    @FocusState private var isFocused: Bool
    @State private var text: String

    init(title: String, initialText: String = "", onSave: @escaping (String) -> Void) {
        self.title = title
        self.initialText = initialText
        self.onSave = onSave
        _text = State(initialValue: initialText)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text(title)
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)

            VStack(spacing: 8) {
                TextField("Escribe tu tarea", text: $text)
                    .font(.system(size: 17, weight: .regular, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                    .padding(.vertical, 8)
                    .focused($isFocused)

                Rectangle()
                    .fill(AppTheme.accent.opacity(isFocused ? 0.9 : 0.4))
                    .frame(height: 2)
                    .animation(.spring(response: 0.3, dampingFraction: 0.75), value: isFocused)
            }

            HStack(spacing: 16) {
                Button("Cancelar") {
                    dismiss()
                }
                .foregroundColor(AppTheme.textSecondary)

                Button("Guardar") {
                    onSave(text)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(AppTheme.accent)
                .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .padding(24)
        .background(AppTheme.background)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                isFocused = true
            }
        }
    }
}

struct AddTodoView_Previews: PreviewProvider {
    static var previews: some View {
        AddTodoView(title: "Nueva tarea") { _ in }
            .preferredColorScheme(.light)
    }
}
