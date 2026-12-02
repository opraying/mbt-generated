/// Hash table based implementation of the `Map` interface.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/util/AbstractMap<TK;TV;>;Ljava/util/Map<TK;TV;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/HashMap>
/// java: java.util.HashMap
pub struct HashMap[K, V](@JniRuntime.JObject)

pub impl[K, V] @JniRuntime.JavaObject for HashMap[K, V] with as_jobject(self) {
  self.0
}

pub impl[K, V] @JniRuntime.JavaObject for HashMap[K, V] with from_jobject(obj) {
  HashMap(obj)
}

pub impl[K, V] @JniRuntime.JavaObject for HashMap[K, V] with static_class_name() {
  Some(b"java/util/HashMap")
}

pub impl[K, V] Eq for HashMap[K, V] with equal(self, other) {
  self.0 == other.0
}

pub impl[K, V] Hash for HashMap[K, V] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[K, V] Show for HashMap[K, V] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend HashMap with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend HashMap with Eq::{equal, not_equal}

pub extend HashMap with Hash::{hash_combine, hash}

pub extend HashMap with Show::{output, to_string}

pub impl[K, V] @debug.Debug for HashMap[K, V] with to_repr(self) {
  @debug.Repr::opaque_("HashMap", @debug.Repr::literal(self.0.to_string()))
}

pub extend HashMap with @debug.Debug::{to_repr}

pub(open) trait IsHashMap {
  as_hash_map(Self) -> HashMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

pub impl[K, V] IsHashMap for HashMap[K, V] with as_hash_map(self) {
  HashMap::from_jobject(self.0)
}

pub extend HashMap with IsHashMap::{as_hash_map}

pub impl[K, V] @JavaIo.IsSerializable for HashMap[K, V] with as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

pub extend HashMap with @JavaIo.IsSerializable::{as_serializable}

pub impl[K, V] @JavaLang.IsCloneable for HashMap[K, V] with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend HashMap with @JavaLang.IsCloneable::{as_cloneable}

pub impl[K, V] @JavaLang.IsObject for HashMap[K, V] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend HashMap with @JavaLang.IsObject::{as_object}

pub impl[K, V] IsAbstractMap for HashMap[K, V] with as_abstract_map(self) {
  AbstractMap::from_jobject(self.0)
}

pub extend HashMap with IsAbstractMap::{as_abstract_map}

pub impl[K, V] IsMap for HashMap[K, V] with as_map(self) {
  Map::from_jobject(self.0)
}

pub extend HashMap with IsMap::{as_map}

let m_hash_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"clear", b"()V", false)
/// Removes all of the mappings from this map.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#clear()>
pub fn[K, V] HashMap::clear(self : HashMap[K, V]) -> Unit {
  m_hash_map__clear.invoke_void_0(self.0)
}

let m_hash_map__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"clone", b"()Ljava/lang/Object;", false)
/// Returns a shallow copy of this `HashMap` instance: the keys and values themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#clone()>
pub fn[K, V] HashMap::clone(self : HashMap[K, V]) -> @JavaLang.Object {
  let value = m_hash_map__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

let m_hash_map__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"compute", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] HashMap::compute(self : HashMap[K, V], key : K, remapping_function : T) -> V? {
  let args = m_hash_map__compute.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_hash_map__compute.invoke_obj(self.0, args)
  m_hash_map__compute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"computeIfAbsent", b"(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the mapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/Function<-TK;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsFunction] HashMap::compute_if_absent(self : HashMap[K, V], key : K, mapping_function : T) -> V? {
  let args = m_hash_map__compute_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = mapping_function.as_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_hash_map__compute_if_absent.invoke_obj(self.0, args)
  m_hash_map__compute_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"computeIfPresent", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] HashMap::compute_if_present(self : HashMap[K, V], key : K, remapping_function : T) -> V? {
  let args = m_hash_map__compute_if_present.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_hash_map__compute_if_present.invoke_obj(self.0, args)
  m_hash_map__compute_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"containsKey", b"(Ljava/lang/Object;)Z", false)
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] HashMap::contains_key(self : HashMap[K, V], key : T?) -> Bool {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_hash_map__contains_key.invoke_bool_obj(self.0, held0)
  value
}

let m_hash_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"containsValue", b"(Ljava/lang/Object;)Z", false)
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] HashMap::contains_value(self : HashMap[K, V], value : T?) -> Bool {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_hash_map__contains_value.invoke_bool_obj(self.0, held0)
  value
}

let m_hash_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"entrySet", b"()Ljava/util/Set;", false)
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#entrySet()>
pub fn[K, V] HashMap::entry_set(self : HashMap[K, V]) -> Set[Map_Entry[K, V]] {
  let value = m_hash_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

let m_hash_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false)
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/HashMap#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] HashMap::for_each(self : HashMap[K, V], action : T) -> Unit {
  m_hash_map__for_each.invoke_void_obj(self.0, action.as_bi_consumer().as_jobject())
}

let m_hash_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] HashMap::get(self : HashMap[K, V], key : T?) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_hash_map__get.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__get_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"getOrDefault", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] HashMap::get_or_default(self : HashMap[K, V], key : T?, default_value : V?) -> V? {
  let args = m_hash_map__get_or_default.borrow_args(2)
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match default_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_hash_map__get_or_default.invoke_obj(self.0, args)
  m_hash_map__get_or_default.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"isEmpty", b"()Z", false)
/// Returns `true` if this map contains no key-value mappings.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#isEmpty()>
pub fn[K, V] HashMap::is_empty(self : HashMap[K, V]) -> Bool {
  let value = m_hash_map__is_empty.invoke_bool_0(self.0)
  value
}

