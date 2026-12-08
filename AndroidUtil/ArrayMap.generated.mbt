///|
/// ArrayMap is a generic key->value mapping data structure that is designed to be more memory efficient than a traditional `java.util.HashMap`.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap>
/// java: android.util.ArrayMap
pub struct ArrayMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for ArrayMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for ArrayMap[K, V] with fn from_jobject(
  obj,
) {
  ArrayMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for ArrayMap[K, V] with fn static_class_name() {
  Some(b"android/util/ArrayMap")
}

///|
pub impl[K, V] Eq for ArrayMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for ArrayMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for ArrayMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayMap with Eq::{equal, not_equal}

///|
pub extend ArrayMap with Hash::{hash_combine, hash}

///|
pub extend ArrayMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for ArrayMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("ArrayMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArrayMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayMap {
  fn as_array_map(Self) -> ArrayMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsArrayMap for ArrayMap[K, V] with fn as_array_map(self) {
  ArrayMap::from_jobject(self.0)
}

///|
pub extend ArrayMap with IsArrayMap::{as_array_map}

///|
pub impl[K, V] @JavaLang.IsObject for ArrayMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArrayMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] @JavaUtil.IsMap for ArrayMap[K, V] with fn as_map(self) {
  @JavaUtil.Map::from_jobject(self.0)
}

///|
pub extend ArrayMap with @JavaUtil.IsMap::{as_map}

///|
let m_array_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"clear", b"()V", false,
)

///|
/// Make the array map empty.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#clear()>
pub fn[K, V] ArrayMap::clear(self : ArrayMap[K, V]) -> Unit {
  m_array_map__clear.invoke_void_0(self.0)
}

///|
let m_array_map__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"containsAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Determine if the array map contains all of the keys in the given collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#containsAll(java.util.Collection)>
pub fn[K, V, T : @JavaUtil.IsCollection] ArrayMap::contains_all(
  self : ArrayMap[K, V],
  collection : T,
) -> Bool {
  let value = m_array_map__contains_all.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Check whether a key exists in the array.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] ArrayMap::contains_key(
  self : ArrayMap[K, V],
  key : T,
) -> Bool {
  let value = m_array_map__contains_key.invoke_bool_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_array_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Check whether a value exists in the array.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] ArrayMap::contains_value(
  self : ArrayMap[K, V],
  value : T,
) -> Bool {
  let value = m_array_map__contains_value.invoke_bool_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
let m_array_map__ensure_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"ensureCapacity", b"(I)V", false,
)

///|
/// Ensure the array map can hold at least minimumCapacity items.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#ensureCapacity(int)>
pub fn[K, V] ArrayMap::ensure_capacity(
  self : ArrayMap[K, V],
  minimum_capacity : Int32,
) -> Unit {
  m_array_map__ensure_capacity.invoke_void_i32(self.0, minimum_capacity)
}

///|
let m_array_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Return a `java.util.Set` for iterating over and interacting with all mappings in the array map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#entrySet()>
pub fn[K, V] ArrayMap::entry_set(
  self : ArrayMap[K, V],
) -> @JavaUtil.Set[@JavaUtil.Map_Entry[K, V]]? {
  let value = m_array_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_array_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// This implementation returns false if the object is not a map, or if the maps have different sizes.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] ArrayMap::equals(
  self : ArrayMap[K, V],
  object : T?,
) -> Bool {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_map__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false,
)

///|
/// Performs the given action for all elements in the stored order.
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] ArrayMap::for_each(
  self : ArrayMap[K, V],
  action : T,
) -> Unit {
  m_array_map__for_each.invoke_void_obj(
    self.0,
    action.as_bi_consumer().as_jobject(),
  )
}

