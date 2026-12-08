///|
/// A specialized `Map` implementation for use with enum type keys.
/// signature: <K:Ljava/lang/Enum<TK;>;V:Ljava/lang/Object;>Ljava/util/AbstractMap<TK;TV;>;Ljava/io/Serializable;Ljava/lang/Cloneable;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap>
/// java: java.util.EnumMap
pub struct EnumMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for EnumMap[K, V] with fn as_jobject(self) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for EnumMap[K, V] with fn from_jobject(
  obj,
) {
  EnumMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for EnumMap[K, V] with fn static_class_name() {
  Some(b"java/util/EnumMap")
}

///|
pub impl[K, V] Eq for EnumMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for EnumMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for EnumMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EnumMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EnumMap with Eq::{equal, not_equal}

///|
pub extend EnumMap with Hash::{hash_combine, hash}

///|
pub extend EnumMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for EnumMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("EnumMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EnumMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnumMap {
  fn as_enum_map(Self) -> EnumMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsEnumMap for EnumMap[K, V] with fn as_enum_map(self) {
  EnumMap::from_jobject(self.0)
}

///|
pub extend EnumMap with IsEnumMap::{as_enum_map}

///|
pub impl[K, V] @JavaIo.IsSerializable for EnumMap[K, V] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend EnumMap with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[K, V] @JavaLang.IsCloneable for EnumMap[K, V] with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend EnumMap with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[K, V] @JavaLang.IsObject for EnumMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EnumMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsAbstractMap for EnumMap[K, V] with fn as_abstract_map(self) {
  AbstractMap::from_jobject(self.0)
}

///|
pub extend EnumMap with IsAbstractMap::{as_abstract_map}

///|
pub impl[K, V] IsMap for EnumMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend EnumMap with IsMap::{as_map}

///|
let m_enum_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"clear", b"()V", false,
)

///|
/// Removes all mappings from this map.
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#clear()>
pub fn[K, V] EnumMap::clear(self : EnumMap[K, V]) -> Unit {
  m_enum_map__clear.invoke_void_0(self.0)
}

///|
let m_enum_map__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"clone", b"()Ljava/util/EnumMap;", false,
)

///|
/// Returns a shallow copy of this enum map.
/// signature: ()Ljava/util/EnumMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#clone()>
pub fn[K, V] EnumMap::clone(self : EnumMap[K, V]) -> EnumMap[K, V]? {
  let value = m_enum_map__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(EnumMap::from_jobject(obj))
  }
}

///|
let m_enum_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] EnumMap::contains_key(
  self : EnumMap[K, V],
  key : T,
) -> Bool {
  let value = m_enum_map__contains_key.invoke_bool_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_enum_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] EnumMap::contains_value(
  self : EnumMap[K, V],
  value : T,
) -> Bool {
  let value = m_enum_map__contains_value.invoke_bool_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
let m_enum_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#entrySet()>
pub fn[K, V] EnumMap::entry_set(self : EnumMap[K, V]) -> Set[Map_Entry[K, V]]? {
  let value = m_enum_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_enum_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] EnumMap::equals(
  self : EnumMap[K, V],
  o : T,
) -> Bool {
  let value = m_enum_map__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_enum_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] EnumMap::get(
  self : EnumMap[K, V],
  key : T,
) -> V? {
  let value = m_enum_map__get.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_enum_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#hashCode()>
pub fn[K, V] EnumMap::hash_code(self : EnumMap[K, V]) -> Int32 {
  let value = m_enum_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_enum_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#keySet()>
pub fn[K, V] EnumMap::key_set(self : EnumMap[K, V]) -> Set[K]? {
  let value = m_enum_map__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_enum_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"<init>", b"(Ljava/lang/Class;)V", false,
)

///|
/// Creates an empty enum map with the specified key type.
/// signature: (Ljava/lang/Class<TK;>;)V
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#EnumMap(java.lang.Class)>
pub fn[K, V, T : @JavaLang.IsClass] EnumMap::new(key_type : T) -> EnumMap[K, V] {
  let made = m_enum_map__new.invoke_new_obj(key_type.as_class().as_jobject())
  match made {
    Some(obj) => EnumMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EnumMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_enum_map__new_enum_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"<init>", b"(Ljava/util/EnumMap;)V", false,
)

///|
/// Creates an enum map with the same key type as the specified enum map, initially containing the same mappings (if any).
/// signature: (Ljava/util/EnumMap<TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#EnumMap(java.util.EnumMap)>
pub fn[K, V, T : IsEnumMap] EnumMap::new_enum_map(m : T) -> EnumMap[K, V] {
  let made = m_enum_map__new_enum_map.invoke_new_obj(
    m.as_enum_map().as_jobject(),
  )
  match made {
    Some(obj) => EnumMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EnumMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_enum_map__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// Creates an enum map initialized from the specified map.
/// signature: (Ljava/util/Map<TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#EnumMap(java.util.Map)>
pub fn[K, V, T : IsMap] EnumMap::new_map(m : T) -> EnumMap[K, V] {
  let made = m_enum_map__new_map.invoke_new_obj(m.as_map().as_jobject())
  match made {
    Some(obj) => EnumMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EnumMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_enum_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"put", b"(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Associates the specified value with the specified key in this map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#put(java.lang.Enum,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] EnumMap::put(
  self : EnumMap[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_enum_map__put.invoke_obj_obj_obj(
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
let m_enum_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// Copies all of the mappings from the specified map to this map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] EnumMap::put_all(self : EnumMap[K, V], m : T) -> Unit {
  m_enum_map__put_all.invoke_void_obj(self.0, m.as_map().as_jobject())
}

///|
let m_enum_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Removes the mapping for this key from this map if present.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] EnumMap::remove(
  self : EnumMap[K, V],
  key : T,
) -> V? {
  let value = m_enum_map__remove.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_enum_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#size()>
pub fn[K, V] EnumMap::size(self : EnumMap[K, V]) -> Int32 {
  let value = m_enum_map__size.invoke_i32_0(self.0)
  value
}

///|
let m_enum_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumMap#values()>
pub fn[K, V] EnumMap::values(self : EnumMap[K, V]) -> Collection[V]? {
  let value = m_enum_map__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collection::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] EnumMap::cast(
  obj : T,
) -> EnumMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#isEmpty()>
pub fn[K, V] EnumMap::is_empty(self : EnumMap[K, V]) -> Bool {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] EnumMap::to_string_(self : EnumMap[K, V]) -> String {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] EnumMap::get_or_default(
  self : EnumMap[K, V],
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
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] EnumMap::for_each(
  self : EnumMap[K, V],
  action : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] EnumMap::replace_all(
  self : EnumMap[K, V],
  function : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace_all(function)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] EnumMap::put_if_absent(
  self : EnumMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] EnumMap::remove_object(
  self : EnumMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] EnumMap::replace_object(
  self : EnumMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] EnumMap::replace(
  self : EnumMap[K, V],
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
] EnumMap::compute_if_absent(
  self : EnumMap[K, V],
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
] EnumMap::compute_if_present(
  self : EnumMap[K, V],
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
] EnumMap::compute(
  self : EnumMap[K, V],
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
] EnumMap::merge(
  self : EnumMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] EnumMap::iter2(
  self : EnumMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
