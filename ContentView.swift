
import SwiftUI
import UIKit

struct ContentView: View {
    @State private var running = false
    @State private var position = CGPoint(x: 180, y: 300)
    @State private var velocity = CGVector(dx: 3, dy: 2)
    @State private var speed: Double = 1
    @State private var icon = "app.fill"
    @State private var timer: Timer?

    private let iconNames = [
        "app.fill",
        "gamecontroller.fill",
        "music.note",
        "bolt.fill",
        "globe",
        "star.fill"
    ]

    var body: some View {
        GeometryReader { geo in
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.04, green: 0.06, blue: 0.14),
                        Color(red: 0.12, green: 0.08, blue: 0.25)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 25) {
                    HStack {
                        Image(systemName: "sparkles")

                        Text("SamOverlay")
                            .font(.title2.bold())

                        Spacer()

                        Circle()
                            .fill(running ? .green : .gray)
                            .frame(width: 9, height: 9)
                    }
                    .foregroundStyle(.white)

                    Spacer()

                    Text("DVD MODE")
                        .font(.system(size: 12, weight: .bold))
                        .tracking(4)
                        .foregroundStyle(.white.opacity(0.5))

                    Spacer()

                    VStack(spacing: 12) {
                        Text("Иконка")
                            .foregroundStyle(.white.opacity(0.7))

                        HStack(spacing: 18) {
                            ForEach(iconNames, id: \.self) { name in
                                Button {
                                    icon = name
                                } label: {
                                    Image(systemName: name)
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                        .frame(width: 42, height: 42)
                                        .background(
                                            icon == name
                                            ? Color.blue.opacity(0.8)
                                            : Color.white.opacity(0.1)
                                        )
                                        .clipShape(
                                            RoundedRectangle(cornerRadius: 12)
                                        )
                                }
                            }
                        }
                    }

                    VStack(spacing: 12) {
                        HStack {
                            Text("Скорость")

                            Spacer()

                            Text("\(speed, specifier: "%.1f")x")
                        }
                        .foregroundStyle(.white)

                        Slider(value: $speed, in: 0.5...3)
                            .tint(.blue)
                    }

                    Button {
                        running.toggle()

                        if running {
                            startAnimation()
                        } else {
                            stopAnimation()
                        }
                    } label: {
                        HStack {
                            Image(systemName: running ? "stop.fill" : "play.fill")

                            Text(
                                running
                                ? "Остановить"
                                : "Запустить DVD"
                            )
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(running ? Color.red : Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                    }

                    Text("SamOverlay • iOS Prototype")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.4))
                }
                .padding(24)

                Image(systemName: icon)
                    .font(.system(size: 65, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 110, height: 110)
                    .background(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 28))
                    .shadow(color: .blue.opacity(0.6), radius: 25)
                    .position(position)
                    .allowsHitTesting(false)
                    .opacity(running ? 1 : 0)
                    .onAppear {
                        position = CGPoint(
                            x: geo.size.width / 2,
                            y: geo.size.height / 2
                        )
                    }
            }
        }
        .preferredColorScheme(.dark)
        .onDisappear {
            stopAnimation()
        }
    }

    private func startAnimation() {
        stopAnimation()

        timer = Timer.scheduledTimer(
            withTimeInterval: 1.0 / 60.0,
            repeats: true
        ) { _ in
            moveIcon()
        }
    }

    private func stopAnimation() {
        timer?.invalidate()
        timer = nil
    }

    private func moveIcon() {
        guard let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first else {
                return
            }

        let bounds = scene.screen.bounds

        let width = bounds.width
        let height = bounds.height

        let margin: CGFloat = 65

        var x = position.x + velocity.dx * speed
        var y = position.y + velocity.dy * speed

        if x < margin || x > width - margin {
            velocity.dx *= -1
            x = min(max(x, margin), width - margin)
        }

        if y < margin || y > height - margin {
            velocity.dy *= -1
            y = min(max(y, margin), height - margin)
        }

        position = CGPoint(x: x, y: y)
    }
}

// MARK: - Application Entry Point

@main
struct SamOverlayApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
