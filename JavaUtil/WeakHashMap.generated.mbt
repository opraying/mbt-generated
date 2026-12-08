///|
/// Hash table based implementation of the `Map` interface, with weak keys.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/util/AbstractMap<TK;TV;>;Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap>
/// java: java.util.WeakHashMap
pub struct WeakHashMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for WeakHashMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for WeakHashMap[K, V] with fn from_jobject(
  obj,
) {
  WeakHashMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for WeakHashMap[K, V] with fn static_class_name() {
  Some(b"java/util/WeakHashMap")
}

///|
pub impl[K, V] Eq for WeakHashMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for WeakHashMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for WeakHashMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WeakHashMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WeakHashMap with Eq::{equal, not_equal}

///|
pub extend WeakHashMap with Hash::{hash_combine, hash}

///|
pub extend WeakHashMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for WeakHashMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("WeakHashMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WeakHashMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsWeakHashMap {
  fn as_weak_hash_map(Self) -> WeakHashMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsWeakHashMap for WeakHashMap[K, V] with fn as_weak_hash_map(
  self,
) {
  WeakHashMap::from_jobject(self.0)
}

///|
pub extend WeakHashMap with IsWeakHashMap::{as_weak_hash_map}

///|
pub impl[K, V] @JavaLang.IsObject for WeakHashMap[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WeakHashMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsAbstractMap for WeakHashMap[K, V] with fn as_abstract_map(self) {
  AbstractMap::from_jobject(self.0)
}

///|
pub extend WeakHashMap with IsAbstractMap::{as_abstract_map}

///|
pub impl[K, V] IsMap for WeakHashMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend WeakHashMap with IsMap::{as_map}

///|
let m_weak_hash_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"clear", b"()V", false,
)

///|
/// Removes all of the mappings from this map.
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#clear()>
pub fn[K, V] WeakHashMap::clear(self : WeakHashMap[K, V]) -> Unit {
  m_weak_hash_map__clear.invoke_void_0(self.0)
}

///|
let m_weak_hash_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] WeakHashMap::contains_key(
  self : WeakHashMap[K, V],
  key : T?,
) -> Bool {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_weak_hash_map__contains_key.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_weak_hash_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] WeakHashMap::contains_value(
  self : WeakHashMap[K, V],
  value : T?,
) -> Bool {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_weak_hash_map__contains_value.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_weak_hash_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#entrySet()>
pub fn[K, V] WeakHashMap::entry_set(
  self : WeakHashMap[K, V],
) -> Set[Map_Entry[K, V]] {
  let value = m_weak_hash_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_weak_hash_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false,
)

///|
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] WeakHashMap::for_each(
  self : WeakHashMap[K, V],
  action : T,
) -> Unit {
  m_weak_hash_map__for_each.invoke_void_obj(
    self.0,
    action.as_bi_consumer().as_jobject(),
  )
}

///|
let m_weak_hash_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] WeakHashMap::get(
  self : WeakHashMap[K, V],
  key : T?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_weak_hash_map__get.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_weak_hash_map__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#isEmpty()>
pub fn[K, V] WeakHashMap::is_empty(self : WeakHashMap[K, V]) -> Bool {
  let value = m_weak_hash_map__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_weak_hash_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#keySet()>
pub fn[K, V] WeakHashMap::key_set(self : WeakHashMap[K, V]) -> Set[K] {
  let value = m_weak_hash_map__key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_weak_hash_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty `WeakHashMap` with the default initial capacity (16) and load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#WeakHashMap()>
pub fn[K, V] WeakHashMap::new() -> WeakHashMap[K, V] {
  let made = m_weak_hash_map__new.invoke_new_0()
  match made {
    Some(obj) => WeakHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeakHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_weak_hash_map__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new, empty `WeakHashMap` with the given initial capacity and the default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#WeakHashMap(int)>
pub fn[K, V] WeakHashMap::new_int(
  initial_capacity : Int32,
) -> WeakHashMap[K, V] {
  let made = m_weak_hash_map__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => WeakHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeakHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_weak_hash_map__new_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"<init>", b"(IF)V", false,
)

///|
/// Constructs a new, empty `WeakHashMap` with the given initial capacity and the given load factor.
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#WeakHashMap(int,%20float)>
pub fn[K, V] WeakHashMap::new_int_float(
  initial_capacity : Int32,
  load_factor : Float,
) -> WeakHashMap[K, V] {
  let args = m_weak_hash_map__new_int_float.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  let made = m_weak_hash_map__new_int_float.invoke_new(args)
  m_weak_hash_map__new_int_float.release_args()
  match made {
    Some(obj) => WeakHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeakHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_weak_hash_map__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// Constructs a new `WeakHashMap` with the same mappings as the specified map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#WeakHashMap(java.util.Map)>
pub fn[K, V, T : IsMap] WeakHashMap::new_map(m : T) -> WeakHashMap[K, V] {
  let made = m_weak_hash_map__new_map.invoke_new_obj(m.as_map().as_jobject())
  match made {
    Some(obj) => WeakHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeakHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_weak_hash_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Associates the specified value with the specified key in this map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] WeakHashMap::put(
  self : WeakHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_weak_hash_map__put.invoke_obj_obj_obj(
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
let m_weak_hash_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// Copies all of the mappings from the specified map to this map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] WeakHashMap::put_all(
  self : WeakHashMap[K, V],
  m : T,
) -> Unit {
  m_weak_hash_map__put_all.invoke_void_obj(self.0, m.as_map().as_jobject())
}

///|
let m_weak_hash_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Removes the mapping for a key from this weak hash map if it is present.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] WeakHashMap::remove(
  self : WeakHashMap[K, V],
  key : T?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_weak_hash_map__remove.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_weak_hash_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"replaceAll", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] WeakHashMap::replace_all(
  self : WeakHashMap[K, V],
  function : T,
) -> Unit {
  m_weak_hash_map__replace_all.invoke_void_obj(
    self.0,
    function.as_bi_function().as_jobject(),
  )
}

///|
let m_weak_hash_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#size()>
pub fn[K, V] WeakHashMap::size(self : WeakHashMap[K, V]) -> Int32 {
  let value = m_weak_hash_map__size.invoke_i32_0(self.0)
  value
}

///|
let m_weak_hash_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/WeakHashMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/WeakHashMap#values()>
pub fn[K, V] WeakHashMap::values(self : WeakHashMap[K, V]) -> Collection[V] {
  let value = m_weak_hash_map__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] WeakHashMap::cast(
  obj : T,
) -> WeakHashMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] WeakHashMap::equals(
  self : WeakHashMap[K, V],
  o : T?,
) -> Bool {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#hashCode()>
pub fn[K, V] WeakHashMap::hash_code(self : WeakHashMap[K, V]) -> Int32 {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] WeakHashMap::to_string_(self : WeakHashMap[K, V]) -> String {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns a shallow copy of this `AbstractMap` instance: the keys and values themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#clone()>
pub fn[K, V] WeakHashMap::clone(
  self : WeakHashMap[K, V],
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.clone()
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] WeakHashMap::get_or_default(
  self : WeakHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] WeakHashMap::put_if_absent(
  self : WeakHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] WeakHashMap::remove_object(
  self : WeakHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] WeakHashMap::replace_object(
  self : WeakHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] WeakHashMap::replace(
  self : WeakHashMap[K, V],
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
] WeakHashMap::compute_if_absent(
  self : WeakHashMap[K, V],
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
] WeakHashMap::compute_if_present(
  self : WeakHashMap[K, V],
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
] WeakHashMap::compute(
  self : WeakHashMap[K, V],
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
] WeakHashMap::merge(
  self : WeakHashMap[K, V],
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
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] WeakHashMap::iter2(
  self : WeakHashMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
