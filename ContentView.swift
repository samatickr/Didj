
import SwiftUI
import Foundation
import Darwin

struct TestResult: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let success: Bool
}

struct ContentView: View {
    @State private var results: [TestResult] = []
    @State private var scanning = false
    @State private var finished = false

    private var confirmedEscape: Bool {
        results.contains {
            $0.name == "External access" && $0.success
        }
    }

    var body: some View {
        ZStack {
            Color(red: 0.025, green: 0.035, blue: 0.08)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header

                    statusPanel

                    Button(action: runScan) {
                        HStack {
                            Image(systemName: "scope")
                            Text(scanning ? "SCANNING..." : "START SCAN")
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.gradient)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .disabled(scanning)

                    Text("DIAGNOSTICS")
                        .font(.caption.bold())
                        .tracking(3)
                        .foregroundStyle(.cyan)

                    ForEach(results) { result in
                        resultRow(result)
                    }

                    if finished {
                        Text("Scan completed. No exploit was executed.")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.5))
                    }

                    Text("TERMINUS SECURITY RESEARCH 1.0")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.3))
                        .frame(maxWidth: .infinity)
                        .padding(.top, 20)
                }
                .padding(22)
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "terminal.fill")
                    .foregroundStyle(.cyan)

                Text("TERMINUS")
                    .font(.system(size: 25, weight: .black))
                    .tracking(4)

                Spacer()

                Circle()
                    .fill(.green)
                    .frame(width: 8, height: 8)
            }

            Text("SANDBOX RESEARCH")
                .font(.caption.bold())
                .tracking(3)
                .foregroundStyle(.white.opacity(0.45))
        }
        .foregroundStyle(.white)
    }

    private var statusPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("SECURITY STATUS")
                .font(.caption.bold())
                .tracking(2)
                .foregroundStyle(.white.opacity(0.5))

            Text(
                confirmedEscape
                ? "SANDBOX BYPASSED"
                : finished
                    ? "BYPASS UNCONFIRMED"
                    : "SANDBOX UNKNOWN"
            )
            .font(.system(size: 23, weight: .black))
            .foregroundStyle(
                confirmedEscape ? .green : .orange
            )

            Text(
                confirmedEscape
                ? "External access confirmed."
                : "No verified sandbox escape."
            )
            .font(.caption)
            .foregroundStyle(.white.opacity(0.55))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(.white.opacity(0.1))
        }
    }

    private func resultRow(_ result: TestResult) -> some View {
        HStack(spacing: 12) {
            Image(systemName:
                result.success
                ? "checkmark.circle.fill"
                : "xmark.circle.fill"
            )
            .foregroundStyle(result.success ? .green : .red)

            VStack(alignment: .leading, spacing: 4) {
                Text(result.name)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white)

                Text(result.detail)
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.5))
            }

            Spacer()
        }
        .padding(14)
        .background(.white.opacity(0.045))
        .clipShape(RoundedRectangle(cornerRadius: 13))
    }

    private func addResult(
        _ name: String,
        _ detail: String,
        _ success: Bool
    ) {
        results.append(
            TestResult(
                name: name,
                detail: detail,
                success: success
            )
        )
    }

    private func runScan() {
        guard !scanning else { return }

        scanning = true
        finished = false
        results.removeAll()

        DispatchQueue.global(qos: .userInitiated).async {
            let home = NSHomeDirectory()

            let containerExists = FileManager.default.fileExists(
                atPath: home
            )

            let ownFile = home + "/terminus_test.txt"

            let ownWrite = "Terminus diagnostic".write(
                toFile: ownFile,
                atomically: true,
                encoding: .utf8
            )

            let ownRead = (
                try? String(contentsOfFile: ownFile, encoding: .utf8)
            ) != nil

            let temp = NSTemporaryDirectory()

            let tempWrite = (
                try? "Terminus".write(
                    toFile: temp + "terminus_test.txt",
                    atomically: true,
                    encoding: .utf8
                )
            ) != nil

            let systemPath = "/private/var/db"

            let systemAccess = FileManager.default.isReadableFile(
                atPath: systemPath
            )

            let externalPath = "/private/var/mobile/Containers/Bundle/Application"

            let externalAccess = FileManager.default.isReadableFile(
                atPath: externalPath
            )

            DispatchQueue.main.async {
                addResult(
                    "Own container",
                    "Application container exists: \(containerExists)",
                    containerExists
                )

                addResult(
                    "Own file write/read",
                    "Write: \(ownWrite), Read: \(ownRead)",
                    ownWrite && ownRead
                )

                addResult(
                    "Temporary directory",
                    "Writable: \(tempWrite)",
                    tempWrite
                )

                addResult(
                    "System directory",
                    "Readable: \(systemAccess)",
                    systemAccess
                )

                addResult(
                    "External access",
                    "Protected directory readable: \(externalAccess)",
                    externalAccess
                )

                addResult(
                    "Kernel privileges",
                    "Not determined by filesystem checks",
                    false
                )

                scanning = false
                finished = true
            }
        }
    }
}

@main
struct TerminusApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