///|
let m_array_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Retrieve a value from the array.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] ArrayMap::get(
  self : ArrayMap[K, V],
  key : T,
) -> V? {
  let value = m_array_map__get.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_array_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#hashCode()>
pub fn[K, V] ArrayMap::hash_code(self : ArrayMap[K, V]) -> Int32 {
  let value = m_array_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_array_map__index_of_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"indexOfKey", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of a key in the set.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#indexOfKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] ArrayMap::index_of_key(
  self : ArrayMap[K, V],
  key : T,
) -> Int32 {
  let value = m_array_map__index_of_key.invoke_i32_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_array_map__index_of_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"indexOfValue", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns an index for which `#valueAt` would return the specified value, or a negative number if no keys map to the specified value.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#indexOfValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] ArrayMap::index_of_value(
  self : ArrayMap[K, V],
  value : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_array_map__index_of_value.invoke_i32_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
pub fn ArrayMap::index_of_value_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_array_map__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"isEmpty", b"()Z", false,
)

///|
/// Return true if the array map contains no items.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#isEmpty()>
pub fn[K, V] ArrayMap::is_empty(self : ArrayMap[K, V]) -> Bool {
  let value = m_array_map__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_array_map__key_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"keyAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Return the key at the given index in the array.
/// signature: (I)TK;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#keyAt(int)>
pub fn[K : @JniRuntime.JavaObject, V] ArrayMap::key_at(
  self : ArrayMap[K, V],
  index : Int32,
) -> K? {
  let value = m_array_map__key_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_array_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Return a `java.util.Set` for iterating over and interacting with all keys in the array map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#keySet()>
pub fn[K, V] ArrayMap::key_set(self : ArrayMap[K, V]) -> @JavaUtil.Set[K]? {
  let value = m_array_map__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_array_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"<init>", b"()V", false,
)

///|
/// Create a new empty ArrayMap.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#ArrayMap()>
pub fn[K, V] ArrayMap::new() -> ArrayMap[K, V] {
  let made = m_array_map__new.invoke_new_0()
  match made {
    Some(obj) => ArrayMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_map__new_array_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"<init>", b"(Landroid/util/ArrayMap;)V", false,
)

///|
/// Create a new ArrayMap with the mappings from the given ArrayMap.
/// signature: (Landroid/util/ArrayMap<TK;TV;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#ArrayMap(android.util.ArrayMap)>
pub fn[K, V, T : IsArrayMap] ArrayMap::new_array_map(map : T) -> ArrayMap[K, V] {
  let made = m_array_map__new_array_map.invoke_new_obj(
    map.as_array_map().as_jobject(),
  )
  match made {
    Some(obj) => ArrayMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_map__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"<init>", b"(I)V", false,
)

///|
/// Create a new ArrayMap with a given initial capacity.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#ArrayMap(int)>
pub fn[K, V] ArrayMap::new_int(capacity : Int32) -> ArrayMap[K, V] {
  let made = m_array_map__new_int.invoke_new_i32(capacity)
  match made {
    Some(obj) => ArrayMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Add a new value to the array map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] ArrayMap::put(
  self : ArrayMap[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_array_map__put.invoke_obj_obj_obj(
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
let m_array_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"putAll", b"(Landroid/util/ArrayMap;)V", false,
)

///|
/// Perform a `#put(Object, Object)` of all key/value pairs in array
/// signature: (Landroid/util/ArrayMap<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#putAll(android.util.ArrayMap)>
pub fn[K, V, T : IsArrayMap] ArrayMap::put_all(
  self : ArrayMap[K, V],
  array : T,
) -> Unit {
  m_array_map__put_all.invoke_void_obj(
    self.0,
    array.as_array_map().as_jobject(),
  )
}

///|
let m_array_map__put_all_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// Perform a `#put(Object, Object)` of all key/value pairs in map
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#putAll(java.util.Map)>
pub fn[K, V, T : @JavaUtil.IsMap] ArrayMap::put_all_map(
  self : ArrayMap[K, V],
  map : T,
) -> Unit {
  m_array_map__put_all_map.invoke_void_obj(self.0, map.as_map().as_jobject())
}

///|
let m_array_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Remove an existing key from the array map.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] ArrayMap::remove(
  self : ArrayMap[K, V],
  key : T,
) -> V? {
  let value = m_array_map__remove.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_array_map__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Remove all keys in the array map that exist in the given collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#removeAll(java.util.Collection)>
pub fn[K, V, T : @JavaUtil.IsCollection] ArrayMap::remove_all(
  self : ArrayMap[K, V],
  collection : T,
) -> Bool {
  let value = m_array_map__remove_all.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_map__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"removeAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Remove the key/value mapping at the given index.
/// signature: (I)TV;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#removeAt(int)>
pub fn[K, V : @JniRuntime.JavaObject] ArrayMap::remove_at(
  self : ArrayMap[K, V],
  index : Int32,
) -> V? {
  let value = m_array_map__remove_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_array_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"replaceAll", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] ArrayMap::replace_all(
  self : ArrayMap[K, V],
  function : T,
) -> Unit {
  m_array_map__replace_all.invoke_void_obj(
    self.0,
    function.as_bi_function().as_jobject(),
  )
}

///|
let m_array_map__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Remove all keys in the array map that do not exist in the given collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#retainAll(java.util.Collection)>
pub fn[K, V, T : @JavaUtil.IsCollection] ArrayMap::retain_all(
  self : ArrayMap[K, V],
  collection : T,
) -> Bool {
  let value = m_array_map__retain_all.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_map__set_value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"setValueAt", b"(ILjava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Set the value at a given index in the array.
/// signature: (ITV;)TV;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#setValueAt(int,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject] ArrayMap::set_value_at(
  self : ArrayMap[K, V],
  index : Int32,
  value : V,
) -> V? {
  let value = m_array_map__set_value_at.invoke_obj_i32_obj(
    self.0,
    index,
    value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_array_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"size", b"()I", false,
)

///|
/// Return the number of items in this array map.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#size()>
pub fn[K, V] ArrayMap::size(self : ArrayMap[K, V]) -> Int32 {
  let value = m_array_map__size.invoke_i32_0(self.0)
  value
}

///|
let m_array_map__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This implementation composes a string by iterating over its mappings.
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#toString()>
pub fn[K, V] ArrayMap::to_string_(self : ArrayMap[K, V]) -> String? {
  let value = m_array_map__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_array_map__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"valueAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Return the value at the given index in the array.
/// signature: (I)TV;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#valueAt(int)>
pub fn[K, V : @JniRuntime.JavaObject] ArrayMap::value_at(
  self : ArrayMap[K, V],
  index : Int32,
) -> V? {
  let value = m_array_map__value_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_array_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArrayMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Return a `java.util.Collection` for iterating over and interacting with all values in the array map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/android/util/ArrayMap#values()>
pub fn[K, V] ArrayMap::values(
  self : ArrayMap[K, V],
) -> @JavaUtil.Collection[V]? {
  let value = m_array_map__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Collection::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] ArrayMap::cast(
  obj : T,
) -> ArrayMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] ArrayMap::get_or_default(
  self : ArrayMap[K, V],
  key : T?,
  default_value : V?,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
  super_.get_or_default(key, default_value)
}

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] ArrayMap::put_if_absent(
  self : ArrayMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] ArrayMap::remove_object(
  self : ArrayMap[K, V],
  key : T0?,
  value : T1?,
) -> Bool {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
  super_.remove_object(key, value)
}

///|
/// Replaces the entry for the specified key only if currently mapped to the specified value.
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/Map#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] ArrayMap::replace_object(
  self : ArrayMap[K, V],
  key : K,
  old_value : V?,
  new_value : V,
) -> Bool {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
  super_.replace_object(key, old_value, new_value)
}

///|
/// Replaces the entry for the specified key only if it is currently mapped to some value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] ArrayMap::replace(
  self : ArrayMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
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
] ArrayMap::compute_if_absent(
  self : ArrayMap[K, V],
  key : K,
  mapping_function : T,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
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
] ArrayMap::compute_if_present(
  self : ArrayMap[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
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
] ArrayMap::compute(
  self : ArrayMap[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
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
] ArrayMap::merge(
  self : ArrayMap[K, V],
  key : K,
  value : V,
  remapping_function : T,
) -> V? {
  let super_ : @JavaUtil.Map[K, V] = @JavaUtil.Map::from_jobject(self.0)
  super_.merge(key, value, remapping_function)
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] ArrayMap::iter2(
  self : ArrayMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
