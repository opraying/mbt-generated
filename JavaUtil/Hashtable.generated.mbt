/// This class implements a hash table, which maps keys to values.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/util/Dictionary<TK;TV;>;Ljava/util/Map<TK;TV;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable>
/// java: java.util.Hashtable
pub struct Hashtable[K, V](@JniRuntime.JObject)

pub impl[K, V] @JniRuntime.JavaObject for Hashtable[K, V] with as_jobject(self) {
  self.0
}

pub impl[K, V] @JniRuntime.JavaObject for Hashtable[K, V] with from_jobject(obj) {
  Hashtable(obj)
}

pub impl[K, V] @JniRuntime.JavaObject for Hashtable[K, V] with static_class_name() {
  Some(b"java/util/Hashtable")
}

pub impl[K, V] Eq for Hashtable[K, V] with equal(self, other) {
  self.0 == other.0
}

pub impl[K, V] Hash for Hashtable[K, V] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[K, V] Show for Hashtable[K, V] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Hashtable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Hashtable with Eq::{equal, not_equal}

pub extend Hashtable with Hash::{hash_combine, hash}

pub extend Hashtable with Show::{output, to_string}

pub impl[K, V] @debug.Debug for Hashtable[K, V] with to_repr(self) {
  @debug.Repr::opaque_("Hashtable", @debug.Repr::literal(self.0.to_string()))
}

pub extend Hashtable with @debug.Debug::{to_repr}

pub(open) trait IsHashtable {
  as_hashtable(Self) -> Hashtable[@JniRuntime.JObject, @JniRuntime.JObject]
}

pub impl[K, V] IsHashtable for Hashtable[K, V] with as_hashtable(self) {
  Hashtable::from_jobject(self.0)
}

pub extend Hashtable with IsHashtable::{as_hashtable}

pub impl[K, V] @JavaIo.IsSerializable for Hashtable[K, V] with as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

pub extend Hashtable with @JavaIo.IsSerializable::{as_serializable}

pub impl[K, V] @JavaLang.IsCloneable for Hashtable[K, V] with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend Hashtable with @JavaLang.IsCloneable::{as_cloneable}

pub impl[K, V] @JavaLang.IsObject for Hashtable[K, V] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Hashtable with @JavaLang.IsObject::{as_object}

pub impl[K, V] IsDictionary for Hashtable[K, V] with as_dictionary(self) {
  Dictionary::from_jobject(self.0)
}

pub extend Hashtable with IsDictionary::{as_dictionary}

pub impl[K, V] IsMap for Hashtable[K, V] with as_map(self) {
  Map::from_jobject(self.0)
}

pub extend Hashtable with IsMap::{as_map}

let m_hashtable__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"clear", b"()V", false)
/// Clears this hashtable so that it contains no keys.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#clear()>
pub fn[K, V] Hashtable::clear(self : Hashtable[K, V]) -> Unit {
  m_hashtable__clear.invoke_void_0(self.0)
}

let m_hashtable__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"clone", b"()Ljava/lang/Object;", false)
/// Creates a shallow copy of this hashtable.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#clone()>
pub fn[K, V] Hashtable::clone(self : Hashtable[K, V]) -> @JavaLang.Object? {
  let value = m_hashtable__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_hashtable__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"compute", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `java.util.ConcurrentModificationException` if the remapping function modified this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] Hashtable::compute(self : Hashtable[K, V], key : K, remapping_function : T) -> V? {
  let args = m_hashtable__compute.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__compute.invoke_obj(self.0, args)
  m_hashtable__compute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"computeIfAbsent", b"(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `java.util.ConcurrentModificationException` if the mapping function modified this map during computation.
/// signature: (TK;Ljava/util/function/Function<-TK;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsFunction] Hashtable::compute_if_absent(self : Hashtable[K, V], key : K, mapping_function : T) -> V? {
  let args = m_hashtable__compute_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = mapping_function.as_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__compute_if_absent.invoke_obj(self.0, args)
  m_hashtable__compute_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"computeIfPresent", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `java.util.ConcurrentModificationException` if the remapping function modified this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] Hashtable::compute_if_present(self : Hashtable[K, V], key : K, remapping_function : T) -> V? {
  let args = m_hashtable__compute_if_present.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__compute_if_present.invoke_obj(self.0, args)
  m_hashtable__compute_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"contains", b"(Ljava/lang/Object;)Z", false)
/// Tests if some key maps into the specified value in this hashtable.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#contains(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Hashtable::contains(self : Hashtable[K, V], value : T) -> Bool {
  let value = m_hashtable__contains.invoke_bool_obj(self.0, value.as_object().as_jobject())
  value
}

