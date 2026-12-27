
import SwiftUI

#if canImport(AppKit)
func insetAppKitWindowFrame(_ frame: CGRect, by insets: NSEdgeInsets) -> CGRect {
    // AppKit window coordinates increase upward.
    CGRect(
        x: frame.minX + insets.left,
        y: frame.minY + insets.bottom,
        width: max(0, frame.width - insets.left - insets.right),
        height: max(0, frame.height - insets.top - insets.bottom)
    )
}

public extension View {
    var safeAreaInsets: NSEdgeInsets {
        NSApplication.shared.keyWindow?.contentView?.safeAreaInsets ?? NSEdgeInsets()
    }
    
    var keyWindowFrame: CGRect {
        NSApplication.shared.keyWindow?.frame ?? .zero
    }

    var keyWindowSafeAreaFrame: CGRect {
        insetAppKitWindowFrame(keyWindowFrame, by: safeAreaInsets)
    }

    var keyWindowTopSafeArea: CGFloat {
        return safeAreaInsets.top
    }
    
    var keyWindowBottomSafeArea: CGFloat {
        return safeAreaInsets.bottom
    }
}
#endif

#if canImport(UIKit)
public extension UIView {
    static func keyWindow() -> UIWindow? {
        return UIApplication.shared.connectedScenes
            .filter({$0.activationState == .foregroundActive})
            .map({$0 as? UIWindowScene})
            .compactMap({$0})
            .first?.windows
            .filter({$0.isKeyWindow}).first
    }
}

public extension View {
    var safeAreaInsets: UIEdgeInsets {
        UIView.keyWindow()?.safeAreaInsets ?? .zero
    }
    
    var keyWindowFrame: CGRect {
        UIView.keyWindow()?.frame ?? UIScreen.main.bounds
    }

    var keyWindowSafeAreaFrame: CGRect {
        let frame = keyWindowFrame.inset(by: safeAreaInsets)
        return frame
    }

    var keyWindowTopSafeArea: CGFloat {
        return safeAreaInsets.top
    }
    
    var keyWindowBottomSafeArea: CGFloat {
        return safeAreaInsets.bottom
    }
}
#endif
