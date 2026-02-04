import SwiftUI

private struct ScrollOffsetKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = nextValue() }
}

private struct HeightKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = nextValue() }
}

struct ScrollViewWithCustomScrollbar<Content: View>: View {

    var trackWidth: CGFloat = 16
    var trackPaddingRight: CGFloat = 14
    var trackCornerRadius: CGFloat = 6
    var trackColor: Color = Color.black.opacity(0.25)

    var thumbWidth: CGFloat = 16
    var thumbCornerRadius: CGFloat = 6
    var thumbColor: Color = .red

    var thumbHeight: CGFloat = 40

    var topInset: CGFloat = 0
    var bottomInset: CGFloat = 0

    @ViewBuilder var content: () -> Content

    @State private var contentHeight: CGFloat = 1
    @State private var viewportHeight: CGFloat = 1
    @State private var scrollOffset: CGFloat = 0

    var body: some View {
        GeometryReader { outerGeo in
            ZStack(alignment: .topTrailing) {

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        GeometryReader { geo in
                            Color.clear
                                .preference(
                                    key: ScrollOffsetKey.self,
                                    value: -geo.frame(in: .named("scroll")).minY
                                )
                        }
                        .frame(height: 0)

                        content()
                            .background(
                                GeometryReader { geo in
                                    Color.clear
                                        .preference(key: HeightKey.self, value: geo.size.height)
                                }
                            )
                    }
                }
                .coordinateSpace(name: "scroll")
                .onPreferenceChange(ScrollOffsetKey.self) { scrollOffset = $0 }
                .onPreferenceChange(HeightKey.self) { contentHeight = max(1, $0) }
                .onAppear { viewportHeight = max(1, outerGeo.size.height) }
                .onChange(of: outerGeo.size.height) { viewportHeight = max(1, $0) }

              
                track
                    .padding(.top, topInset)
                    .padding(.bottom, bottomInset)
                    .padding(.trailing, trackPaddingRight)
                    .zIndex(999)

               
                if hasScroll {
                    thumb
                        .padding(.top, topInset)
                        .padding(.bottom, bottomInset)
                        .padding(.trailing, trackPaddingRight)
                        .zIndex(1000)
                }
            }
        }
    }

    private var hasScroll: Bool {
        let usableViewport = max(1, viewportHeight - topInset - bottomInset)
        return contentHeight > usableViewport + 1
    }

    private var track: some View {
        let trackHeight = max(1, viewportHeight - topInset - bottomInset)

        return RoundedRectangle(cornerRadius: trackCornerRadius)
            .fill(trackColor)
            .frame(width: trackWidth, height: trackHeight)
            .allowsHitTesting(false)
    }
    
    private var thumb: some View {
        let trackHeight = max(1, viewportHeight - topInset - bottomInset)
        let maxOffset = max(1, contentHeight - viewportHeight)

        let progress = min(max(scrollOffset / maxOffset, 0), 1)

        let finalThumbHeight = min(trackHeight, max(1, thumbHeight))
        let travel = max(0, trackHeight - finalThumbHeight)

        let edgeInset: CGFloat = 10

        let minY = min(edgeInset, travel)
        let maxY = max(minY, travel - edgeInset)

        let thumbY = minY + (maxY - minY) * progress

        return RoundedRectangle(cornerRadius: thumbCornerRadius)
            .fill(thumbColor)
            .frame(width: thumbWidth, height: finalThumbHeight)
            .offset(x: 2, y: thumbY)
            .allowsHitTesting(false)
    }
    

    private var shouldShowScrollbar: Bool {
       
        let usableViewport = max(1, viewportHeight - topInset - bottomInset)
        
        return contentHeight > usableViewport + 1
    }

    private var scrollbar: some View {
        let trackHeight = max(1, viewportHeight - topInset - bottomInset)
        let maxOffset = max(1, contentHeight - viewportHeight)

        let progress = min(max(scrollOffset / maxOffset, 0), 1)

        let finalThumbHeight = min(trackHeight, max(1, thumbHeight))
        let travel = max(0, trackHeight - finalThumbHeight)
        let thumbY = travel * progress

        return ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: trackCornerRadius)
                .fill(trackColor)
                .frame(width: trackWidth, height: trackHeight)

            RoundedRectangle(cornerRadius: thumbCornerRadius)
                .fill(thumbColor)
                .frame(width: thumbWidth, height: finalThumbHeight)
                .offset(y: thumbY)
        }
        .frame(width: max(trackWidth, thumbWidth), height: trackHeight, alignment: .top)
        .allowsHitTesting(false)
    }
}




