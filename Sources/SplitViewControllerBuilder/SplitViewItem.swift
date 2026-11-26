//
//  NSSplitViewItem.swift
//
//  Created by usagimaru on 2024/03/06.
//  Copyright © 2024 usagimaru.
//

import Cocoa

open class SplitViewItem: NSSplitViewItem {
	
	public static let defaultDuration: TimeInterval = 0.45
	
	public static func easeOutQuintAnimation(duration: TimeInterval?) -> CABasicAnimation {
		let anim = CABasicAnimation()
		anim.duration = duration ?? defaultDuration
		anim.timingFunction = CAMediaTimingFunction.easeOutQuint()
		return anim
	}
	
	/// Uses the system default animation when nil
	nonisolated(unsafe) public static var customCollapseAnimation: CAAnimation?
	
	open override class func defaultAnimation(forKey key: NSAnimatablePropertyKey) -> Any? {
		if key == "collapsed", let customCollapseAnimation {
			return customCollapseAnimation
		}
		else {
			return super.defaultAnimation(forKey: key)
		}
	}
	
}

public extension NSSplitViewItem {
	
	@discardableResult
	func toggleCollapsed(animated: Bool) -> Bool {
		if animated {
			animator().isCollapsed.toggle()
		}
		else {
			isCollapsed.toggle()
		}
		
		return isCollapsed
	}
	
	/// Run `Bool.toggle()` to `isCollapsed` when `state` is nil
	@discardableResult
	func setCollapsed(_ state: Bool?, animated: Bool) -> Bool {
		if animated {
			if let state {
				animator().isCollapsed = state
			}
			else {
				animator().isCollapsed.toggle()
			}
		}
		else {
			if let state {
				isCollapsed = state
			}
			else {
				isCollapsed.toggle()
			}
		}
		
		return isCollapsed
	}
	
}
