import WidgetKit
import SwiftUI

/// Entry point for the Widget Extension target — this is what Xcode's
/// "Widget Extension" template normally scaffolds for you. When you
/// create the target (see README.md in this folder), delete whatever
/// `<TargetName>Bundle.swift` Xcode generates and replace it with this,
/// or just rename this file to match and remove the duplicate.
@main
struct WidgetExtensionBundle: WidgetBundle {
    var body: some Widget {
        CountdownWidget()
        // Requires iOS 16.1+; ActivityConfiguration itself already checks
        // availability at runtime, but WidgetBundle's `body` is evaluated
        // unconditionally, so we don't need an `if #available` guard here
        // — just make sure the extension's deployment target is >= 16.1
        // (Xcode sets this automatically for a Live Activity template).
        CountdownLiveActivity()
    }
}
