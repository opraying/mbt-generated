///|
/// Hash table and linked list implementation of the `Map` interface, with well-defined encounter order.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/util/HashMap<TK;TV;>;Ljava/util/SequencedMap<TK;TV;>;Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap>
/// java: java.util.LinkedHashMap
pub struct LinkedHashMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for LinkedHashMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for LinkedHashMap[K, V] with fn from_jobject(
  obj,
) {
  LinkedHashMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for LinkedHashMap[K, V] with fn static_class_name() {
  Some(b"java/util/LinkedHashMap")
}

///|
pub impl[K, V] Eq for LinkedHashMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for LinkedHashMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for LinkedHashMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkedHashMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkedHashMap with Eq::{equal, not_equal}

///|
pub extend LinkedHashMap with Hash::{hash_combine, hash}

///|
pub extend LinkedHashMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for LinkedHashMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinkedHashMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinkedHashMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkedHashMap {
  fn as_linked_hash_map(Self) -> LinkedHashMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsLinkedHashMap for LinkedHashMap[K, V] with fn as_linked_hash_map(
  self,
) {
  LinkedHashMap::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with IsLinkedHashMap::{as_linked_hash_map}

///|
pub impl[K, V] @JavaIo.IsSerializable for LinkedHashMap[K, V] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[K, V] @JavaLang.IsCloneable for LinkedHashMap[K, V] with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[K, V] @JavaLang.IsObject for LinkedHashMap[K, V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsAbstractMap for LinkedHashMap[K, V] with fn as_abstract_map(
  self,
) {
  AbstractMap::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with IsAbstractMap::{as_abstract_map}

///|
pub impl[K, V] IsHashMap for LinkedHashMap[K, V] with fn as_hash_map(self) {
  HashMap::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with IsHashMap::{as_hash_map}

///|
pub impl[K, V] IsMap for LinkedHashMap[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with IsMap::{as_map}

///|
pub impl[K, V] IsSequencedMap for LinkedHashMap[K, V] with fn as_sequenced_map(
  self,
) {
  SequencedMap::from_jobject(self.0)
}

///|
pub extend LinkedHashMap with IsSequencedMap::{as_sequenced_map}

///|
let m_linked_hash_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#clear()>
pub fn[K, V] LinkedHashMap::clear(self : LinkedHashMap[K, V]) -> Unit {
  m_linked_hash_map__clear.invoke_void_0(self.0)
}

///|
let m_linked_hash_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] LinkedHashMap::contains_value(
  self : LinkedHashMap[K, V],
  value : T,
) -> Bool {
  let value = m_linked_hash_map__contains_value.invoke_bool_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
let m_linked_hash_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#entrySet()>
pub fn[K, V] LinkedHashMap::entry_set(
  self : LinkedHashMap[K, V],
) -> Set[Map_Entry[K, V]]? {
  let value = m_linked_hash_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_linked_hash_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"forEach", b"(Ljava/util/function/BiConsumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] LinkedHashMap::for_each(
  self : LinkedHashMap[K, V],
  action : T,
) -> Unit {
  m_linked_hash_map__for_each.invoke_void_obj(
    self.0,
    action.as_bi_consumer().as_jobject(),
  )
}

///|
let m_linked_hash_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] LinkedHashMap::get(
  self : LinkedHashMap[K, V],
  key : T,
) -> V? {
  let value = m_linked_hash_map__get.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_linked_hash_map__get_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"getOrDefault", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] LinkedHashMap::get_or_default(
  self : LinkedHashMap[K, V],
  key : T,
  default_value : V,
) -> V? {
  let value = m_linked_hash_map__get_or_default.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    default_value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_linked_hash_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#keySet()>
pub fn[K, V] LinkedHashMap::key_set(self : LinkedHashMap[K, V]) -> Set[K]? {
  let value = m_linked_hash_map__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_linked_hash_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"<init>", b"()V", false,
)

///|
/// Constructs an empty insertion-ordered `LinkedHashMap` instance with the default initial capacity (16) and load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#LinkedHashMap()>
pub fn[K, V] LinkedHashMap::new() -> LinkedHashMap[K, V] {
  let made = m_linked_hash_map__new.invoke_new_0()
  match made {
    Some(obj) => LinkedHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_map__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"<init>", b"(I)V", false,
)

///|
/// Constructs an empty insertion-ordered `LinkedHashMap` instance with the specified initial capacity and a default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#LinkedHashMap(int)>
pub fn[K, V] LinkedHashMap::new_int(
  initial_capacity : Int32,
) -> LinkedHashMap[K, V] {
  let made = m_linked_hash_map__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => LinkedHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_map__new_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"<init>", b"(IF)V", false,
)

///|
/// Constructs an empty insertion-ordered `LinkedHashMap` instance with the specified initial capacity and load factor.
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#LinkedHashMap(int,%20float)>
pub fn[K, V] LinkedHashMap::new_int_float(
  initial_capacity : Int32,
  load_factor : Float,
) -> LinkedHashMap[K, V] {
  let args = m_linked_hash_map__new_int_float.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  let made = m_linked_hash_map__new_int_float.invoke_new(args)
  m_linked_hash_map__new_int_float.release_args()
  match made {
    Some(obj) => LinkedHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_map__new_int_float_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"<init>", b"(IFZ)V", false,
)

///|
/// Constructs an empty `LinkedHashMap` instance with the specified initial capacity, load factor and ordering mode.
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#LinkedHashMap(int,%20float,%20boolean)>
pub fn[K, V] LinkedHashMap::new_int_float_bool(
  initial_capacity : Int32,
  load_factor : Float,
  access_order : Bool,
) -> LinkedHashMap[K, V] {
  let args = m_linked_hash_map__new_int_float_bool.borrow_args(3)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  args.set_bool(2, access_order)
  let made = m_linked_hash_map__new_int_float_bool.invoke_new(args)
  m_linked_hash_map__new_int_float_bool.release_args()
  match made {
    Some(obj) => LinkedHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_map__new_linked_hash_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"newLinkedHashMap", b"(I)Ljava/util/LinkedHashMap;",
  true,
)

///|
/// Creates a new, empty, insertion-ordered LinkedHashMap suitable for the expected number of mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(I)Ljava/util/LinkedHashMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#newLinkedHashMap(int)>
pub fn[K, V] LinkedHashMap::new_linked_hash_map(
  num_mappings : Int32,
) -> LinkedHashMap[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__new_linked_hash_map.invoke_static_obj_i32(
    num_mappings,
  )
  match value {
    None => None
    Some(obj) => Some(LinkedHashMap::from_jobject(obj))
  }
}

///|
pub fn LinkedHashMap::new_linked_hash_map_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// Constructs an insertion-ordered `LinkedHashMap` instance with the same mappings as the specified map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#LinkedHashMap(java.util.Map)>
pub fn[K, V, T : IsMap] LinkedHashMap::new_map(m : T) -> LinkedHashMap[K, V] {
  let made = m_linked_hash_map__new_map.invoke_new_obj(m.as_map().as_jobject())
  match made {
    Some(obj) => LinkedHashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_map__put_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"putFirst", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// If this map already contains a mapping for this key, the mapping is relocated if necessary so that it is first in encounter order.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#putFirst(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::put_first(
  self : LinkedHashMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__put_first.invoke_obj_obj_obj(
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
pub fn LinkedHashMap::put_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__put_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"putLast", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// If this map already contains a mapping for this key, the mapping is relocated if necessary so that it is last in encounter order.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#putLast(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::put_last(
  self : LinkedHashMap[K, V],
  k : K,
  v : V,
) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__put_last.invoke_obj_obj_obj(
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
pub fn LinkedHashMap::put_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__remove_eldest_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"removeEldestEntry", b"(Ljava/util/Map$Entry;)Z",
  false,
)

///|
/// Returns `true` if this map should remove its eldest entry.
/// signature: (Ljava/util/Map$Entry<TK;TV;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#removeEldestEntry(java.util.Map.Entry)>
pub fn[K, V, T : IsMap_Entry] LinkedHashMap::remove_eldest_entry(
  self : LinkedHashMap[K, V],
  eldest : T,
) -> Bool {
  let value = m_linked_hash_map__remove_eldest_entry.invoke_bool_obj(
    self.0,
    eldest.as_map_entry().as_jobject(),
  )
  value
}

///|
let m_linked_hash_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"replaceAll", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] LinkedHashMap::replace_all(
  self : LinkedHashMap[K, V],
  function : T,
) -> Unit {
  m_linked_hash_map__replace_all.invoke_void_obj(
    self.0,
    function.as_bi_function().as_jobject(),
  )
}

///|
let m_linked_hash_map__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"reversed", b"()Ljava/util/SequencedMap;", false,
)

///|
/// Modifications to the reversed view and its map views are permitted and will be propagated to this map.
/// signature: ()Ljava/util/SequencedMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#reversed()>
pub fn[K, V] LinkedHashMap::reversed(
  self : LinkedHashMap[K, V],
) -> SequencedMap[K, V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedMap::from_jobject(obj))
  }
}

///|
pub fn LinkedHashMap::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__sequenced_entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"sequencedEntrySet", b"()Ljava/util/SequencedSet;",
  false,
)

///|
/// The returned view has the same characteristics as specified for the view returned by the `#entrySet entrySet` method.
/// signature: ()Ljava/util/SequencedSet<Ljava/util/Map$Entry<TK;TV;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#sequencedEntrySet()>
pub fn[K, V] LinkedHashMap::sequenced_entry_set(
  self : LinkedHashMap[K, V],
) -> SequencedSet[Map_Entry[K, V]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__sequenced_entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedSet::from_jobject(obj))
  }
}

///|
pub fn LinkedHashMap::sequenced_entry_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__sequenced_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"sequencedKeySet", b"()Ljava/util/SequencedSet;",
  false,
)

///|
/// The returned view has the same characteristics as specified for the view returned by the `#keySet keySet` method.
/// signature: ()Ljava/util/SequencedSet<TK;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#sequencedKeySet()>
pub fn[K, V] LinkedHashMap::sequenced_key_set(
  self : LinkedHashMap[K, V],
) -> SequencedSet[K]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__sequenced_key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedSet::from_jobject(obj))
  }
}

///|
pub fn LinkedHashMap::sequenced_key_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__sequenced_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"sequencedValues", b"()Ljava/util/SequencedCollection;",
  false,
)

