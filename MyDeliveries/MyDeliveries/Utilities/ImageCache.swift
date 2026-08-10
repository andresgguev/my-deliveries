//
//  ImageCache.swift
//  MyDeliveries
//
//  Created by Andres on 04/08/26.
//

import Foundation
import SwiftUI

final class ImageCache {
	static let shared = ImageCache()
	private init() {}
	
	private var cache = NSCache<NSURL, UIImage>()
	
	func get(for url: URL) -> UIImage? {
		return cache.object(forKey: url as NSURL)
	}
	
	func set(_ image: UIImage, for url: URL) {
		cache.setObject(image, forKey: url as NSURL)
	}
}
