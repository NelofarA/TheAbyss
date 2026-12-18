import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
 
                 
            Text("The Abyss").frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading).bold().font(.largeTitle)
                .padding()
            
            Button("Add to playlist") {}.buttonStyle(.borderedProminent)
        }
        
    }
}

#Preview {
    ContentView()
}
