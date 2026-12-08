import SwiftUI
nonisolated enum Grid { static let width: CGFloat = 100; static let height: CGFloat = 150 }
nonisolated extension CGRect {
 func grid(_ x: CGFloat, _ y: CGFloat, mirrored: Bool = false) -> CGPoint { CGPoint(x: minX + (mirrored ? 100-x : x)*width/100, y: minY+y*height/150) }
 func grid(_ p: SketchPoint, mirrored: Bool = false) -> CGPoint { grid(p.x,p.y,mirrored: mirrored) }
 func units(_ u: CGFloat) -> CGFloat { u*width/100 }
}
struct GridCanvas<Content: View>: View {
 @ViewBuilder var content: () -> Content
 var body: some View { GeometryReader { g in
 let scale = min(g.size.width/100,g.size.height/150)
 content().frame(width: 100*scale,height: 150*scale).position(x:g.size.width/2,y:g.size.height/2)
 } }
}