///|
/// The returned view has the same characteristics as specified for the view returned by the `#values values` method.
/// signature: ()Ljava/util/SequencedCollection<TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#sequencedValues()>
pub fn[K, V] LinkedHashMap::sequenced_values(
  self : LinkedHashMap[K, V],
) -> SequencedCollection[V]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_map__sequenced_values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedCollection::from_jobject(obj))
  }
}

///|
pub fn LinkedHashMap::sequenced_values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashMap", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashMap#values()>
pub fn[K, V] LinkedHashMap::values(
  self : LinkedHashMap[K, V],
) -> Collection[V]? {
  let value = m_linked_hash_map__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collection::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] LinkedHashMap::cast(
  obj : T,
) -> LinkedHashMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#size()>
pub fn[K, V] LinkedHashMap::size(self : LinkedHashMap[K, V]) -> Int32 {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#isEmpty()>
pub fn[K, V] LinkedHashMap::is_empty(self : LinkedHashMap[K, V]) -> Bool {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] LinkedHashMap::contains_key(
  self : LinkedHashMap[K, V],
  key : T?,
) -> Bool {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.contains_key(key)
}

///|
/// Associates the specified value with the specified key in this map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::put(
  self : LinkedHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.put(key, value)
}

///|
/// Copies all of the mappings from the specified map to this map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/HashMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] LinkedHashMap::put_all(
  self : LinkedHashMap[K, V],
  m : T,
) -> Unit {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.put_all(m)
}

