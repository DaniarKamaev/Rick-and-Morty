//
//  Cash.swift
//  tect
//
//  Created by а on 23.12.2025.
//
import UIKit
final class ImageCache {
    static let shared = ImageCache()
    private let cache = NSCache<NSString, UIImage>()
    
    private init() {
        cache.countLimit = 100
    }
    
    public func image(forKey key: String) -> UIImage? {
        return cache.object(forKey: key as NSString)
    }
    
    public func saveImage(_ image: UIImage, forKey key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
}
