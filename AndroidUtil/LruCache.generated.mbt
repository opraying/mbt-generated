///|
/// A cache that holds strong references to a limited number of values.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/util/LruCache>
/// java: android.util.LruCache
pub struct LruCache[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for LruCache[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for LruCache[K, V] with fn from_jobject(
  obj,
) {
  LruCache(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for LruCache[K, V] with fn static_class_name() {
  Some(b"android/util/LruCache")
}

///|
pub impl[K, V] Eq for LruCache[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for LruCache[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for LruCache[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LruCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LruCache with Eq::{equal, not_equal}

///|
pub extend LruCache with Hash::{hash_combine, hash}

///|
pub extend LruCache with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for LruCache[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("LruCache", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LruCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsLruCache {
  fn as_lru_cache(Self) -> LruCache[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsLruCache for LruCache[K, V] with fn as_lru_cache(self) {
  LruCache::from_jobject(self.0)
}

///|
pub extend LruCache with IsLruCache::{as_lru_cache}

///|
pub impl[K, V] @JavaLang.IsObject for LruCache[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LruCache with @JavaLang.IsObject::{as_object}

///|
let m_lru_cache__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"create", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Called after a cache miss to compute a value for the corresponding key.
/// signature: (TK;)TV;
/// Docs: <https://developer.android.com/reference/android/util/LruCache#create(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LruCache::create(
  self : LruCache[K, V],
  key : K,
) -> V? {
  let value = m_lru_cache__create.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_lru_cache__create_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"createCount", b"()I", false,
)

///|
/// Returns the number of times `#create(Object)` returned a value.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#createCount()>
pub fn[K, V] LruCache::create_count(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__create_count.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__entry_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"entryRemoved", b"(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V",
  false,
)

///|
/// Called for entries that have been evicted or removed.
/// signature: (ZTK;TV;TV;)V
/// Docs: <https://developer.android.com/reference/android/util/LruCache#entryRemoved(boolean,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LruCache::entry_removed(
  self : LruCache[K, V],
  evicted : Bool,
  key : K,
  old_value : V,
  new_value : V,
) -> Unit {
  let args = m_lru_cache__entry_removed.borrow_args(4)
  args.set_bool(0, evicted)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let held2 = old_value.as_jobject()
  args.set_obj(2, held2)
  let held3 = new_value.as_jobject()
  args.set_obj(3, held3)
  m_lru_cache__entry_removed.invoke_void(self.0, args)
  m_lru_cache__entry_removed.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_lru_cache__evict_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"evictAll", b"()V", false,
)

///|
/// Clear the cache, calling `#entryRemoved` on each removed entry.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#evictAll()>
pub fn[K, V] LruCache::evict_all(self : LruCache[K, V]) -> Unit {
  m_lru_cache__evict_all.invoke_void_0(self.0)
}

///|
let m_lru_cache__eviction_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"evictionCount", b"()I", false,
)

///|
/// Returns the number of values that have been evicted.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#evictionCount()>
pub fn[K, V] LruCache::eviction_count(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__eviction_count.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Returns the value for `key` if it exists in the cache or can be created by `#create`.
/// signature: (TK;)TV;
/// Docs: <https://developer.android.com/reference/android/util/LruCache#get(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LruCache::get(
  self : LruCache[K, V],
  key : K,
) -> V? {
  let value = m_lru_cache__get.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_lru_cache__hit_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"hitCount", b"()I", false,
)

///|
/// Returns the number of times `#get` returned a value that was already present in the cache.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#hitCount()>
pub fn[K, V] LruCache::hit_count(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__hit_count.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__max_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"maxSize", b"()I", false,
)

///|
/// For caches that do not override `#sizeOf`, this returns the maximum number of entries in the cache.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#maxSize()>
pub fn[K, V] LruCache::max_size(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__max_size.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__miss_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"missCount", b"()I", false,
)

///|
/// Returns the number of times `#get` returned null or required a new value to be created.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#missCount()>
pub fn[K, V] LruCache::miss_count(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__miss_count.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/LruCache#LruCache(int)>
pub fn[K, V] LruCache::new(max_size : Int32) -> LruCache[K, V] {
  let made = m_lru_cache__new.invoke_new_i32(max_size)
  match made {
    Some(obj) => LruCache::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LruCache::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_lru_cache__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Caches `value` for `key`.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/android/util/LruCache#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LruCache::put(
  self : LruCache[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_lru_cache__put.invoke_obj_obj_obj(
    self.0,
    key.as_jobject(),
    value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_lru_cache__put_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"putCount", b"()I", false,
)

///|
/// Returns the number of times `#put` was called.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#putCount()>
pub fn[K, V] LruCache::put_count(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__put_count.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Removes the entry for `key` if it exists.
/// signature: (TK;)TV;
/// Docs: <https://developer.android.com/reference/android/util/LruCache#remove(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LruCache::remove(
  self : LruCache[K, V],
  key : K,
) -> V? {
  let value = m_lru_cache__remove.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_lru_cache__resize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"resize", b"(I)V", false,
)

///|
/// Sets the size of the cache.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#resize(int)>
pub fn[K, V] LruCache::resize(self : LruCache[K, V], max_size : Int32) -> Unit {
  m_lru_cache__resize.invoke_void_i32(self.0, max_size)
}

///|
let m_lru_cache__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"size", b"()I", false,
)

///|
/// For caches that do not override `#sizeOf`, this returns the number of entries in the cache.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#size()>
pub fn[K, V] LruCache::size(self : LruCache[K, V]) -> Int32 {
  let value = m_lru_cache__size.invoke_i32_0(self.0)
  value
}

///|
let m_lru_cache__size_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"sizeOf", b"(Ljava/lang/Object;Ljava/lang/Object;)I",
  false,
)

///|
/// Returns the size of the entry for `key` and `value` in user-defined units.
/// signature: (TK;TV;)I
/// Docs: <https://developer.android.com/reference/android/util/LruCache#sizeOf(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LruCache::size_of(
  self : LruCache[K, V],
  key : K,
  value : V,
) -> Int32 {
  let args = m_lru_cache__size_of.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_lru_cache__size_of.invoke_i32(self.0, args)
  m_lru_cache__size_of.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_lru_cache__snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"snapshot", b"()Ljava/util/Map;", false,
)

///|
/// Returns a copy of the current contents of the cache, ordered from least recently accessed to most recently accessed.
/// signature: ()Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/android/util/LruCache#snapshot()>
pub fn[K, V] LruCache::snapshot(self : LruCache[K, V]) -> @JavaUtil.Map[K, V]? {
  let value = m_lru_cache__snapshot.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_lru_cache__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/LruCache#toString()>
pub fn[K, V] LruCache::to_string_(self : LruCache[K, V]) -> String? {
  let value = m_lru_cache__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_lru_cache__trim_to_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LruCache", b"trimToSize", b"(I)V", false,
)

///|
/// Remove the eldest entries until the total of remaining entries is at or below the requested size.
/// Docs: <https://developer.android.com/reference/android/util/LruCache#trimToSize(int)>
pub fn[K, V] LruCache::trim_to_size(
  self : LruCache[K, V],
  max_size : Int32,
) -> Unit {
  m_lru_cache__trim_to_size.invoke_void_i32(self.0, max_size)
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] LruCache::cast(
  obj : T,
) -> LruCache[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}
