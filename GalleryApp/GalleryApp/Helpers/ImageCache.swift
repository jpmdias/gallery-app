import UIKit

struct ImageCache {
    
    private let cache = NSCache<NSURL, UIImage>()
    
    subscript(_ key: URL) -> UIImage? {
        get { cache.object(forKey: key as NSURL) }
        set {
            newValue
                .map { cache.setObject($0, forKey: key as NSURL) }
                ?? cache.removeObject(forKey: key as NSURL)
        }
    }
}
