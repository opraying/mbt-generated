///|
/// A `Map` that further provides a total ordering on its keys.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/SequencedMap<TK;TV;>;Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap>
/// java: java.util.SortedMap
pub struct SortedMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for SortedMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SortedMap[K, V] with fn from_jobject(
  obj,
) {
  SortedMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SortedMap[K, V] with fn static_class_name() {
  Some(b"java/util/SortedMap")
}

///|
pub impl[K, V] Eq for SortedMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for SortedMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for SortedMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SortedMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SortedMap with Eq::{equal, not_equal}

///|
pub extend SortedMap with Hash::{hash_combine, hash}

///|
pub extend SortedMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for SortedMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("SortedMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SortedMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsSortedMap {
  fn as_sorted_map(Self) -> SortedMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsSortedMap for SortedMap[K, V] with fn as_sorted_map(self) {
  SortedMap::from_jobject(self.0)
}

///|
pub extend SortedMap with IsSortedMap::{as_sorted_map}

///|
pub impl[K, V] @JavaLang.IsObject for SortedMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SortedMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsMap for SortedMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend SortedMap with IsMap::{as_map}

///|
pub impl[K, V] IsSequencedMap for SortedMap[K, V] with fn as_sequenced_map(self) {
  SequencedMap::from_jobject(self.0)
}

///|
pub extend SortedMap with IsSequencedMap::{as_sequenced_map}

///|
let m_sorted_map__comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"comparator", b"()Ljava/util/Comparator;", false,
)

///|
/// Returns the comparator used to order the keys in this map, or `null` if this map uses the `Comparable` natural ordering} of its keys.
/// signature: ()Ljava/util/Comparator<-TK;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#comparator()>
pub fn[K, V] SortedMap::comparator(
  self : SortedMap[K, V],
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_sorted_map__comparator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_sorted_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#entrySet()>
pub fn[K, V] SortedMap::entry_set(
  self : SortedMap[K, V],
) -> Set[Map_Entry[K, V]] {
  let value = m_sorted_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_sorted_map__first_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"firstKey", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the first (lowest) key currently in this map.
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#firstKey()>
pub fn[K : @JniRuntime.JavaObject, V] SortedMap::first_key(
  self : SortedMap[K, V],
) -> K? {
  let value = m_sorted_map__first_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_sorted_map__head_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"headMap", b"(Ljava/lang/Object;)Ljava/util/SortedMap;",
  false,
)

///|
/// Returns a view of the portion of this map whose keys are strictly less than `toKey`.
/// signature: (TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#headMap(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] SortedMap::head_map(
  self : SortedMap[K, V],
  to_key : K,
) -> SortedMap[K, V] {
  let value = m_sorted_map__head_map.invoke_obj_obj(self.0, to_key.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_sorted_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#keySet()>
pub fn[K, V] SortedMap::key_set(self : SortedMap[K, V]) -> Set[K] {
  let value = m_sorted_map__key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_sorted_map__last_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"lastKey", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the last (highest) key currently in this map.
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#lastKey()>
pub fn[K : @JniRuntime.JavaObject, V] SortedMap::last_key(
  self : SortedMap[K, V],
) -> K? {
  let value = m_sorted_map__last_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_sorted_map__put_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"putFirst", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#putFirst(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::put_first(
  self : SortedMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_map__put_first.invoke_obj_obj_obj(
    self.0,
    k.as_jobject(),
    v.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
pub fn SortedMap::put_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_map__put_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"putLast", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#putLast(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::put_last(
  self : SortedMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_map__put_last.invoke_obj_obj_obj(
    self.0,
    k.as_jobject(),
    v.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
pub fn SortedMap::put_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_map__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"reversed", b"()Ljava/util/SortedMap;", false,
)

///|
/// signature: ()Ljava/util/SortedMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#reversed()>
pub fn[K, V] SortedMap::reversed(
  self : SortedMap[K, V],
) -> SortedMap[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_map__reversed.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
pub fn SortedMap::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_map__sub_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"subMap", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;",
  false,
)

///|
/// Returns a view of the portion of this map whose keys range from `fromKey`, inclusive, to `toKey`, exclusive.
/// signature: (TK;TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#subMap(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] SortedMap::sub_map(
  self : SortedMap[K, V],
  from_key : K,
  to_key : K,
) -> SortedMap[K, V] {
  let value = m_sorted_map__sub_map.invoke_obj_obj_obj(
    self.0,
    from_key.as_jobject(),
    to_key.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_sorted_map__tail_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"tailMap", b"(Ljava/lang/Object;)Ljava/util/SortedMap;",
  false,
)

///|
/// Returns a view of the portion of this map whose keys are greater than or equal to `fromKey`.
/// signature: (TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#tailMap(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] SortedMap::tail_map(
  self : SortedMap[K, V],
  from_key : K,
) -> SortedMap[K, V] {
  let value = m_sorted_map__tail_map.invoke_obj_obj(
    self.0,
    from_key.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_sorted_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#values()>
pub fn[K, V] SortedMap::values(self : SortedMap[K, V]) -> Collection[V] {
  let value = m_sorted_map__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] SortedMap::cast(
  obj : T,
) -> SortedMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the first key-value mapping in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#firstEntry()>
pub fn[K, V] SortedMap::first_entry(
  self : SortedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.first_entry()
}

///|
/// Returns the last key-value mapping in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#lastEntry()>
pub fn[K, V] SortedMap::last_entry(
  self : SortedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.last_entry()
}

///|
/// Removes and returns the first key-value mapping in this map, or `null` if the map is empty (optional operation).
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#pollFirstEntry()>
pub fn[K, V] SortedMap::poll_first_entry(
  self : SortedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.poll_first_entry()
}

///|
/// Removes and returns the last key-value mapping in this map, or `null` if the map is empty (optional operation).
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#pollLastEntry()>
pub fn[K, V] SortedMap::poll_last_entry(
  self : SortedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.poll_last_entry()
}

///|
/// Returns a `SequencedSet` view of this map's `#keySet keySet`.
/// signature: ()Ljava/util/SequencedSet<TK;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedKeySet()>
pub fn[K, V] SortedMap::sequenced_key_set(
  self : SortedMap[K, V],
) -> SequencedSet[K]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_key_set()
}

///|
/// Returns a `SequencedCollection` view of this map's `#values values` collection.
/// signature: ()Ljava/util/SequencedCollection<TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedValues()>
pub fn[K, V] SortedMap::sequenced_values(
  self : SortedMap[K, V],
) -> SequencedCollection[V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_values()
}

///|
/// Returns a `SequencedSet` view of this map's `#entrySet entrySet`.
/// signature: ()Ljava/util/SequencedSet<Ljava/util/Map$Entry<TK;TV;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedEntrySet()>
pub fn[K, V] SortedMap::sequenced_entry_set(
  self : SortedMap[K, V],
) -> SequencedSet[Map_Entry[K, V]]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_entry_set()
}

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#size()>
pub fn[K, V] SortedMap::size(self : SortedMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/Map#isEmpty()>
pub fn[K, V] SortedMap::is_empty(self : SortedMap[K, V]) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] SortedMap::contains_key(
  self : SortedMap[K, V],
  key : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.contains_key(key)
}

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] SortedMap::contains_value(
  self : SortedMap[K, V],
  value : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.contains_value(value)
}

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] SortedMap::get(
  self : SortedMap[K, V],
  key : T?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.get(key)
}

///|
/// Associates the specified value with the specified key in this map (optional operation).
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::put(
  self : SortedMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put(key, value)
}

///|
/// Removes the mapping for a key from this map if it is present (optional operation).
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] SortedMap::remove(
  self : SortedMap[K, V],
  key : T?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.remove(key)
}

///|
/// Copies all of the mappings from the specified map to this map (optional operation).
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] SortedMap::put_all(
  self : SortedMap[K, V],
  m : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_all(m)
}

///|
/// Removes all of the mappings from this map (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Map#clear()>
pub fn[K, V] SortedMap::clear(self : SortedMap[K, V]) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/Map#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] SortedMap::equals(
  self : SortedMap[K, V],
  o : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#hashCode()>
pub fn[K, V] SortedMap::hash_code(self : SortedMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] SortedMap::get_or_default(
  self : SortedMap[K, V],
  key : T?,
  default_value : V?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.get_or_default(key, default_value)
}

///|
/// Performs the given action for each entry in this map until all entries have been processed or the action throws an exception.
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] SortedMap::for_each(
  self : SortedMap[K, V],
  action : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] SortedMap::replace_all(
  self : SortedMap[K, V],
  function : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace_all(function)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::put_if_absent(
  self : SortedMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] SortedMap::remove_object(
  self : SortedMap[K, V],
  key : T0?,
  value : T1?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.remove_object(key, value)
}

///|
/// Replaces the entry for the specified key only if currently mapped to the specified value.
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/Map#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::replace_object(
  self : SortedMap[K, V],
  key : K,
  old_value : V?,
  new_value : V,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace_object(key, old_value, new_value)
}

///|
/// Replaces the entry for the specified key only if it is currently mapped to some value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::replace(
  self : SortedMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace(key, value)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`), attempts to compute its value using the given mapping function and enters it into this map unless
/// signature: (TK;Ljava/util/function/Function<-TK;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsFunction,
] SortedMap::compute_if_absent(
  self : SortedMap[K, V],
  key : K,
  mapping_function : T,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.compute_if_absent(key, mapping_function)
}

///|
/// If the value for the specified key is present and non-null, attempts to compute a new mapping given the key and its current mapped value.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] SortedMap::compute_if_present(
  self : SortedMap[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.compute_if_present(key, remapping_function)
}

///|
/// Attempts to compute a mapping for the specified key and its current mapped value (or `null` if there is no current mapping).
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] SortedMap::compute(
  self : SortedMap[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.compute(key, remapping_function)
}

///|
/// If the specified key is not already associated with a value or is associated with null, associates it with the given non-null value.
/// signature: (TK;TV;Ljava/util/function/BiFunction<-TV;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] SortedMap::merge(
  self : SortedMap[K, V],
  key : K,
  value : V,
  remapping_function : T,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.merge(key, value, remapping_function)
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SortedMap::iter2(
  self : SortedMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
