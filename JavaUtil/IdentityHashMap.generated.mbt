///|
/// This class implements the `Map` interface with a hash table, using reference-equality in place of object-equality when comparing keys (and values).
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/util/AbstractMap<TK;TV;>;Ljava/util/Map<TK;TV;>;Ljava/io/Serializable;Ljava/lang/Cloneable;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap>
/// java: java.util.IdentityHashMap
pub struct IdentityHashMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for IdentityHashMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for IdentityHashMap[K, V] with fn from_jobject(
  obj,
) {
  IdentityHashMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for IdentityHashMap[K, V] with fn static_class_name() {
  Some(b"java/util/IdentityHashMap")
}

///|
pub impl[K, V] Eq for IdentityHashMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for IdentityHashMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for IdentityHashMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IdentityHashMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IdentityHashMap with Eq::{equal, not_equal}

///|
pub extend IdentityHashMap with Hash::{hash_combine, hash}

///|
pub extend IdentityHashMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for IdentityHashMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IdentityHashMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IdentityHashMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdentityHashMap {
  fn as_identity_hash_map(Self) -> IdentityHashMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsIdentityHashMap for IdentityHashMap[K, V] with fn as_identity_hash_map(
  self,
) {
  IdentityHashMap::from_jobject(self.0)
}

///|
pub extend IdentityHashMap with IsIdentityHashMap::{as_identity_hash_map}

///|
pub impl[K, V] @JavaIo.IsSerializable for IdentityHashMap[K, V] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IdentityHashMap with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[K, V] @JavaLang.IsCloneable for IdentityHashMap[K, V] with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend IdentityHashMap with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[K, V] @JavaLang.IsObject for IdentityHashMap[K, V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IdentityHashMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsAbstractMap for IdentityHashMap[K, V] with fn as_abstract_map(
  self,
) {
  AbstractMap::from_jobject(self.0)
}

///|
pub extend IdentityHashMap with IsAbstractMap::{as_abstract_map}

///|
pub impl[K, V] IsMap for IdentityHashMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend IdentityHashMap with IsMap::{as_map}

///|
let m_identity_hash_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"clear", b"()V", false,
)

///|
/// Removes all of the mappings from this map.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#clear()>
pub fn[K, V] IdentityHashMap::clear(self : IdentityHashMap[K, V]) -> Unit {
  m_identity_hash_map__clear.invoke_void_0(self.0)
}

///|
let m_identity_hash_map__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a shallow copy of this identity hash map: the keys and values themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#clone()>
pub fn[K, V] IdentityHashMap::clone(
  self : IdentityHashMap[K, V],
) -> @JavaLang.Object? {
  let value = m_identity_hash_map__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_identity_hash_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Tests whether the specified object reference is a key in this identity hash map.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] IdentityHashMap::contains_key(
  self : IdentityHashMap[K, V],
  key : T,
) -> Bool {
  let value = m_identity_hash_map__contains_key.invoke_bool_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_identity_hash_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Tests whether the specified object reference is a value in this identity hash map.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] IdentityHashMap::contains_value(
  self : IdentityHashMap[K, V],
  value : T,
) -> Bool {
  let value = m_identity_hash_map__contains_value.invoke_bool_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
let m_identity_hash_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#entrySet()>
pub fn[K, V] IdentityHashMap::entry_set(
  self : IdentityHashMap[K, V],
) -> Set[Map_Entry[K, V]]? {
  let value = m_identity_hash_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_identity_hash_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] IdentityHashMap::equals(
  self : IdentityHashMap[K, V],
  o : T,
) -> Bool {
  let value = m_identity_hash_map__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_identity_hash_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"forEach", b"(Ljava/util/function/BiConsumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] IdentityHashMap::for_each(
  self : IdentityHashMap[K, V],
  action : T,
) -> Unit {
  m_identity_hash_map__for_each.invoke_void_obj(
    self.0,
    action.as_bi_consumer().as_jobject(),
  )
}

///|
let m_identity_hash_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] IdentityHashMap::get(
  self : IdentityHashMap[K, V],
  key : T,
) -> V? {
  let value = m_identity_hash_map__get.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_identity_hash_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#hashCode()>
pub fn[K, V] IdentityHashMap::hash_code(self : IdentityHashMap[K, V]) -> Int32 {
  let value = m_identity_hash_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_identity_hash_map__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this identity hash map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#isEmpty()>
pub fn[K, V] IdentityHashMap::is_empty(self : IdentityHashMap[K, V]) -> Bool {
  let value = m_identity_hash_map__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_identity_hash_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns an identity-based set view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#keySet()>
pub fn[K, V] IdentityHashMap::key_set(self : IdentityHashMap[K, V]) -> Set[K]? {
  let value = m_identity_hash_map__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_identity_hash_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty identity hash map with a default expected maximum size (21).
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#IdentityHashMap()>
pub fn[K, V] IdentityHashMap::new() -> IdentityHashMap[K, V] {
  let made = m_identity_hash_map__new.invoke_new_0()
  match made {
    Some(obj) => IdentityHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IdentityHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity_hash_map__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new, empty map with the specified expected maximum size.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#IdentityHashMap(int)>
pub fn[K, V] IdentityHashMap::new_int(
  expected_max_size : Int32,
) -> IdentityHashMap[K, V] {
  let made = m_identity_hash_map__new_int.invoke_new_i32(expected_max_size)
  match made {
    Some(obj) => IdentityHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IdentityHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity_hash_map__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// Constructs a new identity hash map containing the keys-value mappings in the specified map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#IdentityHashMap(java.util.Map)>
pub fn[K, V, T : IsMap] IdentityHashMap::new_map(
  m : T,
) -> IdentityHashMap[K, V] {
  let made = m_identity_hash_map__new_map.invoke_new_obj(
    m.as_map().as_jobject(),
  )
  match made {
    Some(obj) => IdentityHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IdentityHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity_hash_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Associates the specified value with the specified key in this identity hash map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] IdentityHashMap::put(
  self : IdentityHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_identity_hash_map__put.invoke_obj_obj_obj(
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
let m_identity_hash_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// Copies all of the mappings from the specified map to this map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] IdentityHashMap::put_all(
  self : IdentityHashMap[K, V],
  m : T,
) -> Unit {
  m_identity_hash_map__put_all.invoke_void_obj(self.0, m.as_map().as_jobject())
}

///|
let m_identity_hash_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Removes the mapping for this key from this map if present.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] IdentityHashMap::remove(
  self : IdentityHashMap[K, V],
  key : T,
) -> V? {
  let value = m_identity_hash_map__remove.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_identity_hash_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"replaceAll", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] IdentityHashMap::replace_all(
  self : IdentityHashMap[K, V],
  function : T,
) -> Unit {
  m_identity_hash_map__replace_all.invoke_void_obj(
    self.0,
    function.as_bi_function().as_jobject(),
  )
}

///|
let m_identity_hash_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings in this identity hash map.
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#size()>
pub fn[K, V] IdentityHashMap::size(self : IdentityHashMap[K, V]) -> Int32 {
  let value = m_identity_hash_map__size.invoke_i32_0(self.0)
  value
}

///|
let m_identity_hash_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IdentityHashMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/IdentityHashMap#values()>
pub fn[K, V] IdentityHashMap::values(
  self : IdentityHashMap[K, V],
) -> Collection[V]? {
  let value = m_identity_hash_map__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collection::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] IdentityHashMap::cast(
  obj : T,
) -> IdentityHashMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] IdentityHashMap::to_string_(
  self : IdentityHashMap[K, V],
) -> String {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] IdentityHashMap::get_or_default(
  self : IdentityHashMap[K, V],
  key : T?,
  default_value : V?,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.get_or_default(key, default_value)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] IdentityHashMap::put_if_absent(
  self : IdentityHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] IdentityHashMap::remove_object(
  self : IdentityHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] IdentityHashMap::replace_object(
  self : IdentityHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] IdentityHashMap::replace(
  self : IdentityHashMap[K, V],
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
] IdentityHashMap::compute_if_absent(
  self : IdentityHashMap[K, V],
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
] IdentityHashMap::compute_if_present(
  self : IdentityHashMap[K, V],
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
] IdentityHashMap::compute(
  self : IdentityHashMap[K, V],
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
] IdentityHashMap::merge(
  self : IdentityHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] IdentityHashMap::iter2(
  self : IdentityHashMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
