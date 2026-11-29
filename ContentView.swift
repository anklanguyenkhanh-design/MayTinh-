import SwiftUI

struct ContentView: View {
    @State private var display = "0"
    @State private var expression = ""

    let rows = [
        ["AC","±","%","÷"],
        ["7","8","9","×"],
        ["4","5","6","−"],
        ["1","2","3","+"],
        ["0",".","="]
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 12) {
                Spacer()
                HStack {
                    Spacer()
                    Text(display)
                        .font(.system(size: 72, weight: .light))
                        .foregroundStyle(.white)
                        .minimumScaleFactor(0.4)
                }
                ForEach(rows, id: \.self) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.self) { key in
                            Button { tap(key) } label: {
                                Text(key)
                                    .font(.system(size: 28))
                                    .frame(width: key == "0" ? 132 : 60, height: 60)
                                    .background(["÷","×","−","+","="].contains(key) ? Color.orange : Color.gray.opacity(0.55))
                                    .clipShape(Capsule())
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                }
                Spacer(minLength: 20)
            }
            .padding(.horizontal, 10)
        }
        .preferredColorScheme(.dark)
    }

    func tap(_ key: String) {
        if key == "AC" { display = "0"; expression = ""; return }
        if key == "=" { display = expression.isEmpty ? display : expression; return }
        if ["÷","×","−","+"].contains(key) {
            expression += " \(key) "
            display = expression
        } else {
            if display == "0" { display = key } else { display += key }
            expression += key
        }
    }
}