///|
/// Removes the mapping for the specified key from this map if present.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] LinkedHashMap::remove(
  self : LinkedHashMap[K, V],
  key : T?,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.remove(key)
}

///|
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::put_if_absent(
  self : LinkedHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.put_if_absent(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/HashMap#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] LinkedHashMap::remove_object(
  self : LinkedHashMap[K, V],
  key : T0?,
  value : T1?,
) -> Bool {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.remove_object(key, value)
}

///|
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/HashMap#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::replace_object(
  self : LinkedHashMap[K, V],
  key : K,
  old_value : V?,
  new_value : V,
) -> Bool {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.replace_object(key, old_value, new_value)
}

///|
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::replace(
  self : LinkedHashMap[K, V],
  key : K,
  value : V,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.replace(key, value)
}

///|
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the mapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/Function<-TK;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsFunction,
] LinkedHashMap::compute_if_absent(
  self : LinkedHashMap[K, V],
  key : K,
  mapping_function : T,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.compute_if_absent(key, mapping_function)
}

///|
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] LinkedHashMap::compute_if_present(
  self : LinkedHashMap[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.compute_if_present(key, remapping_function)
}

///|
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] LinkedHashMap::compute(
  self : LinkedHashMap[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.compute(key, remapping_function)
}

///|
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;TV;Ljava/util/function/BiFunction<-TV;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] LinkedHashMap::merge(
  self : LinkedHashMap[K, V],
  key : K,
  value : V,
  remapping_function : T,
) -> V? {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.merge(key, value, remapping_function)
}

///|
/// Returns a shallow copy of this `HashMap` instance: the keys and values themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#clone()>
pub fn[K, V] LinkedHashMap::clone(
  self : LinkedHashMap[K, V],
) -> @JavaLang.Object {
  let super_ : HashMap[K, V] = HashMap::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/Map#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] LinkedHashMap::equals(
  self : LinkedHashMap[K, V],
  o : T?,
) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#hashCode()>
pub fn[K, V] LinkedHashMap::hash_code(self : LinkedHashMap[K, V]) -> Int32 {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] LinkedHashMap::to_string_(self : LinkedHashMap[K, V]) -> String {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns the first key-value mapping in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#firstEntry()>
pub fn[K, V] LinkedHashMap::first_entry(
  self : LinkedHashMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.first_entry()
}

///|
/// Returns the last key-value mapping in this map, or `null` if the map is empty.
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#lastEntry()>
pub fn[K, V] LinkedHashMap::last_entry(
  self : LinkedHashMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.last_entry()
}

///|
/// Removes and returns the first key-value mapping in this map, or `null` if the map is empty (optional operation).
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#pollFirstEntry()>
pub fn[K, V] LinkedHashMap::poll_first_entry(
  self : LinkedHashMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.poll_first_entry()
}

///|
/// Removes and returns the last key-value mapping in this map, or `null` if the map is empty (optional operation).
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#pollLastEntry()>
pub fn[K, V] LinkedHashMap::poll_last_entry(
  self : LinkedHashMap[K, V],
) -> Map_Entry[K, V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.poll_last_entry()
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] LinkedHashMap::iter2(
  self : LinkedHashMap[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
