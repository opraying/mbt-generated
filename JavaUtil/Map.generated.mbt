///|
/// An object that maps keys to values.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Map>
/// java: java.util.Map
pub struct Map[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for Map[K, V] with fn as_jobject(self) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for Map[K, V] with fn from_jobject(obj) {
  Map(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for Map[K, V] with fn static_class_name() {
  Some(b"java/util/Map")
}

///|
pub impl[K, V] Eq for Map[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for Map[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for Map[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Map with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Map with Eq::{equal, not_equal}

///|
pub extend Map with Hash::{hash_combine, hash}

///|
pub extend Map with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for Map[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("Map", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Map with @debug.Debug::{to_repr}

///|
pub(open) trait IsMap {
  fn as_map(Self) -> Map[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsMap for Map[K, V] with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend Map with IsMap::{as_map}

///|
pub impl[K, V] @JavaLang.IsObject for Map[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Map with @JavaLang.IsObject::{as_object}

///|
let m_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"clear", b"()V", false,
)

///|
/// Removes all of the mappings from this map (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Map#clear()>
pub fn[K, V] Map::clear(self : Map[K, V]) -> Unit {
  m_map__clear.invoke_void_0(self.0)
}

///|
let m_map__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"compute", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;",
  false,
)

///|
/// Attempts to compute a mapping for the specified key and its current mapped value (or `null` if there is no current mapping).
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] Map::compute(
  self : Map[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let value = m_map__compute.invoke_obj_obj_obj(
    self.0,
    key.as_jobject(),
    remapping_function.as_bi_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"computeIfAbsent", b"(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;",
  false,
)

///|
/// If the specified key is not already associated with a value (or is mapped to `null`), attempts to compute its value using the given mapping function and enters it into this map unless
/// signature: (TK;Ljava/util/function/Function<-TK;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsFunction,
] Map::compute_if_absent(
  self : Map[K, V],
  key : K,
  mapping_function : T,
) -> V? {
  let value = m_map__compute_if_absent.invoke_obj_obj_obj(
    self.0,
    key.as_jobject(),
    mapping_function.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"computeIfPresent", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;",
  false,
)

///|
/// If the value for the specified key is present and non-null, attempts to compute a new mapping given the key and its current mapped value.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] Map::compute_if_present(
  self : Map[K, V],
  key : K,
  remapping_function : T,
) -> V? {
  let value = m_map__compute_if_present.invoke_obj_obj_obj(
    self.0,
    key.as_jobject(),
    remapping_function.as_bi_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Map::contains_key(
  self : Map[K, V],
  key : T?,
) -> Bool {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_map__contains_key.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Map::contains_value(
  self : Map[K, V],
  value : T?,
) -> Bool {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_map__contains_value.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_map__copy_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"copyOf", b"(Ljava/util/Map;)Ljava/util/Map;", true,
)

///|
/// Returns an unmodifiable Map containing the entries of the given Map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Map<+TK;+TV;>;)Ljava/util/Map<TK;TV;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#copyOf(java.util.Map)>
pub fn[T : IsMap] Map::copy_of(
  map : T,
) -> Map[@JniRuntime.JObject, @JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_map__copy_of.invoke_static_obj_obj(map.as_map().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::copy_of_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_map__entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"entry", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;",
  true,
)

///|
/// Returns an unmodifiable `Entry` containing the given key and value.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;)Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#entry(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::entry(
  k : K,
  v : V,
) -> Map_Entry[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__entry.borrow_args(2)
  let held0 = k.as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_jobject()
  args.set_obj(1, held1)
  let value = m_map__entry.invoke_static_obj(args)
  m_map__entry.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map_Entry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map_Entry::from_jobject(obj)
  }
}

///|
pub fn Map::entry_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Map#entrySet()>
pub fn[K, V] Map::entry_set(self : Map[K, V]) -> Set[Map_Entry[K, V]] {
  let value = m_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/Map#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Map::equals(
  self : Map[K, V],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_map__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false,
)

///|
/// Performs the given action for each entry in this map until all entries have been processed or the action throws an exception.
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] Map::for_each(
  self : Map[K, V],
  action : T,
) -> Unit {
  m_map__for_each.invoke_void_obj(self.0, action.as_bi_consumer().as_jobject())
}

///|
let m_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Map::get(
  self : Map[K, V],
  key : T?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_map__get.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__get_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"getOrDefault", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Map::get_or_default(
  self : Map[K, V],
  key : T?,
  default_value : V?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let held1 = match default_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_map__get_or_default.invoke_obj_obj_obj(self.0, held0, held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#hashCode()>
pub fn[K, V] Map::hash_code(self : Map[K, V]) -> Int32 {
  let value = m_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_map__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/Map#isEmpty()>
pub fn[K, V] Map::is_empty(self : Map[K, V]) -> Bool {
  let value = m_map__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/Map#keySet()>
pub fn[K, V] Map::key_set(self : Map[K, V]) -> Set[K] {
  let value = m_map__key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_map__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"merge", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;",
  false,
)

///|
/// If the specified key is not already associated with a value or is associated with null, associates it with the given non-null value.
/// signature: (TK;TV;Ljava/util/function/BiFunction<-TV;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  K : @JniRuntime.JavaObject,
  V : @JniRuntime.JavaObject,
  T : @JavaUtilFunction.IsBiFunction,
] Map::merge(
  self : Map[K, V],
  key : K,
  value : V,
  remapping_function : T,
) -> V? {
  let args = m_map__merge.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let held2 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_map__merge.invoke_obj(self.0, args)
  m_map__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"()Ljava/util/Map;", true,
)

///|
/// Returns an unmodifiable map containing zero mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>()Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of()>
pub fn[K, V] Map::of() -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_map__of.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"ofEntries", b"([Ljava/util/Map$Entry;)Ljava/util/Map;", true,
)

///|
/// Returns an unmodifiable map containing keys and values extracted from the given entries.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>([Ljava/util/Map$Entry<+TK;+TV;>;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#ofEntries(java.util.Map.Entry[])>
pub fn Map::of_entries(
  entries : @JniRuntime.JObjectArray[
    Map_Entry[@JniRuntime.JObject, @JniRuntime.JObject],
  ],
) -> Map[@JniRuntime.JObject, @JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_map__of_entries.invoke_static_obj_obj(entries.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_entries_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing a single mapping.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object(
  k1 : K,
  v1 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object.borrow_args(2)
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let value = m_map__of_object_object.invoke_static_obj(args)
  m_map__of_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing two mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object.borrow_args(4)
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let value = m_map__of_object_object_object_object.invoke_static_obj(args)
  m_map__of_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing three mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object.borrow_args(6)
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let value = m_map__of_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing four mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object.borrow_args(
    8,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let value = m_map__of_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing five mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
  k5 : K,
  v5 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object_object_object.borrow_args(
    10,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let held8 = k5.as_jobject()
  args.set_obj(8, held8)
  let held9 = v5.as_jobject()
  args.set_obj(9, held9)
  let value = m_map__of_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing six mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
  k5 : K,
  v5 : V,
  k6 : K,
  v6 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object.borrow_args(
    12,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let held8 = k5.as_jobject()
  args.set_obj(8, held8)
  let held9 = v5.as_jobject()
  args.set_obj(9, held9)
  let held10 = k6.as_jobject()
  args.set_obj(10, held10)
  let held11 = v6.as_jobject()
  args.set_obj(11, held11)
  let value = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing seven mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
  k5 : K,
  v5 : V,
  k6 : K,
  v6 : V,
  k7 : K,
  v7 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object.borrow_args(
    14,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let held8 = k5.as_jobject()
  args.set_obj(8, held8)
  let held9 = v5.as_jobject()
  args.set_obj(9, held9)
  let held10 = k6.as_jobject()
  args.set_obj(10, held10)
  let held11 = v6.as_jobject()
  args.set_obj(11, held11)
  let held12 = k7.as_jobject()
  args.set_obj(12, held12)
  let held13 = v7.as_jobject()
  args.set_obj(13, held13)
  let value = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held13)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing eight mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
  k5 : K,
  v5 : V,
  k6 : K,
  v6 : V,
  k7 : K,
  v7 : V,
  k8 : K,
  v8 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.borrow_args(
    16,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let held8 = k5.as_jobject()
  args.set_obj(8, held8)
  let held9 = v5.as_jobject()
  args.set_obj(9, held9)
  let held10 = k6.as_jobject()
  args.set_obj(10, held10)
  let held11 = v6.as_jobject()
  args.set_obj(11, held11)
  let held12 = k7.as_jobject()
  args.set_obj(12, held12)
  let held13 = v7.as_jobject()
  args.set_obj(13, held13)
  let held14 = k8.as_jobject()
  args.set_obj(14, held14)
  let held15 = v8.as_jobject()
  args.set_obj(15, held15)
  let value = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held13)
  @JniRuntime.keepalive(held14)
  @JniRuntime.keepalive(held15)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing nine mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
  k5 : K,
  v5 : V,
  k6 : K,
  v6 : V,
  k7 : K,
  v7 : V,
  k8 : K,
  v8 : V,
  k9 : K,
  v9 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.borrow_args(
    18,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let held8 = k5.as_jobject()
  args.set_obj(8, held8)
  let held9 = v5.as_jobject()
  args.set_obj(9, held9)
  let held10 = k6.as_jobject()
  args.set_obj(10, held10)
  let held11 = v6.as_jobject()
  args.set_obj(11, held11)
  let held12 = k7.as_jobject()
  args.set_obj(12, held12)
  let held13 = v7.as_jobject()
  args.set_obj(13, held13)
  let held14 = k8.as_jobject()
  args.set_obj(14, held14)
  let held15 = v8.as_jobject()
  args.set_obj(15, held15)
  let held16 = k9.as_jobject()
  args.set_obj(16, held16)
  let held17 = v9.as_jobject()
  args.set_obj(17, held17)
  let value = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held13)
  @JniRuntime.keepalive(held14)
  @JniRuntime.keepalive(held15)
  @JniRuntime.keepalive(held16)
  @JniRuntime.keepalive(held17)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable map containing ten mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;TK;TV;)Ljava/util/Map<TK;TV;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object(
  k1 : K,
  v1 : V,
  k2 : K,
  v2 : V,
  k3 : K,
  v3 : V,
  k4 : K,
  v4 : V,
  k5 : K,
  v5 : V,
  k6 : K,
  v6 : V,
  k7 : K,
  v7 : V,
  k8 : K,
  v8 : V,
  k9 : K,
  v9 : V,
  k10 : K,
  v10 : V,
) -> Map[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.borrow_args(
    20,
  )
  let held0 = k1.as_jobject()
  args.set_obj(0, held0)
  let held1 = v1.as_jobject()
  args.set_obj(1, held1)
  let held2 = k2.as_jobject()
  args.set_obj(2, held2)
  let held3 = v2.as_jobject()
  args.set_obj(3, held3)
  let held4 = k3.as_jobject()
  args.set_obj(4, held4)
  let held5 = v3.as_jobject()
  args.set_obj(5, held5)
  let held6 = k4.as_jobject()
  args.set_obj(6, held6)
  let held7 = v4.as_jobject()
  args.set_obj(7, held7)
  let held8 = k5.as_jobject()
  args.set_obj(8, held8)
  let held9 = v5.as_jobject()
  args.set_obj(9, held9)
  let held10 = k6.as_jobject()
  args.set_obj(10, held10)
  let held11 = v6.as_jobject()
  args.set_obj(11, held11)
  let held12 = k7.as_jobject()
  args.set_obj(12, held12)
  let held13 = v7.as_jobject()
  args.set_obj(13, held13)
  let held14 = k8.as_jobject()
  args.set_obj(14, held14)
  let held15 = v8.as_jobject()
  args.set_obj(15, held15)
  let held16 = k9.as_jobject()
  args.set_obj(16, held16)
  let held17 = v9.as_jobject()
  args.set_obj(17, held17)
  let held18 = k10.as_jobject()
  args.set_obj(18, held18)
  let held19 = v10.as_jobject()
  args.set_obj(19, held19)
  let value = m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_map__of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held13)
  @JniRuntime.keepalive(held14)
  @JniRuntime.keepalive(held15)
  @JniRuntime.keepalive(held16)
  @JniRuntime.keepalive(held17)
  @JniRuntime.keepalive(held18)
  @JniRuntime.keepalive(held19)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
pub fn Map::of_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Associates the specified value with the specified key in this map (optional operation).
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::put(
  self : Map[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_map__put.invoke_obj_obj_obj(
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
let m_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// Copies all of the mappings from the specified map to this map (optional operation).
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] Map::put_all(self : Map[K, V], m : T) -> Unit {
  m_map__put_all.invoke_void_obj(self.0, m.as_map().as_jobject())
}

///|
let m_map__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::put_if_absent(
  self : Map[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_map__put_if_absent.invoke_obj_obj_obj(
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
let m_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Removes the mapping for a key from this map if it is present (optional operation).
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Map::remove(
  self : Map[K, V],
  key : T?,
) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_map__remove.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"remove", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", false,
)

///|
/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Map::remove_object(
  self : Map[K, V],
  key : T0?,
  value : T1?,
) -> Bool {
  let args = m_map__remove_object.borrow_args(2)
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_map__remove_object.invoke_bool(self.0, args)
  m_map__remove_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_map__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Replaces the entry for the specified key only if it is currently mapped to some value.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::replace(
  self : Map[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_map__replace.invoke_obj_obj_obj(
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
let m_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"replaceAll", b"(Ljava/util/function/BiFunction;)V", false,
)

///|
/// Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception.
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] Map::replace_all(
  self : Map[K, V],
  function : T,
) -> Unit {
  m_map__replace_all.invoke_void_obj(
    self.0,
    function.as_bi_function().as_jobject(),
  )
}

///|
let m_map__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Replaces the entry for the specified key only if currently mapped to the specified value.
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/Map#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::replace_object(
  self : Map[K, V],
  key : K,
  old_value : V?,
  new_value : V,
) -> Bool {
  let args = m_map__replace_object.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = match old_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = new_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_map__replace_object.invoke_bool(self.0, args)
  m_map__replace_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/Map#size()>
pub fn[K, V] Map::size(self : Map[K, V]) -> Int32 {
  let value = m_map__size.invoke_i32_0(self.0)
  value
}

///|
let m_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Map#values()>
pub fn[K, V] Map::values(self : Map[K, V]) -> Collection[V] {
  let value = m_map__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] Map::cast(obj : T) -> Map[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map::iter2(
  self : Map[K, V],
) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}
