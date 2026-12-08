import SwiftUI

struct IntroPopModifier: ViewModifier {
    let delay: Double
    let finalOffset: CGSize
    @State private var isAppeared = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(isAppeared ? 1.0 : 0.9)
            .opacity(isAppeared ? 1.0 : 0.0)
            .offset(
                x: finalOffset.width,
                y: isAppeared ? finalOffset.height : finalOffset.height + 24
            )
            .onAppear {
                withAnimation(
                    .spring(response: 0.45, dampingFraction: 0.72)
                        .delay(delay)
                ) {
                    isAppeared = true
                }
            }
    }
}

extension View {
    func introPop(delay: Double = 0, x: CGFloat = 0, y: CGFloat = 0) -> some View {
        modifier(IntroPopModifier(delay: delay, finalOffset: CGSize(width: x, height: y)))
    }
}
