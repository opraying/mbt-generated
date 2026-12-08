///|
/// A `SortedMap` extended with navigation methods returning the closest matches for given search targets.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap>
/// java: java.util.NavigableMap
pub struct NavigableMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for NavigableMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for NavigableMap[K, V] with fn from_jobject(
  obj,
) {
  NavigableMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for NavigableMap[K, V] with fn static_class_name() {
  Some(b"java/util/NavigableMap")
}

///|
pub impl[K, V] Eq for NavigableMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for NavigableMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for NavigableMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigableMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigableMap with Eq::{equal, not_equal}

///|
pub extend NavigableMap with Hash::{hash_combine, hash}

///|
pub extend NavigableMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for NavigableMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("NavigableMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NavigableMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigableMap {
  fn as_navigable_map(Self) -> NavigableMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsNavigableMap for NavigableMap[K, V] with fn as_navigable_map(
  self,
) {
  NavigableMap::from_jobject(self.0)
}

///|
pub extend NavigableMap with IsNavigableMap::{as_navigable_map}

///|
pub impl[K, V] @JavaLang.IsObject for NavigableMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigableMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsMap for NavigableMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend NavigableMap with IsMap::{as_map}

///|
pub impl[K, V] IsSequencedMap for NavigableMap[K, V] with fn as_sequenced_map(
  self,
) {
  SequencedMap::from_jobject(self.0)
}

///|
pub extend NavigableMap with IsSequencedMap::{as_sequenced_map}

///|
pub impl[K, V] IsSortedMap for NavigableMap[K, V] with fn as_sorted_map(self) {
  SortedMap::from_jobject(self.0)
}

///|
pub extend NavigableMap with IsSortedMap::{as_sorted_map}

///|
let m_navigable_map__ceiling_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"ceilingEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;",
  false,
)

///|
/// Returns a key-value mapping associated with the least key greater than or equal to the given key, or `null` if there is no such key.
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#ceilingEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::ceiling_entry(
  self : NavigableMap[K, V],
  key : K,
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__ceiling_entry.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__ceiling_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"ceilingKey", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the least key greater than or equal to the given key, or `null` if there is no such key.
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#ceilingKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::ceiling_key(
  self : NavigableMap[K, V],
  key : K,
) -> K? {
  let value = m_navigable_map__ceiling_key.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_navigable_map__descending_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"descendingKeySet", b"()Ljava/util/NavigableSet;",
  false,
)

///|
/// Returns a reverse order `NavigableSet` view of the keys contained in this map.
/// signature: ()Ljava/util/NavigableSet<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#descendingKeySet()>
pub fn[K, V] NavigableMap::descending_key_set(
  self : NavigableMap[K, V],
) -> NavigableSet[K] {
  let value = m_navigable_map__descending_key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

///|
let m_navigable_map__descending_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"descendingMap", b"()Ljava/util/NavigableMap;", false,
)

///|
/// Returns a reverse order view of the mappings contained in this map.
/// signature: ()Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#descendingMap()>
pub fn[K, V] NavigableMap::descending_map(
  self : NavigableMap[K, V],
) -> NavigableMap[K, V] {
  let value = m_navigable_map__descending_map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_navigable_map__first_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"firstEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Returns a key-value mapping associated with the least key in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#firstEntry()>
pub fn[K, V] NavigableMap::first_entry(
  self : NavigableMap[K, V],
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__first_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__floor_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"floorEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;",
  false,
)

///|
/// Returns a key-value mapping associated with the greatest key less than or equal to the given key, or `null` if there is no such key.
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#floorEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::floor_entry(
  self : NavigableMap[K, V],
  key : K,
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__floor_entry.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__floor_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"floorKey", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the greatest key less than or equal to the given key, or `null` if there is no such key.
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#floorKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::floor_key(
  self : NavigableMap[K, V],
  key : K,
) -> K? {
  let value = m_navigable_map__floor_key.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_navigable_map__head_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"headMap", b"(Ljava/lang/Object;)Ljava/util/SortedMap;",
  false,
)

///|
/// Equivalent to `headMap(toKey, false)`.
/// signature: (TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#headMap(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::head_map(
  self : NavigableMap[K, V],
  to_key : K,
) -> SortedMap[K, V] {
  let value = m_navigable_map__head_map.invoke_obj_obj(
    self.0,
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
let m_navigable_map__head_map_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"headMap", b"(Ljava/lang/Object;Z)Ljava/util/NavigableMap;",
  false,
)

///|
/// Returns a view of the portion of this map whose keys are less than (or equal to, if `inclusive` is true) `toKey`.
/// signature: (TK;Z)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#headMap(java.lang.Object,%20boolean)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::head_map_bool(
  self : NavigableMap[K, V],
  to_key : K,
  inclusive : Bool,
) -> NavigableMap[K, V] {
  let args = m_navigable_map__head_map_bool.borrow_args(2)
  let held0 = to_key.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_navigable_map__head_map_bool.invoke_obj(self.0, args)
  m_navigable_map__head_map_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_navigable_map__higher_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"higherEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;",
  false,
)

