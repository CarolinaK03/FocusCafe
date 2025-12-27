import SwiftUI

struct ContentView: View {
    @State private var setUpComplete = false
    @State private var selectedName = ""
    @State private var selectedColor = Color.orange


    let worldWidth: CGFloat = 3000
    let worldHeight: CGFloat = 5000
    let startX: CGFloat = 1200
    let startY: CGFloat = 800
    private let startAnchorID = "startAnchor"
    
    private let defaultZoom: CGFloat = 0.2
    private let maxZoom: CGFloat = 3.0

    @State private var zoom: CGFloat = 1.0
    @GestureState private var gestureZoom: CGFloat = 1.0

    var body: some View {
        GeometryReader { geo in
            let viewportW = geo.size.width
            let viewportH = geo.size.height
            
            let minZoom = max(viewportW / worldWidth, viewportH / worldHeight)
            
            ScrollViewReader { proxy in
                ScrollView([.horizontal, .vertical], showsIndicators: false) {
                    ZStack(alignment: .topLeading) {
                        Image("draftBG1")
                            .resizable()
                            .frame(width: worldWidth, height: worldHeight)
                        
                        Color.clear
                            .frame(width: 1, height: 1)
                            .position(x: startX, y: startY)
                            .id(startAnchorID)
                    }
                    .scaleEffect(zoom * gestureZoom, anchor: .topLeading)
                    .frame(width: worldWidth * zoom * gestureZoom,
                           height: worldHeight * zoom * gestureZoom,
                           alignment: .topLeading)
                }
                //.ignoresSafeArea()
                .onAppear {
                    // Set your desired default zoom, but keep it within bounds
                    zoom = min(max(defaultZoom, minZoom), maxZoom)
                    proxy.scrollTo(startAnchorID, anchor: .center)
                }
                .gesture(
                    MagnificationGesture()
                        .updating($gestureZoom) { value, state, _ in
                            state = value
                        }
                        .onEnded { value in
                            let newZoom = zoom * value
                            zoom = min(max(newZoom, minZoom), maxZoom)
                        }
                )
            }
        }
    }
}

#Preview {
    ContentView()
}


