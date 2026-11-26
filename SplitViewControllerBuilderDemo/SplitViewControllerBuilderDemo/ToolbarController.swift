//
//  ToolbarController.swift
//  SplitViewControllerBuilderDemo
//

import Cocoa
import SplitViewControllerBuilder

extension NSToolbarItem.Identifier {
	static let contentListTrackingSeparator = NSToolbarItem.Identifier("ContentListTrackingSeparator")
	static let toggleCustomAnimation = NSToolbarItem.Identifier("ToggleCustomAnimation")
}

class ToolbarController: NSObject, NSToolbarDelegate {

	static let toolbarIdentifier = NSToolbar.Identifier("MainToolbar")

	weak var splitView: NSSplitView?


	// MARK: - NSToolbarDelegate

	func toolbar(_ toolbar: NSToolbar,
				 itemForItemIdentifier itemIdentifier: NSToolbarItem.Identifier,
				 willBeInsertedIntoToolbar flag: Bool) -> NSToolbarItem?
	{
		switch itemIdentifier {
			case .toggleSidebar:
				return NSToolbarItem(itemIdentifier: itemIdentifier)

			case .sidebarTrackingSeparator:
				guard let splitView else { return nil }
				return NSTrackingSeparatorToolbarItem(identifier: itemIdentifier,
													  splitView: splitView,
													  dividerIndex: 0)

			case .contentListTrackingSeparator:
				guard let splitView, splitView.arrangedSubviews.count >= 3 else { return nil }
				return NSTrackingSeparatorToolbarItem(identifier: itemIdentifier,
													  splitView: splitView,
													  dividerIndex: 1)

			case .inspectorTrackingSeparator:
				guard let splitView, splitView.arrangedSubviews.count >= 2 else { return nil }
				return NSTrackingSeparatorToolbarItem(identifier: itemIdentifier,
													  splitView: splitView,
													  dividerIndex: splitView.arrangedSubviews.count - 2)

			case .toggleInspector:
				return NSToolbarItem(itemIdentifier: itemIdentifier)

			case .toggleCustomAnimation:
				let image = NSImage(systemSymbolName: "sparkles", accessibilityDescription: "Custom Animation") ?? NSImage()
				let button = NSButton(image: image,
									  target: self,
									  action: #selector(toggleCustomAnimation(_:)))
				button.bezelStyle = .toolbar
				button.setButtonType(.pushOnPushOff)
				button.state = SplitViewItem.customCollapseAnimation == nil ? .off : .on

				let item = NSToolbarItem(itemIdentifier: itemIdentifier)
				item.view = button
				item.label = "Custom Animation"
				item.toolTip = "Toggle Custom Animation"
				return item

			default:
				return nil
		}
	}

	func toolbarDefaultItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
		[
			.toggleSidebar,
			.sidebarTrackingSeparator,
			.contentListTrackingSeparator,
			.toggleCustomAnimation,
			.flexibleSpace,
			.inspectorTrackingSeparator,
			.flexibleSpace,
			.toggleInspector,
		]
	}

	func toolbarAllowedItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
		toolbarDefaultItemIdentifiers(toolbar)
	}

	func toolbarImmovableItemIdentifiers(_ toolbar: NSToolbar) -> Set<NSToolbarItem.Identifier> {
		[
			.toggleSidebar,
			.sidebarTrackingSeparator,
			.contentListTrackingSeparator,
			.inspectorTrackingSeparator,
			.toggleInspector,
		]
	}


	// MARK: - Actions

	@objc private func toggleCustomAnimation(_ sender: NSButton) {
		if sender.state == .on {
			SplitViewItem.customCollapseAnimation = SplitViewItem.easeOutQuintAnimation(duration: nil)
			SplitView.customSplitPositionAnimation = SplitViewItem.easeOutQuintAnimation(duration: nil)
		}
		else {
			SplitViewItem.customCollapseAnimation = nil
			SplitView.customSplitPositionAnimation = nil
		}
	}
}