///|
/// Returns a key-value mapping associated with the least key strictly greater than the given key, or `null` if there is no such key.
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#higherEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::higher_entry(
  self : NavigableMap[K, V],
  key : K,
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__higher_entry.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__higher_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"higherKey", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the least key strictly greater than the given key, or `null` if there is no such key.
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#higherKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::higher_key(
  self : NavigableMap[K, V],
  key : K,
) -> K? {
  let value = m_navigable_map__higher_key.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_navigable_map__last_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"lastEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Returns a key-value mapping associated with the greatest key in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#lastEntry()>
pub fn[K, V] NavigableMap::last_entry(
  self : NavigableMap[K, V],
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__last_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__lower_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"lowerEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;",
  false,
)

///|
/// Returns a key-value mapping associated with the greatest key strictly less than the given key, or `null` if there is no such key.
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#lowerEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::lower_entry(
  self : NavigableMap[K, V],
  key : K,
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__lower_entry.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__lower_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"lowerKey", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the greatest key strictly less than the given key, or `null` if there is no such key.
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#lowerKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::lower_key(
  self : NavigableMap[K, V],
  key : K,
) -> K? {
  let value = m_navigable_map__lower_key.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_navigable_map__navigable_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"navigableKeySet", b"()Ljava/util/NavigableSet;", false,
)

///|
/// Returns a `NavigableSet` view of the keys contained in this map.
/// signature: ()Ljava/util/NavigableSet<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#navigableKeySet()>
pub fn[K, V] NavigableMap::navigable_key_set(
  self : NavigableMap[K, V],
) -> NavigableSet[K] {
  let value = m_navigable_map__navigable_key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

///|
let m_navigable_map__poll_first_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"pollFirstEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Removes and returns a key-value mapping associated with the least key in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#pollFirstEntry()>
pub fn[K, V] NavigableMap::poll_first_entry(
  self : NavigableMap[K, V],
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__poll_first_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__poll_last_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"pollLastEntry", b"()Ljava/util/Map$Entry;", false,
)

///|
/// Removes and returns a key-value mapping associated with the greatest key in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#pollLastEntry()>
pub fn[K, V] NavigableMap::poll_last_entry(
  self : NavigableMap[K, V],
) -> Map_Entry[K, V]? {
  let value = m_navigable_map__poll_last_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

///|
let m_navigable_map__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"reversed", b"()Ljava/util/NavigableMap;", false,
)

///|
/// This method is equivalent to `#descendingMap descendingMap`.
/// signature: ()Ljava/util/NavigableMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#reversed()>
pub fn[K, V] NavigableMap::reversed(
  self : NavigableMap[K, V],
) -> NavigableMap[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_navigable_map__reversed.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
pub fn NavigableMap::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_navigable_map__sub_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"subMap", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;",
  false,
)

///|
/// Equivalent to `subMap(fromKey, true, toKey, false)`.
/// signature: (TK;TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#subMap(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::sub_map(
  self : NavigableMap[K, V],
  from_key : K,
  to_key : K,
) -> SortedMap[K, V] {
  let value = m_navigable_map__sub_map.invoke_obj_obj_obj(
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
let m_navigable_map__sub_map_bool_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"subMap", b"(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;",
  false,
)

///|
/// Returns a view of the portion of this map whose keys range from `fromKey` to `toKey`.
/// signature: (TK;ZTK;Z)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#subMap(java.lang.Object,%20boolean,%20java.lang.Object,%20boolean)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::sub_map_bool_object_bool(
  self : NavigableMap[K, V],
  from_key : K,
  from_inclusive : Bool,
  to_key : K,
  to_inclusive : Bool,
) -> NavigableMap[K, V] {
  let args = m_navigable_map__sub_map_bool_object_bool.borrow_args(4)
  let held0 = from_key.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, from_inclusive)
  let held2 = to_key.as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, to_inclusive)
  let value = m_navigable_map__sub_map_bool_object_bool.invoke_obj(self.0, args)
  m_navigable_map__sub_map_bool_object_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_navigable_map__tail_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"tailMap", b"(Ljava/lang/Object;)Ljava/util/SortedMap;",
  false,
)

///|
/// Equivalent to `tailMap(fromKey, true)`.
/// signature: (TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#tailMap(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::tail_map(
  self : NavigableMap[K, V],
  from_key : K,
) -> SortedMap[K, V] {
  let value = m_navigable_map__tail_map.invoke_obj_obj(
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
let m_navigable_map__tail_map_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableMap", b"tailMap", b"(Ljava/lang/Object;Z)Ljava/util/NavigableMap;",
  false,
)

///|
/// Returns a view of the portion of this map whose keys are greater than (or equal to, if `inclusive` is true) `fromKey`.
/// signature: (TK;Z)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#tailMap(java.lang.Object,%20boolean)>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::tail_map_bool(
  self : NavigableMap[K, V],
  from_key : K,
  inclusive : Bool,
) -> NavigableMap[K, V] {
  let args = m_navigable_map__tail_map_bool.borrow_args(2)
  let held0 = from_key.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_navigable_map__tail_map_bool.invoke_obj(self.0, args)
  m_navigable_map__tail_map_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] NavigableMap::cast(
  obj : T,
) -> NavigableMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the comparator used to order the keys in this map, or `null` if this map uses the `Comparable` natural ordering} of its keys.
/// signature: ()Ljava/util/Comparator<-TK;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#comparator()>
pub fn[K, V] NavigableMap::comparator(
  self : NavigableMap[K, V],
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.comparator()
}