let m_hash_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"keySet", b"()Ljava/util/Set;", false)
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#keySet()>
pub fn[K, V] HashMap::key_set(self : HashMap[K, V]) -> Set[K] {
  let value = m_hash_map__key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

let m_hash_map__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"merge", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;TV;Ljava/util/function/BiFunction<-TV;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] HashMap::merge(self : HashMap[K, V], key : K, value : V, remapping_function : T) -> V? {
  let args = m_hash_map__merge.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let held2 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_hash_map__merge.invoke_obj(self.0, args)
  m_hash_map__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"<init>", b"()V", false)
/// Constructs an empty `HashMap` with the default initial capacity (16) and the default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/HashMap#HashMap()>
pub fn[K, V] HashMap::new() -> HashMap[K, V] {
  let made = m_hash_map__new.invoke_new_0()
  match made {
    Some(obj) => HashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hash_map__new_hash_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"newHashMap", b"(I)Ljava/util/HashMap;", true)
/// Creates a new, empty HashMap suitable for the expected number of mappings.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(I)Ljava/util/HashMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HashMap#newHashMap(int)>
pub fn[K, V] HashMap::new_hash_map(num_mappings : Int) -> HashMap[K, V] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_hash_map__new_hash_map.invoke_static_obj_i32(num_mappings)
  match value {
    None => {
      @JniRuntime.abort_null()
      HashMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HashMap::from_jobject(obj)
  }
}
pub fn HashMap::new_hash_map_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_hash_map__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"<init>", b"(I)V", false)
/// Constructs an empty `HashMap` with the specified initial capacity and the default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/HashMap#HashMap(int)>
pub fn[K, V] HashMap::new_int(initial_capacity : Int) -> HashMap[K, V] {
  let made = m_hash_map__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => HashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hash_map__new_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"<init>", b"(IF)V", false)
/// Constructs an empty `HashMap` with the specified initial capacity and load factor.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#HashMap(int,%20float)>
pub fn[K, V] HashMap::new_int_float(initial_capacity : Int, load_factor : Float) -> HashMap[K, V] {
  let args = m_hash_map__new_int_float.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  let made = m_hash_map__new_int_float.invoke_new(args)
  m_hash_map__new_int_float.release_args()
  match made {
    Some(obj) => HashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hash_map__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"<init>", b"(Ljava/util/Map;)V", false)
/// Constructs a new `HashMap` with the same mappings as the specified `Map`.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/HashMap#HashMap(java.util.Map)>
pub fn[K, V, T : IsMap] HashMap::new_map(m : T) -> HashMap[K, V] {
  let made = m_hash_map__new_map.invoke_new_obj(m.as_map().as_jobject())
  match made {
    Some(obj) => HashMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hash_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Associates the specified value with the specified key in this map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] HashMap::put(self : HashMap[K, V], key : K, value : V) -> V? {
  let args = m_hash_map__put.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hash_map__put.invoke_obj(self.0, args)
  m_hash_map__put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"putAll", b"(Ljava/util/Map;)V", false)
/// Copies all of the mappings from the specified map to this map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/HashMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] HashMap::put_all(self : HashMap[K, V], m : T) -> Unit {
  m_hash_map__put_all.invoke_void_obj(self.0, m.as_map().as_jobject())
}

let m_hash_map__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] HashMap::put_if_absent(self : HashMap[K, V], key : K, value : V) -> V? {
  let args = m_hash_map__put_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hash_map__put_if_absent.invoke_obj(self.0, args)
  m_hash_map__put_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Removes the mapping for the specified key from this map if present.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] HashMap::remove(self : HashMap[K, V], key : T?) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_hash_map__remove.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"remove", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/java/util/HashMap#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] HashMap::remove_object(self : HashMap[K, V], key : T0?, value : T1?) -> Bool {
  let args = m_hash_map__remove_object.borrow_args(2)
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
  let value = m_hash_map__remove_object.invoke_bool(self.0, args)
  m_hash_map__remove_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_hash_map__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] HashMap::replace(self : HashMap[K, V], key : K, value : V) -> V? {
  let args = m_hash_map__replace.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hash_map__replace.invoke_obj(self.0, args)
  m_hash_map__replace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hash_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"replaceAll", b"(Ljava/util/function/BiFunction;)V", false)
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/HashMap#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] HashMap::replace_all(self : HashMap[K, V], function : T) -> Unit {
  m_hash_map__replace_all.invoke_void_obj(self.0, function.as_bi_function().as_jobject())
}

let m_hash_map__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/HashMap#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] HashMap::replace_object(self : HashMap[K, V], key : K, old_value : V?, new_value : V) -> Bool {
  let args = m_hash_map__replace_object.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = match old_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = new_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_hash_map__replace_object.invoke_bool(self.0, args)
  m_hash_map__replace_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_hash_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"size", b"()I", false)
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/HashMap#size()>
pub fn[K, V] HashMap::size(self : HashMap[K, V]) -> Int {
  let value = m_hash_map__size.invoke_i32_0(self.0)
  value
}

let m_hash_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/HashMap", b"values", b"()Ljava/util/Collection;", false)
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/HashMap#values()>
pub fn[K, V] HashMap::values(self : HashMap[K, V]) -> Collection[V] {
  let value = m_hash_map__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject, K, V] HashMap::cast(obj : T) -> HashMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] HashMap::equals(self : HashMap[K, V], o : T?) -> Bool {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.equals(o)
}

/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#hashCode()>
pub fn[K, V] HashMap::hash_code(self : HashMap[K, V]) -> Int {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.hash_code()
}

/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] HashMap::to_string_(self : HashMap[K, V]) -> String {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.to_string_()
}

/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] HashMap::iter2(self : HashMap[K, V]) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0).iter().map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}

