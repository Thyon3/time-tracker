import 'dart:async';
import 'dart:convert';

/// Simple in-memory cache utility
class CacheUtils {
  static final CacheUtils _instance = CacheUtils._internal();
  factory CacheUtils() => _instance;
  CacheUtils._internal();

  final Map<String, _CacheEntry> _cache = {};
  final Map<String, Timer> _timers = {};

  /// Store value in cache with optional expiration
  void set<T>(
    String key,
    T value, {
    Duration? expiration,
  }) {
    _cancelTimer(key);
    
    final entry = _CacheEntry<T>(
      value: value,
      timestamp: DateTime.now(),
      expiration: expiration,
    );
    
    _cache[key] = entry;
    
    if (expiration != null) {
      _timers[key] = Timer(expiration, () {
        remove(key);
      });
    }
  }

  /// Get value from cache
  T? get<T>(String key) {
    final entry = _cache[key];
    if (entry == null) return null;
    
    if (entry.isExpired) {
      remove(key);
      return null;
    }
    
    return entry.value as T?;
  }

  /// Check if key exists in cache
  bool contains(String key) {
    final entry = _cache[key];
    if (entry == null) return false;
    
    if (entry.isExpired) {
      remove(key);
      return false;
    }
    
    return true;
  }

  /// Remove value from cache
  void remove(String key) {
    _cache.remove(key);
    _cancelTimer(key);
  }

  /// Clear all cache
  void clear() {
    for (final key in _cache.keys.toList()) {
      remove(key);
    }
  }

  /// Get cache size
  int get size => _cache.length;

  /// Get all keys in cache
  List<String> get keys => _cache.keys.toList();

  /// Cancel timer for key
  void _cancelTimer(String key) {
    final timer = _timers.remove(key);
    timer?.cancel();
  }

  /// Dispose cache
  void dispose() {
    clear();
  }
}

/// Cache entry with expiration support
class _CacheEntry<T> {
  _CacheEntry({
    required this.value,
    required this.timestamp,
    this.expiration,
  });

  final T value;
  final DateTime timestamp;
  final Duration? expiration;

  bool get isExpired {
    if (expiration == null) return false;
    return DateTime.now().difference(timestamp) > expiration!;
  }
}

/// Persistent cache for key-value storage
class PersistentCache {
  PersistentCache(this._storageKey);

  final String _storageKey;
  final Map<String, dynamic> _memoryCache = {};

  /// Initialize cache from storage
  Future<void> initialize() async {
    try {
      // TODO: Load from persistent storage (SharedPreferences, etc.)
      // For now, use empty cache
    } catch (e) {
      // Handle initialization error
    }
  }

  /// Store value in persistent cache
  Future<void> set(String key, dynamic value) async {
    _memoryCache[key] = value;
    await _persist();
  }

  /// Get value from persistent cache
  T? get<T>(String key) {
    return _memoryCache[key] as T?;
  }

  /// Remove value from persistent cache
  Future<void> remove(String key) async {
    _memoryCache.remove(key);
    await _persist();
  }

  /// Clear all persistent cache
  Future<void> clear() async {
    _memoryCache.clear();
    await _persist();
  }

  /// Persist cache to storage
  Future<void> _persist() async {
    try {
      // TODO: Implement actual persistence (SharedPreferences, etc.)
      // For now, just keep in memory
    } catch (e) {
      // Handle persistence error
    }
  }
}

/// Image cache utility
class ImageCache {
  static final ImageCache _instance = ImageCache._internal();
  factory ImageCache() => _instance;
  ImageCache._internal();

  final Map<String, String> _imageCache = {};

  /// Cache image URL
  void cacheImage(String url, String localPath) {
    _imageCache[url] = localPath;
  }

  /// Get cached image path
  String? getCachedImage(String url) {
    return _imageCache[url];
  }

  /// Check if image is cached
  bool isCached(String url) {
    return _imageCache.containsKey(url);
  }

  /// Clear image cache
  void clear() {
    _imageCache.clear();
  }

  /// Get cache size
  int get size => _imageCache.length;
}

/// Data cache with LRU eviction
class LRUCache<K, V> {
  LRUCache(this.maxSize) : _cache = LinkedHashMap<K, V>();

  final int maxSize;
  final LinkedHashMap<K, V> _cache;

  /// Store value in cache
  void put(K key, V value) {
    _cache[key] = value;
    
    if (_cache.length > maxSize) {
      _cache.remove(_cache.keys.first);
    }
  }

  /// Get value from cache
  V? get(K key) {
    final value = _cache.remove(key);
    if (value != null) {
      _cache[key] = value; // Move to end
    }
    return value;
  }

  /// Check if key exists
  bool containsKey(K key) {
    return _cache.containsKey(key);
  }

  /// Remove value from cache
  V? remove(K key) {
    return _cache.remove(key);
  }

  /// Clear cache
  void clear() {
    _cache.clear();
  }

  /// Get cache size
  int get size => _cache.length;

  /// Get all keys
  Iterable<K> get keys => _cache.keys;
}

/// Linked hash map implementation for LRU cache
class LinkedHashMap<K, V> {
  final Map<K, _LinkedNode<K, V>> _map = {};
  _LinkedNode<K, V>? _head;
  _LinkedNode<K, V>? _tail;

  V? operator [](K key) => _map[key]?.value;

  void operator []=(K key, V value) {
    final node = _map[key];
    if (node != null) {
      node.value = value;
      _moveToTail(node);
    } else {
      final newNode = _LinkedNode(key, value);
      _map[key] = newNode;
      _addToTail(newNode);
    }
  }

  bool containsKey(K key) => _map.containsKey(key);

  V? remove(K key) {
    final node = _map.remove(key);
    if (node != null) {
      _removeNode(node);
      return node.value;
    }
    return null;
  }

  void clear() {
    _map.clear();
    _head = null;
    _tail = null;
  }

  int get length => _map.length;

  Iterable<K> get keys => _map.keys;

  void _moveToTail(_LinkedNode<K, V> node) {
    _removeNode(node);
    _addToTail(node);
  }

  void _addToTail(_LinkedNode<K, V> node) {
    node.prev = _tail;
    node.next = null;
    
    if (_tail != null) {
      _tail.next = node;
    } else {
      _head = node;
    }
    _tail = node;
  }

  void _removeNode(_LinkedNode<K, V> node) {
    if (node.prev != null) {
      node.prev!.next = node.next;
    } else {
      _head = node.next;
    }
    
    if (node.next != null) {
      node.next!.prev = node.prev;
    } else {
      _tail = node.prev;
    }
  }
}

class _LinkedNode<K, V> {
  _LinkedNode(this.key, this.value);
  
  K key;
  V value;
  _LinkedNode<K, V>? prev;
  _LinkedNode<K, V>? next;
}
