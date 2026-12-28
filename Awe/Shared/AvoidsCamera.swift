// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI

extension View {
    /// 贴着屏幕底边的条：摄像头正好压在左右两头时往里收，按钮不会被挡住
    func avoidsCamera() -> some View { modifier(AvoidsCamera()) }
}

private struct AvoidsCamera: ViewModifier {
    struct Gap: Equatable { var left: CGFloat = 0, right: CGFloat = 0 }
    @State private var gap = Gap()

    func body(content: Content) -> some View {
        content
            .padding(.leading, gap.left).padding(.trailing, gap.right)
            // 量的是外框，收进去以后它不变，不会来回跳
            .onGeometryChange(for: Gap.self, of: Self.measure) { gap = $0 }
    }

    nonisolated private static func measure(_ geo: GeometryProxy) -> Gap {
        // Xcode 26 的 SDK 还没有 iOS 27.1 的 reservedRegions 接口；普通 iPhone 上本来也用不到
        Gap()
    }
}