///|
/// Returns the first (lowest) key currently in this map.
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#firstKey()>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::first_key(
  self : NavigableMap[K, V],
) -> K? {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.first_key()
}

///|
/// Returns the last (highest) key currently in this map.
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#lastKey()>
pub fn[K : @JniRuntime.JavaObject, V] NavigableMap::last_key(
  self : NavigableMap[K, V],
) -> K? {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.last_key()
}

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#keySet()>
pub fn[K, V] NavigableMap::key_set(self : NavigableMap[K, V]) -> Set[K] {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.key_set()
}

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#values()>
pub fn[K, V] NavigableMap::values(self : NavigableMap[K, V]) -> Collection[V] {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.values()
}

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#entrySet()>
pub fn[K, V] NavigableMap::entry_set(
  self : NavigableMap[K, V],
) -> Set[Map_Entry[K, V]] {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.entry_set()
}

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#putFirst(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::put_first(
  self : NavigableMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.put_first(k, v)
}

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedMap#putLast(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::put_last(
  self : NavigableMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  let super_ : SortedMap[K, V] = SortedMap::from_jobject(self.0)
  super_.put_last(k, v)
}

///|
/// Returns a `SequencedSet` view of this map's `#keySet keySet`.
/// signature: ()Ljava/util/SequencedSet<TK;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedKeySet()>
pub fn[K, V] NavigableMap::sequenced_key_set(
  self : NavigableMap[K, V],
) -> SequencedSet[K]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_key_set()
}

///|
/// Returns a `SequencedCollection` view of this map's `#values values` collection.
/// signature: ()Ljava/util/SequencedCollection<TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedValues()>
pub fn[K, V] NavigableMap::sequenced_values(
  self : NavigableMap[K, V],
) -> SequencedCollection[V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_values()
}

///|
/// Returns a `SequencedSet` view of this map's `#entrySet entrySet`.
/// signature: ()Ljava/util/SequencedSet<Ljava/util/Map$Entry<TK;TV;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedEntrySet()>
pub fn[K, V] NavigableMap::sequenced_entry_set(
  self : NavigableMap[K, V],
) -> SequencedSet[Map_Entry[K, V]]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_entry_set()
}

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#size()>
pub fn[K, V] NavigableMap::size(self : NavigableMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/Map#isEmpty()>
pub fn[K, V] NavigableMap::is_empty(self : NavigableMap[K, V]) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] NavigableMap::contains_key(
  self : NavigableMap[K, V],
  key : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.contains_key(key)
}

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] NavigableMap::contains_value(
  self : NavigableMap[K, V],
  value : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.contains_value(value)
}

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] NavigableMap::get(
  self : NavigableMap[K, V],
  key : T?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.get(key)
}

///|
/// Associates the specified value with the specified key in this map (optional operation).
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::put(
  self : NavigableMap[K, V],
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
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] NavigableMap::remove(
  self : NavigableMap[K, V],
  key : T?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.remove(key)
}

///|
/// Copies all of the mappings from the specified map to this map (optional operation).
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] NavigableMap::put_all(
  self : NavigableMap[K, V],
  m : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_all(m)
}

///|
/// Removes all of the mappings from this map (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Map#clear()>
pub fn[K, V] NavigableMap::clear(self : NavigableMap[K, V]) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/Map#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] NavigableMap::equals(
  self : NavigableMap[K, V],
  o : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#hashCode()>
pub fn[K, V] NavigableMap::hash_code(self : NavigableMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] NavigableMap::get_or_default(
  self : NavigableMap[K, V],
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
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] NavigableMap::for_each(
  self : NavigableMap[K, V],
  action : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] NavigableMap::replace_all(
  self : NavigableMap[K, V],
  function : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace_all(function)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::put_if_absent(
  self : NavigableMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] NavigableMap::remove_object(
  self : NavigableMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::replace_object(
  self : NavigableMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::replace(
  self : NavigableMap[K, V],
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
] NavigableMap::compute_if_absent(
  self : NavigableMap[K, V],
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
] NavigableMap::compute_if_present(
  self : NavigableMap[K, V],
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
] NavigableMap::compute(
  self : NavigableMap[K, V],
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
] NavigableMap::merge(
  self : NavigableMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] NavigableMap::iter2(
  self : NavigableMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
