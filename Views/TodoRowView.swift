import SwiftUI

struct TodoRowView: View {
    let item: TodoItem
    let onToggle: () -> Void
    let onEdit: () -> Void

    var body: some View {
        Button(action: onEdit) {
            HStack(spacing: 14) {
                Button(action: onToggle) {
                    ZStack {
                        Circle()
                            .strokeBorder(AppTheme.accent.opacity(item.isCompleted ? 0.35 : 1), lineWidth: 2)
                            .frame(width: 22, height: 22)
                        if item.isCompleted {
                            Circle()
                                .fill(AppTheme.accent)
                                .frame(width: 12, height: 12)
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                }
                .buttonStyle(.plain)
                .accessibilityLabel(item.isCompleted ? "Marcar como pendiente" : "Marcar como completada")

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.system(size: 17, weight: .semibold, design: .rounded))
                        .foregroundColor(item.isCompleted ? AppTheme.completed : AppTheme.textPrimary)
                        .strikethrough(item.isCompleted, color: AppTheme.completed.opacity(0.6))
                    Text(item.createdAt, style: .date)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(AppTheme.textSecondary)
                }
                Spacer(minLength: 0)
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(AppTheme.surface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(AppTheme.accent.opacity(0.08), lineWidth: 1)
            )
            .overlay(alignment: .bottom) {
                LinearGradient(
                    colors: [AppTheme.separatorStart.opacity(0.35), AppTheme.separatorEnd],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .frame(height: 1)
                .padding(.horizontal, 18)
                .offset(y: 8)
            }
        }
        .buttonStyle(.plain)
    }
}

struct TodoRowView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 16) {
            TodoRowView(item: TodoItem(title: "Organizar ideas para la app", isCompleted: false)) {}
                .padding(.horizontal)
            TodoRowView(item: TodoItem(title: "Probar animaciones", isCompleted: true)) {}
                .padding(.horizontal)
        }
        .padding()
        .background(AppTheme.background)
        .preferredColorScheme(.light)
    }
}
