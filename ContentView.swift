import SwiftUI

struct ContentView: View {
    @State private var display = "0"
    @State private var showingDemoFiles = false
    @State private var input = ""

    private let buttons: [[String]] = [
        ["AC", "±", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "−"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                if showingDemoFiles {
                    documentsView
                } else {
                    calculatorView
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(showingDemoFiles ? "Calculator" : "Demo files") {
                        showingDemoFiles.toggle()
                    }
                    .foregroundStyle(.blue)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private var calculatorView: some View {
        VStack(spacing: 12) {
            Spacer()
            HStack {
                Spacer()
                Text(display)
                    .font(.system(size: 72, weight: .light))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.4)
            }
            ForEach(Array(buttons.enumerated()), id: \.offset) { _, row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { label in
                        Button {
                            press(label)
                        } label: {
                            Text(label)
                                .font(.system(size: 28, weight: .medium))
                                .frame(width: label == "0" ? 132 : 60, height: 60)
                                .background(label == "÷" || label == "×" || label == "−" || label == "+" || label == "=" ? Color.orange : Color.gray.opacity(0.55))
                                .clipShape(Capsule())
                                .foregroundStyle(.white)
                        }
                    }
                }
            }
            .padding(.horizontal, 10)
            Spacer(minLength: 12)
        }
    }

    private var documentsView: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: "magnifyingglass")
                Spacer()
                Text("Documents").font(.headline)
                Spacer()
                Text("Sửa").foregroundStyle(.blue)
            }
            .padding()

            HStack {
                Text("Tên")
                Spacer()
                Text("Ngày")
                Spacer()
                Text("Kích thước")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            .padding(.horizontal)

            Rectangle()
                .fill(Color.black)
                .overlay(
                    Text("Demo — không có tệp thật")
                        .foregroundStyle(.secondary)
                )
                .padding(.horizontal, 16)

            HStack {
                Image(systemName: "folder")
                Spacer()
                Button {
                    showingDemoFiles = false
                } label: {
                    Image(systemName: "plus")
                        .font(.title2)
                }
                Spacer()
                Image(systemName: "folder.badge.plus")
            }
            .foregroundStyle(.blue)
            .padding()
        }
    }

    private func press(_ label: String) {
        if label == "AC" {
            display = "0"
            input = ""
        } else if label == "=" {
            // Demo only: no hidden action and no real file access.
            display = input.isEmpty ? display : input
        } else if ["÷","×","−","+"].contains(label) {
            input += " \(label) "
            display = input
        } else {
            if display == "0" { display = label } else { display += label }
            input += label
        }
    }
}