let m_hashtable__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"containsKey", b"(Ljava/lang/Object;)Z", false)
/// Tests if the specified object is a key in this hashtable.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Hashtable::contains_key(self : Hashtable[K, V], key : T) -> Bool {
  let value = m_hashtable__contains_key.invoke_bool_obj(self.0, key.as_object().as_jobject())
  value
}

let m_hashtable__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"containsValue", b"(Ljava/lang/Object;)Z", false)
/// Returns true if this hashtable maps one or more keys to this value.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Hashtable::contains_value(self : Hashtable[K, V], value : T) -> Bool {
  let value = m_hashtable__contains_value.invoke_bool_obj(self.0, value.as_object().as_jobject())
  value
}

let m_hashtable__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"elements", b"()Ljava/util/Enumeration;", false)
/// Returns an enumeration of the values in this hashtable.
/// signature: ()Ljava/util/Enumeration<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#elements()>
pub fn[K, V] Hashtable::elements(self : Hashtable[K, V]) -> Enumeration[V]? {
  let value = m_hashtable__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

let m_hashtable__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"entrySet", b"()Ljava/util/Set;", false)
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#entrySet()>
pub fn[K, V] Hashtable::entry_set(self : Hashtable[K, V]) -> Set[Map_Entry[K, V]]? {
  let value = m_hashtable__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

let m_hashtable__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Compares the specified Object with this Map for equality, as per the definition in the Map interface.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Hashtable::equals(self : Hashtable[K, V], o : T) -> Bool {
  let value = m_hashtable__equals.invoke_bool_obj(self.0, o.as_object().as_jobject())
  value
}

let m_hashtable__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false)
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] Hashtable::for_each(self : Hashtable[K, V], action : T) -> Unit {
  m_hashtable__for_each.invoke_void_obj(self.0, action.as_bi_consumer().as_jobject())
}

let m_hashtable__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Hashtable::get(self : Hashtable[K, V], key : T) -> V? {
  let value = m_hashtable__get.invoke_obj_obj(self.0, key.as_object().as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__get_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"getOrDefault", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Hashtable::get_or_default(self : Hashtable[K, V], key : T, default_value : V) -> V? {
  let args = m_hashtable__get_or_default.borrow_args(2)
  let held0 = key.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = default_value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__get_or_default.invoke_obj(self.0, args)
  m_hashtable__get_or_default.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"hashCode", b"()I", false)
/// Returns the hash code value for this Map as per the definition in the Map interface.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#hashCode()>
pub fn[K, V] Hashtable::hash_code(self : Hashtable[K, V]) -> Int {
  let value = m_hashtable__hash_code.invoke_i32_0(self.0)
  value
}

let m_hashtable__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"isEmpty", b"()Z", false)
/// Tests if this hashtable maps no keys to values.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#isEmpty()>
pub fn[K, V] Hashtable::is_empty(self : Hashtable[K, V]) -> Bool {
  let value = m_hashtable__is_empty.invoke_bool_0(self.0)
  value
}

let m_hashtable__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"keySet", b"()Ljava/util/Set;", false)
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#keySet()>
pub fn[K, V] Hashtable::key_set(self : Hashtable[K, V]) -> Set[K]? {
  let value = m_hashtable__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

let m_hashtable__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"keys", b"()Ljava/util/Enumeration;", false)
/// Returns an enumeration of the keys in this hashtable.
/// signature: ()Ljava/util/Enumeration<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#keys()>
pub fn[K, V] Hashtable::keys(self : Hashtable[K, V]) -> Enumeration[K]? {
  let value = m_hashtable__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

let m_hashtable__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"merge", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `java.util.ConcurrentModificationException` if the remapping function modified this map during computation.
/// signature: (TK;TV;Ljava/util/function/BiFunction<-TV;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] Hashtable::merge(self : Hashtable[K, V], key : K, value : V, remapping_function : T) -> V? {
  let args = m_hashtable__merge.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let held2 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_hashtable__merge.invoke_obj(self.0, args)
  m_hashtable__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"<init>", b"()V", false)
