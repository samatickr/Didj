
import SwiftUI
import WidgetKit

@main
struct SamOverlayApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.05, blue: 0.13),
                    Color(red: 0.13, green: 0.08, blue: 0.25)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {
                Image(systemName: "opticaldisc.fill")
                    .font(.system(size: 75))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.cyan, .blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: .blue.opacity(0.5), radius: 25)

                Text("TERMINUS")
                    .font(.system(size: 30, weight: .black))
                    .tracking(5)
                    .foregroundStyle(.white)

                Text("DVD WIDGET")
                    .font(.caption.bold())
                    .tracking(4)
                    .foregroundStyle(.white.opacity(0.5))

                Text("Твой DVD-логотип теперь может находиться на домашнем экране.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.horizontal, 25)

                VStack(spacing: 8) {
                    Label(
                        "Открой галерею виджетов",
                        systemImage: "plus.square"
                    )

                    Text("Зажми пустое место на рабочем столе → Изменить → Добавить виджет → Terminus")
                        .font(.caption)
                        .multilineTextAlignment(.center)
                }
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(.white.opacity(0.09))
                .clipShape(RoundedRectangle(cornerRadius: 18))
            }
            .padding(25)
        }
        .preferredColorScheme(.dark)
    }
}
