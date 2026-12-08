///|
/// A Map that has a well-defined encounter order, that supports operations at both ends, and that is reversible.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Map<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap>
/// java: java.util.SequencedMap
pub struct SequencedMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for SequencedMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SequencedMap[K, V] with fn from_jobject(
  obj,
) {
  SequencedMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SequencedMap[K, V] with fn static_class_name() {
  Some(b"java/util/SequencedMap")
}

///|
pub impl[K, V] Eq for SequencedMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for SequencedMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for SequencedMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SequencedMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SequencedMap with Eq::{equal, not_equal}

///|
pub extend SequencedMap with Hash::{hash_combine, hash}

///|
pub extend SequencedMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for SequencedMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("SequencedMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SequencedMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsSequencedMap {
  fn as_sequenced_map(Self) -> SequencedMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsSequencedMap for SequencedMap[K, V] with fn as_sequenced_map(
  self,
) {
  SequencedMap::from_jobject(self.0)
}

///|
pub extend SequencedMap with IsSequencedMap::{as_sequenced_map}

///|
pub impl[K, V] @JavaLang.IsObject for SequencedMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SequencedMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsMap for SequencedMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend SequencedMap with IsMap::{as_map}

///|
let m_sequenced_map__first_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"firstEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Returns the first key-value mapping in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#firstEntry()>
pub fn[K, V] SequencedMap::first_entry(
  self : SequencedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__first_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::first_entry_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__last_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"lastEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Returns the last key-value mapping in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#lastEntry()>
pub fn[K, V] SequencedMap::last_entry(
  self : SequencedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__last_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::last_entry_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__poll_first_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"pollFirstEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Removes and returns the first key-value mapping in this map, or `null` if the map is empty (optional operation).
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#pollFirstEntry()>
pub fn[K, V] SequencedMap::poll_first_entry(
  self : SequencedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__poll_first_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::poll_first_entry_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__poll_last_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"pollLastEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Removes and returns the last key-value mapping in this map, or `null` if the map is empty (optional operation).
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#pollLastEntry()>
pub fn[K, V] SequencedMap::poll_last_entry(
  self : SequencedMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__poll_last_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::poll_last_entry_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__put_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"putFirst", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Inserts the given mapping into the map if it is not already present, or replaces the value of a mapping if it is already present (optional operation).
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#putFirst(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::put_first(
  self : SequencedMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__put_first.invoke_obj_obj_obj(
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
pub fn SequencedMap::put_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__put_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"putLast", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Inserts the given mapping into the map if it is not already present, or replaces the value of a mapping if it is already present (optional operation).
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#putLast(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::put_last(
  self : SequencedMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__put_last.invoke_obj_obj_obj(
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
pub fn SequencedMap::put_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"reversed", b"()Ljava/util/SequencedMap;", false,
)

///|
/// Returns a reverse-ordered view of this map.
/// signature: ()Ljava/util/SequencedMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#reversed()>
pub fn[K, V] SequencedMap::reversed(
  self : SequencedMap[K, V],
) -> SequencedMap[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedMap::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__sequenced_entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"sequencedEntrySet", b"()Ljava/util/SequencedSet;",
  false,
)

///|
/// Returns a `SequencedSet` view of this map's `#entrySet entrySet`.
/// signature: ()Ljava/util/SequencedSet<Ljava/util/Map$Entry<TK;TV;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedEntrySet()>
pub fn[K, V] SequencedMap::sequenced_entry_set(
  self : SequencedMap[K, V],
) -> SequencedSet[Map_Entry[K, V]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__sequenced_entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedSet::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::sequenced_entry_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__sequenced_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"sequencedKeySet", b"()Ljava/util/SequencedSet;", false,
)

///|
/// Returns a `SequencedSet` view of this map's `#keySet keySet`.
/// signature: ()Ljava/util/SequencedSet<TK;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedKeySet()>
pub fn[K, V] SequencedMap::sequenced_key_set(
  self : SequencedMap[K, V],
) -> SequencedSet[K]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__sequenced_key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedSet::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::sequenced_key_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_map__sequenced_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedMap", b"sequencedValues", b"()Ljava/util/SequencedCollection;",
  false,
)

///|
/// Returns a `SequencedCollection` view of this map's `#values values` collection.
/// signature: ()Ljava/util/SequencedCollection<TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedValues()>
pub fn[K, V] SequencedMap::sequenced_values(
  self : SequencedMap[K, V],
) -> SequencedCollection[V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_map__sequenced_values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedCollection::from_jobject(obj))
  }
}

///|
pub fn SequencedMap::sequenced_values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] SequencedMap::cast(
  obj : T,
) -> SequencedMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#size()>
pub fn[K, V] SequencedMap::size(self : SequencedMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/Map#isEmpty()>
pub fn[K, V] SequencedMap::is_empty(self : SequencedMap[K, V]) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] SequencedMap::contains_key(
  self : SequencedMap[K, V],
  key : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.contains_key(key)
}

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] SequencedMap::contains_value(
  self : SequencedMap[K, V],
  value : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.contains_value(value)
}

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] SequencedMap::get(
  self : SequencedMap[K, V],
  key : T?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.get(key)
}

///|
/// Associates the specified value with the specified key in this map (optional operation).
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::put(
  self : SequencedMap[K, V],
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
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] SequencedMap::remove(
  self : SequencedMap[K, V],
  key : T?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.remove(key)
}

///|
/// Copies all of the mappings from the specified map to this map (optional operation).
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] SequencedMap::put_all(
  self : SequencedMap[K, V],
  m : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_all(m)
}

///|
/// Removes all of the mappings from this map (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Map#clear()>
pub fn[K, V] SequencedMap::clear(self : SequencedMap[K, V]) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.clear()
}

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/Map#keySet()>
pub fn[K, V] SequencedMap::key_set(self : SequencedMap[K, V]) -> Set[K] {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.key_set()
}

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Map#values()>
pub fn[K, V] SequencedMap::values(self : SequencedMap[K, V]) -> Collection[V] {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.values()
}

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Map#entrySet()>
pub fn[K, V] SequencedMap::entry_set(
  self : SequencedMap[K, V],
) -> Set[Map_Entry[K, V]] {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.entry_set()
}

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/Map#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] SequencedMap::equals(
  self : SequencedMap[K, V],
  o : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#hashCode()>
pub fn[K, V] SequencedMap::hash_code(self : SequencedMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] SequencedMap::get_or_default(
  self : SequencedMap[K, V],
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
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] SequencedMap::for_each(
  self : SequencedMap[K, V],
  action : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] SequencedMap::replace_all(
  self : SequencedMap[K, V],
  function : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace_all(function)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::put_if_absent(
  self : SequencedMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] SequencedMap::remove_object(
  self : SequencedMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::replace_object(
  self : SequencedMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::replace(
  self : SequencedMap[K, V],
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
] SequencedMap::compute_if_absent(
  self : SequencedMap[K, V],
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
] SequencedMap::compute_if_present(
  self : SequencedMap[K, V],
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
] SequencedMap::compute(
  self : SequencedMap[K, V],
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
] SequencedMap::merge(
  self : SequencedMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SequencedMap::iter2(
  self : SequencedMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
