import Foundation

struct URLCache {
    
    private let cache = NSCache<NSString, NSURL>()
    
    subscript(_ key: String) -> URL? {
        get { cache.object(forKey: key as NSString)?.absoluteURL }
        set {
            newValue
                .map { cache.setObject($0 as NSURL, forKey: key as NSString) }
                ?? cache.removeObject(forKey: key as NSString)
        }
    }
}
