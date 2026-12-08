import SwiftUI
struct FaceView: View {
 var mood: CGFloat; var openness: CGFloat
 let skin=Color(red:0.94,green:0.73,blue:0.55)
 var body: some View { ZStack {
 Neck().fill(skin).stroke(.black,lineWidth:2)
 Shoulders().fill(.blue).stroke(.black,lineWidth:2)
 ForEach([false,true],id:\.self) { side in Ear(mirrored:side).fill(skin).stroke(.black,lineWidth:2) }
 Head().fill(skin).stroke(.black,lineWidth:2)
 Hair().fill(.brown).stroke(.black,lineWidth:2)
 ForEach([false,true],id:\.self) { side in
 Eyebrow(mirrored:side,mood:mood).stroke(.brown,style:StrokeStyle(lineWidth:5,lineCap:.round))
 Eye(mirrored:side,openness:openness).fill(.white).stroke(.black,lineWidth:2)
 Iris(mirrored:side,openness:openness).fill(.black)
 }
 Nose().stroke(.black,style:StrokeStyle(lineWidth:2,lineCap:.round))
 Mouth(mood:mood).fill(.pink).stroke(.black,lineWidth:2)
 Earring().fill(.yellow,style:FillStyle(eoFill:true))
 } }
}
