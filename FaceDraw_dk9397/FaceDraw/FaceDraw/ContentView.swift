import SwiftUI
struct ContentView: View {
 @Environment(\.verticalSizeClass) private var verticalSizeClass
 @State private var mood:CGFloat=0
 @State private var openness:CGFloat=1
 @State private var sketch=false
 @State private var points=false
 @State private var opacity=0.5
 var body: some View {
 let layout = verticalSizeClass == .compact ? AnyLayout(HStackLayout()) : AnyLayout(VStackLayout())
 layout {
 GridCanvas {
 ZStack {
 Color(white:0.94)
 FaceView(mood:mood,openness:openness).animation(.spring(duration:0.4),value:mood)
 if sketch { Image("sketch").resizable().opacity(opacity) }
 if points { GeometryReader { g in
 let r=CGRect(origin:.zero,size:g.size)
 ForEach(Sketch.all,id:\.number) { point in
 Circle().fill(.red).frame(width:5,height:5).position(r.grid(point))
 Text("\(point.number)").font(.system(size:8)).foregroundStyle(.red).position(x:r.grid(point).x+8,y:r.grid(point).y-7)
 }
 } }
 }.clipped()
 }
 VStack {
 HStack { Image(systemName:"face.dashed"); Slider(value:$mood,in:-1...1); Image(systemName:"face.smiling")
 Button("Blink") { withAnimation(.easeIn(duration:0.12)) { openness=0 } completion: { withAnimation(.easeOut(duration:0.15)) { openness=1 } } }
 }
 HStack { Toggle("Sketch",isOn:$sketch); Slider(value:$opacity,in:0...1).disabled(!sketch); Toggle("Points",isOn:$points) }
 Text("Mood: \(mood, specifier: "%.1f")").font(.caption)
 }.frame(maxWidth:420)
 }.padding()
 }
}
// QUESTIONS
// Q1: For the lower lip, moving the control point from (51, 117) to (51, 115) would make the lip flatter. Moving it down instead would make the lip rounder.
// Q2: A control point generally lies away from the curve and pulls the curve toward itself. The paper shows the curve and anchors, not the invisible handles.
// Q3: The handout gives the error "conformance of 'Mouth' to protocol 'Shape' crosses into main actor-isolated code and can cause data races". Shape paths may be calculated away from the main thread, so nonisolated avoids that isolation conflict.
// Q4: min(402/100,600/150) = 4, so the canvas is 400 by 600, starting at (1,0). Without the ratio the face could stretch horizontally in landscape.
// Q5: (20,64) becomes (80,64). Mirroring grid coordinates keeps the feature in the same canvas and avoids flipping unrelated content.
