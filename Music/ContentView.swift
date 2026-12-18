import SwiftUI
import Playgrounds

struct ContentView: View {
    @State private var showCamera = false
    @State private var photo: UIImage?

    var body: some View {
        VStack(spacing: 20) {
            if let photo {
                Image(uiImage: photo)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
            } else {
                Text("Hello, world!")
                    .padding()
            }

            Button("Open Camera") {
                showCamera = true
            }
            .buttonStyle(.borderedProminent)
        }
        .fullScreenCover(isPresented: $showCamera) {
            CameraView(image: $photo)
                .ignoresSafeArea()
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