/// Constructs a new, empty hashtable with a default initial capacity (11) and load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#Hashtable()>
pub fn[K, V] Hashtable::new() -> Hashtable[K, V] {
  let made = m_hashtable__new.invoke_new_0()
  match made {
    Some(obj) => Hashtable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Hashtable::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hashtable__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"<init>", b"(I)V", false)
/// Constructs a new, empty hashtable with the specified initial capacity and default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#Hashtable(int)>
pub fn[K, V] Hashtable::new_int(initial_capacity : Int) -> Hashtable[K, V] {
  let made = m_hashtable__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => Hashtable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Hashtable::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hashtable__new_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"<init>", b"(IF)V", false)
/// Constructs a new, empty hashtable with the specified initial capacity and the specified load factor.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#Hashtable(int,%20float)>
pub fn[K, V] Hashtable::new_int_float(initial_capacity : Int, load_factor : Float) -> Hashtable[K, V] {
  let args = m_hashtable__new_int_float.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  let made = m_hashtable__new_int_float.invoke_new(args)
  m_hashtable__new_int_float.release_args()
  match made {
    Some(obj) => Hashtable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Hashtable::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hashtable__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"<init>", b"(Ljava/util/Map;)V", false)
/// Constructs a new hashtable with the same mappings as the given Map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#Hashtable(java.util.Map)>
pub fn[K, V, T : IsMap] Hashtable::new_map(t : T) -> Hashtable[K, V] {
  let made = m_hashtable__new_map.invoke_new_obj(t.as_map().as_jobject())
  match made {
    Some(obj) => Hashtable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Hashtable::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_hashtable__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Maps the specified `key` to the specified `value` in this hashtable.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Hashtable::put(self : Hashtable[K, V], key : K, value : V) -> V? {
  let args = m_hashtable__put.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__put.invoke_obj(self.0, args)
  m_hashtable__put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"putAll", b"(Ljava/util/Map;)V", false)
/// Copies all of the mappings from the specified map to this hashtable.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] Hashtable::put_all(self : Hashtable[K, V], t : T) -> Unit {
  m_hashtable__put_all.invoke_void_obj(self.0, t.as_map().as_jobject())
}

let m_hashtable__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Hashtable::put_if_absent(self : Hashtable[K, V], key : K, value : V) -> V? {
  let args = m_hashtable__put_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__put_if_absent.invoke_obj(self.0, args)
  m_hashtable__put_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__rehash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"rehash", b"()V", false)
/// Increases the capacity of and internally reorganizes this hashtable, in order to accommodate and access its entries more efficiently.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#rehash()>
pub fn[K, V] Hashtable::rehash(self : Hashtable[K, V]) -> Unit {
  m_hashtable__rehash.invoke_void_0(self.0)
}

let m_hashtable__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Removes the key (and its corresponding value) from this hashtable.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Hashtable::remove(self : Hashtable[K, V], key : T) -> V? {
  let value = m_hashtable__remove.invoke_obj_obj(self.0, key.as_object().as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"remove", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Hashtable::remove_object(self : Hashtable[K, V], key : T0, value : T1) -> Bool {
  let args = m_hashtable__remove_object.borrow_args(2)
  let held0 = key.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__remove_object.invoke_bool(self.0, args)
  m_hashtable__remove_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_hashtable__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Hashtable::replace(self : Hashtable[K, V], key : K, value : V) -> V? {
  let args = m_hashtable__replace.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_hashtable__replace.invoke_obj(self.0, args)
  m_hashtable__replace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_hashtable__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"replaceAll", b"(Ljava/util/function/BiFunction;)V", false)
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] Hashtable::replace_all(self : Hashtable[K, V], function : T) -> Unit {
  m_hashtable__replace_all.invoke_void_obj(self.0, function.as_bi_function().as_jobject())
}

let m_hashtable__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Hashtable::replace_object(self : Hashtable[K, V], key : K, old_value : V, new_value : V) -> Bool {
  let args = m_hashtable__replace_object.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = old_value.as_jobject()
  args.set_obj(1, held1)
  let held2 = new_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_hashtable__replace_object.invoke_bool(self.0, args)
  m_hashtable__replace_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_hashtable__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"size", b"()I", false)
/// Returns the number of keys in this hashtable.
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#size()>
pub fn[K, V] Hashtable::size(self : Hashtable[K, V]) -> Int {
  let value = m_hashtable__size.invoke_i32_0(self.0)
  value
}

let m_hashtable__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"toString", b"()Ljava/lang/String;", false)
/// Returns a string representation of this `Hashtable` object in the form of a set of entries, enclosed in braces and separated by the ASCII characters " ,&nbsp;" (comma and space).
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#toString()>
pub fn[K, V] Hashtable::to_string_(self : Hashtable[K, V]) -> String? {
  let value = m_hashtable__to_string_.invoke_string_0(self.0)
  value
}

let m_hashtable__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/Hashtable", b"values", b"()Ljava/util/Collection;", false)
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Hashtable#values()>
pub fn[K, V] Hashtable::values(self : Hashtable[K, V]) -> Collection[V]? {
  let value = m_hashtable__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collection::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject, K, V] Hashtable::cast(obj : T) -> Hashtable[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Hashtable::iter2(self : Hashtable[K, V]) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0).iter().map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}

