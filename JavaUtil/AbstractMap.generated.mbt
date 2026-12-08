///|
/// This class provides a skeletal implementation of the `Map` interface, to minimize the effort required to implement this interface.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap>
/// java: java.util.AbstractMap
pub struct AbstractMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for AbstractMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for AbstractMap[K, V] with fn from_jobject(
  obj,
) {
  AbstractMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for AbstractMap[K, V] with fn static_class_name() {
  Some(b"java/util/AbstractMap")
}

///|
pub impl[K, V] Eq for AbstractMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for AbstractMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for AbstractMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractMap with Eq::{equal, not_equal}

///|
pub extend AbstractMap with Hash::{hash_combine, hash}

///|
pub extend AbstractMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for AbstractMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("AbstractMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AbstractMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractMap {
  fn as_abstract_map(Self) -> AbstractMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsAbstractMap for AbstractMap[K, V] with fn as_abstract_map(self) {
  AbstractMap::from_jobject(self.0)
}

///|
pub extend AbstractMap with IsAbstractMap::{as_abstract_map}

///|
pub impl[K, V] @JavaLang.IsObject for AbstractMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsMap for AbstractMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend AbstractMap with IsMap::{as_map}

///|
let m_abstract_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#clear()>
pub fn[K, V] AbstractMap::clear(self : AbstractMap[K, V]) -> Unit {
  m_abstract_map__clear.invoke_void_0(self.0)
}

///|
let m_abstract_map__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a shallow copy of this `AbstractMap` instance: the keys and values themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#clone()>
pub fn[K, V] AbstractMap::clone(
  self : AbstractMap[K, V],
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let value = m_abstract_map__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_abstract_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] AbstractMap::contains_key(
  self : AbstractMap[K, V],
  key : T?,
) -> Bool {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_map__contains_key.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] AbstractMap::contains_value(
  self : AbstractMap[K, V],
  value : T?,
) -> Bool {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_map__contains_value.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#entrySet()>
pub fn[K, V] AbstractMap::entry_set(
  self : AbstractMap[K, V],
) -> Set[Map_Entry[K, V]] {
  let value = m_abstract_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_abstract_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] AbstractMap::equals(
  self : AbstractMap[K, V],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_map__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] AbstractMap::get(
  self : AbstractMap[K, V],
  key : T?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_map__get.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_abstract_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#hashCode()>
pub fn[K, V] AbstractMap::hash_code(self : AbstractMap[K, V]) -> Int32 {
  let value = m_abstract_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_map__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#isEmpty()>
pub fn[K, V] AbstractMap::is_empty(self : AbstractMap[K, V]) -> Bool {
  let value = m_abstract_map__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#keySet()>
pub fn[K, V] AbstractMap::key_set(self : AbstractMap[K, V]) -> Set[K] {
  let value = m_abstract_map__key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_abstract_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#AbstractMap()>
pub fn[K, V] AbstractMap::new() -> AbstractMap[K, V] {
  let made = m_abstract_map__new.invoke_new_0()
  match made {
    Some(obj) => AbstractMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] AbstractMap::put(
  self : AbstractMap[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_abstract_map__put.invoke_obj_obj_obj(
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
let m_abstract_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] AbstractMap::put_all(
  self : AbstractMap[K, V],
  m : T,
) -> Unit {
  m_abstract_map__put_all.invoke_void_obj(self.0, m.as_map().as_jobject())
}

///|
let m_abstract_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] AbstractMap::remove(
  self : AbstractMap[K, V],
  key : T?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_map__remove.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_abstract_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#size()>
pub fn[K, V] AbstractMap::size(self : AbstractMap[K, V]) -> Int32 {
  let value = m_abstract_map__size.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_map__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] AbstractMap::to_string_(self : AbstractMap[K, V]) -> String {
  let value = m_abstract_map__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_abstract_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#values()>
pub fn[K, V] AbstractMap::values(self : AbstractMap[K, V]) -> Collection[V] {
  let value = m_abstract_map__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] AbstractMap::cast(
  obj : T,
) -> AbstractMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] AbstractMap::get_or_default(
  self : AbstractMap[K, V],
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
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] AbstractMap::for_each(
  self : AbstractMap[K, V],
  action : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] AbstractMap::replace_all(
  self : AbstractMap[K, V],
  function : T,
) -> Unit {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.replace_all(function)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] AbstractMap::put_if_absent(
  self : AbstractMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] AbstractMap::remove_object(
  self : AbstractMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] AbstractMap::replace_object(
  self : AbstractMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] AbstractMap::replace(
  self : AbstractMap[K, V],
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
] AbstractMap::compute_if_absent(
  self : AbstractMap[K, V],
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
] AbstractMap::compute_if_present(
  self : AbstractMap[K, V],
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
] AbstractMap::compute(
  self : AbstractMap[K, V],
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
] AbstractMap::merge(
  self : AbstractMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] AbstractMap::iter2(
  self : AbstractMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
