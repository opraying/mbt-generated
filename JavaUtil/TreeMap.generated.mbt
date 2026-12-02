/// A Red-Black tree based `NavigableMap` implementation.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/util/AbstractMap<TK;TV;>;Ljava/util/NavigableMap<TK;TV;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap>
/// java: java.util.TreeMap
pub struct TreeMap[K, V](@JniRuntime.JObject)

pub impl[K, V] @JniRuntime.JavaObject for TreeMap[K, V] with as_jobject(self) {
  self.0
}

pub impl[K, V] @JniRuntime.JavaObject for TreeMap[K, V] with from_jobject(obj) {
  TreeMap(obj)
}

pub impl[K, V] @JniRuntime.JavaObject for TreeMap[K, V] with static_class_name() {
  Some(b"java/util/TreeMap")
}

pub impl[K, V] Eq for TreeMap[K, V] with equal(self, other) {
  self.0 == other.0
}

pub impl[K, V] Hash for TreeMap[K, V] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[K, V] Show for TreeMap[K, V] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TreeMap with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TreeMap with Eq::{equal, not_equal}

pub extend TreeMap with Hash::{hash_combine, hash}

pub extend TreeMap with Show::{output, to_string}

pub impl[K, V] @debug.Debug for TreeMap[K, V] with to_repr(self) {
  @debug.Repr::opaque_("TreeMap", @debug.Repr::literal(self.0.to_string()))
}

pub extend TreeMap with @debug.Debug::{to_repr}

pub(open) trait IsTreeMap {
  as_tree_map(Self) -> TreeMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

pub impl[K, V] IsTreeMap for TreeMap[K, V] with as_tree_map(self) {
  TreeMap::from_jobject(self.0)
}

pub extend TreeMap with IsTreeMap::{as_tree_map}

pub impl[K, V] @JavaIo.IsSerializable for TreeMap[K, V] with as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

pub extend TreeMap with @JavaIo.IsSerializable::{as_serializable}

pub impl[K, V] @JavaLang.IsCloneable for TreeMap[K, V] with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend TreeMap with @JavaLang.IsCloneable::{as_cloneable}

pub impl[K, V] @JavaLang.IsObject for TreeMap[K, V] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TreeMap with @JavaLang.IsObject::{as_object}

pub impl[K, V] IsAbstractMap for TreeMap[K, V] with as_abstract_map(self) {
  AbstractMap::from_jobject(self.0)
}

pub extend TreeMap with IsAbstractMap::{as_abstract_map}

pub impl[K, V] IsMap for TreeMap[K, V] with as_map(self) {
  Map::from_jobject(self.0)
}

pub extend TreeMap with IsMap::{as_map}

pub impl[K, V] IsNavigableMap for TreeMap[K, V] with as_navigable_map(self) {
  NavigableMap::from_jobject(self.0)
}

pub extend TreeMap with IsNavigableMap::{as_navigable_map}

pub impl[K, V] IsSequencedMap for TreeMap[K, V] with as_sequenced_map(self) {
  SequencedMap::from_jobject(self.0)
}

pub extend TreeMap with IsSequencedMap::{as_sequenced_map}

pub impl[K, V] IsSortedMap for TreeMap[K, V] with as_sorted_map(self) {
  SortedMap::from_jobject(self.0)
}

pub extend TreeMap with IsSortedMap::{as_sorted_map}

let m_tree_map__ceiling_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"ceilingEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;", false)
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#ceilingEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::ceiling_entry(self : TreeMap[K, V], key : K) -> Map_Entry[K, V]? {
  let value = m_tree_map__ceiling_entry.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__ceiling_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"ceilingKey", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#ceilingKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::ceiling_key(self : TreeMap[K, V], key : K) -> K? {
  let value = m_tree_map__ceiling_key.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

let m_tree_map__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"clear", b"()V", false)
/// Removes all of the mappings from this map.
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#clear()>
pub fn[K, V] TreeMap::clear(self : TreeMap[K, V]) -> Unit {
  m_tree_map__clear.invoke_void_0(self.0)
}

let m_tree_map__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"clone", b"()Ljava/lang/Object;", false)
/// Returns a shallow copy of this `TreeMap` instance.
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#clone()>
pub fn[K, V] TreeMap::clone(self : TreeMap[K, V]) -> @JavaLang.Object {
  let value = m_tree_map__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

let m_tree_map__comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"comparator", b"()Ljava/util/Comparator;", false)
/// signature: ()Ljava/util/Comparator<-TK;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#comparator()>
pub fn[K, V] TreeMap::comparator(self : TreeMap[K, V]) -> Comparator[@JniRuntime.JObject]? {
  let value = m_tree_map__comparator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

let m_tree_map__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"compute", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] TreeMap::compute(self : TreeMap[K, V], key : K, remapping_function : T) -> V? {
  let args = m_tree_map__compute.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__compute.invoke_obj(self.0, args)
  m_tree_map__compute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"computeIfAbsent", b"(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the mapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/Function<-TK;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsFunction] TreeMap::compute_if_absent(self : TreeMap[K, V], key : K, mapping_function : T) -> V? {
  let args = m_tree_map__compute_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = mapping_function.as_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__compute_if_absent.invoke_obj(self.0, args)
  m_tree_map__compute_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"computeIfPresent", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] TreeMap::compute_if_present(self : TreeMap[K, V], key : K, remapping_function : T) -> V? {
  let args = m_tree_map__compute_if_present.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__compute_if_present.invoke_obj(self.0, args)
  m_tree_map__compute_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"containsKey", b"(Ljava/lang/Object;)Z", false)
/// Returns `true` if this map contains a mapping for the specified key.
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#containsKey(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] TreeMap::contains_key(self : TreeMap[K, V], key : T?) -> Bool {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tree_map__contains_key.invoke_bool_obj(self.0, held0)
  value
}

let m_tree_map__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"containsValue", b"(Ljava/lang/Object;)Z", false)
/// Returns `true` if this map maps one or more keys to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#containsValue(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] TreeMap::contains_value(self : TreeMap[K, V], value : T?) -> Bool {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tree_map__contains_value.invoke_bool_obj(self.0, held0)
  value
}

let m_tree_map__descending_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"descendingKeySet", b"()Ljava/util/NavigableSet;", false)
/// signature: ()Ljava/util/NavigableSet<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#descendingKeySet()>
pub fn[K, V] TreeMap::descending_key_set(self : TreeMap[K, V]) -> NavigableSet[K] {
  let value = m_tree_map__descending_key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

let m_tree_map__descending_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"descendingMap", b"()Ljava/util/NavigableMap;", false)
/// signature: ()Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#descendingMap()>
pub fn[K, V] TreeMap::descending_map(self : TreeMap[K, V]) -> NavigableMap[K, V] {
  let value = m_tree_map__descending_map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

let m_tree_map__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"entrySet", b"()Ljava/util/Set;", false)
/// Returns a `Set` view of the mappings contained in this map.
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#entrySet()>
pub fn[K, V] TreeMap::entry_set(self : TreeMap[K, V]) -> Set[Map_Entry[K, V]] {
  let value = m_tree_map__entry_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

let m_tree_map__first_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"firstEntry", b"()Ljava/util/Map$Entry;", false)
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#firstEntry()>
pub fn[K, V] TreeMap::first_entry(self : TreeMap[K, V]) -> Map_Entry[K, V]? {
  let value = m_tree_map__first_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__first_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"firstKey", b"()Ljava/lang/Object;", false)
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#firstKey()>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::first_key(self : TreeMap[K, V]) -> K? {
  let value = m_tree_map__first_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

let m_tree_map__floor_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"floorEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;", false)
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#floorEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::floor_entry(self : TreeMap[K, V], key : K) -> Map_Entry[K, V]? {
  let value = m_tree_map__floor_entry.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__floor_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"floorKey", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#floorKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::floor_key(self : TreeMap[K, V], key : K) -> K? {
  let value = m_tree_map__floor_key.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

let m_tree_map__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false)
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#forEach(java.util.function.BiConsumer)>
pub fn[K, V, T : @JavaUtilFunction.IsBiConsumer] TreeMap::for_each(self : TreeMap[K, V], action : T) -> Unit {
  m_tree_map__for_each.invoke_void_obj(self.0, action.as_bi_consumer().as_jobject())
}

let m_tree_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] TreeMap::get(self : TreeMap[K, V], key : T?) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tree_map__get.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__head_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"headMap", b"(Ljava/lang/Object;)Ljava/util/SortedMap;", false)
/// signature: (TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#headMap(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::head_map(self : TreeMap[K, V], to_key : K) -> SortedMap[K, V] {
  let value = m_tree_map__head_map.invoke_obj_obj(self.0, to_key.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

let m_tree_map__head_map_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"headMap", b"(Ljava/lang/Object;Z)Ljava/util/NavigableMap;", false)
/// signature: (TK;Z)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#headMap(java.lang.Object,%20boolean)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::head_map_bool(self : TreeMap[K, V], to_key : K, inclusive : Bool) -> NavigableMap[K, V] {
  let args = m_tree_map__head_map_bool.borrow_args(2)
  let held0 = to_key.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_tree_map__head_map_bool.invoke_obj(self.0, args)
  m_tree_map__head_map_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

let m_tree_map__higher_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"higherEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;", false)
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#higherEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::higher_entry(self : TreeMap[K, V], key : K) -> Map_Entry[K, V]? {
  let value = m_tree_map__higher_entry.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__higher_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"higherKey", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#higherKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::higher_key(self : TreeMap[K, V], key : K) -> K? {
  let value = m_tree_map__higher_key.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

let m_tree_map__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"keySet", b"()Ljava/util/Set;", false)
/// Returns a `Set` view of the keys contained in this map.
/// signature: ()Ljava/util/Set<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#keySet()>
pub fn[K, V] TreeMap::key_set(self : TreeMap[K, V]) -> Set[K] {
  let value = m_tree_map__key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

let m_tree_map__last_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"lastEntry", b"()Ljava/util/Map$Entry;", false)
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#lastEntry()>
pub fn[K, V] TreeMap::last_entry(self : TreeMap[K, V]) -> Map_Entry[K, V]? {
  let value = m_tree_map__last_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__last_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"lastKey", b"()Ljava/lang/Object;", false)
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#lastKey()>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::last_key(self : TreeMap[K, V]) -> K? {
  let value = m_tree_map__last_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

let m_tree_map__lower_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"lowerEntry", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;", false)
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#lowerEntry(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::lower_entry(self : TreeMap[K, V], key : K) -> Map_Entry[K, V]? {
  let value = m_tree_map__lower_entry.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__lower_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"lowerKey", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;)TK;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#lowerKey(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::lower_key(self : TreeMap[K, V], key : K) -> K? {
  let value = m_tree_map__lower_key.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

let m_tree_map__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"merge", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// This method will, on a best-effort basis, throw a `ConcurrentModificationException` if it is detected that the remapping function modifies this map during computation.
/// signature: (TK;TV;Ljava/util/function/BiFunction<-TV;-TV;+TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject, T : @JavaUtilFunction.IsBiFunction] TreeMap::merge(self : TreeMap[K, V], key : K, value : V, remapping_function : T) -> V? {
  let args = m_tree_map__merge.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let held2 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_tree_map__merge.invoke_obj(self.0, args)
  m_tree_map__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__navigable_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"navigableKeySet", b"()Ljava/util/NavigableSet;", false)
/// signature: ()Ljava/util/NavigableSet<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#navigableKeySet()>
pub fn[K, V] TreeMap::navigable_key_set(self : TreeMap[K, V]) -> NavigableSet[K] {
  let value = m_tree_map__navigable_key_set.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

let m_tree_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"<init>", b"()V", false)
/// Constructs a new, empty tree map, using the natural ordering of its keys.
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#TreeMap()>
pub fn[K, V] TreeMap::new() -> TreeMap[K, V] {
  let made = m_tree_map__new.invoke_new_0()
  match made {
    Some(obj) => TreeMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_tree_map__new_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"<init>", b"(Ljava/util/Comparator;)V", false)
/// Constructs a new, empty tree map, ordered according to the given comparator.
/// signature: (Ljava/util/Comparator<-TK;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#TreeMap(java.util.Comparator)>
pub fn[K, V, T : IsComparator] TreeMap::new_comparator(comparator : T?) -> TreeMap[K, V] {
  let held0 = match comparator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  let made = m_tree_map__new_comparator.invoke_new_obj(held0)
  match made {
    Some(obj) => TreeMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_tree_map__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"<init>", b"(Ljava/util/Map;)V", false)
/// Constructs a new tree map containing the same mappings as the given map, ordered according to the natural ordering of its keys.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#TreeMap(java.util.Map)>
pub fn[K, V, T : IsMap] TreeMap::new_map(m : T) -> TreeMap[K, V] {
  let made = m_tree_map__new_map.invoke_new_obj(m.as_map().as_jobject())
  match made {
    Some(obj) => TreeMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_tree_map__new_sorted_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"<init>", b"(Ljava/util/SortedMap;)V", false)
/// Constructs a new tree map containing the same mappings and using the same ordering as the specified sorted map.
/// signature: (Ljava/util/SortedMap<TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#TreeMap(java.util.SortedMap)>
pub fn[K, V, T : IsSortedMap] TreeMap::new_sorted_map(m : T) -> TreeMap[K, V] {
  let made = m_tree_map__new_sorted_map.invoke_new_obj(m.as_sorted_map().as_jobject())
  match made {
    Some(obj) => TreeMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_tree_map__poll_first_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"pollFirstEntry", b"()Ljava/util/Map$Entry;", false)
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#pollFirstEntry()>
pub fn[K, V] TreeMap::poll_first_entry(self : TreeMap[K, V]) -> Map_Entry[K, V]? {
  let value = m_tree_map__poll_first_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__poll_last_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"pollLastEntry", b"()Ljava/util/Map$Entry;", false)
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#pollLastEntry()>
pub fn[K, V] TreeMap::poll_last_entry(self : TreeMap[K, V]) -> Map_Entry[K, V]? {
  let value = m_tree_map__poll_last_entry.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Map_Entry::from_jobject(obj))
  }
}

let m_tree_map__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Associates the specified value with the specified key in this map.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::put(self : TreeMap[K, V], key : K, value : V) -> V? {
  let args = m_tree_map__put.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__put.invoke_obj(self.0, args)
  m_tree_map__put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"putAll", b"(Ljava/util/Map;)V", false)
/// Copies all of the mappings from the specified map to this map.
/// signature: (Ljava/util/Map<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#putAll(java.util.Map)>
pub fn[K, V, T : IsMap] TreeMap::put_all(self : TreeMap[K, V], map : T) -> Unit {
  m_tree_map__put_all.invoke_void_obj(self.0, map.as_map().as_jobject())
}

let m_tree_map__put_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"putFirst", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Throws `UnsupportedOperationException`.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#putFirst(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::put_first(self : TreeMap[K, V], k : K, v : V) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_tree_map__put_first.borrow_args(2)
  let held0 = k.as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__put_first.invoke_obj(self.0, args)
  m_tree_map__put_first.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}
pub fn TreeMap::put_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_tree_map__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::put_if_absent(self : TreeMap[K, V], key : K, value : V) -> V? {
  let args = m_tree_map__put_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__put_if_absent.invoke_obj(self.0, args)
  m_tree_map__put_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__put_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"putLast", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Throws `UnsupportedOperationException`.
/// signature: (TK;TV;)TV;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#putLast(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::put_last(self : TreeMap[K, V], k : K, v : V) -> V? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_tree_map__put_last.borrow_args(2)
  let held0 = k.as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__put_last.invoke_obj(self.0, args)
  m_tree_map__put_last.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}
pub fn TreeMap::put_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_tree_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Removes the mapping for this key from this TreeMap if present.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] TreeMap::remove(self : TreeMap[K, V], key : T?) -> V? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tree_map__remove.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#replace(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::replace(self : TreeMap[K, V], key : K, value : V) -> V? {
  let args = m_tree_map__replace.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__replace.invoke_obj(self.0, args)
  m_tree_map__replace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

let m_tree_map__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"replaceAll", b"(Ljava/util/function/BiFunction;)V", false)
/// signature: (Ljava/util/function/BiFunction<-TK;-TV;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#replaceAll(java.util.function.BiFunction)>
pub fn[K, V, T : @JavaUtilFunction.IsBiFunction] TreeMap::replace_all(self : TreeMap[K, V], function : T) -> Unit {
  m_tree_map__replace_all.invoke_void_obj(self.0, function.as_bi_function().as_jobject())
}

let m_tree_map__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// signature: (TK;TV;TV;)Z
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::replace_object(self : TreeMap[K, V], key : K, old_value : V?, new_value : V) -> Bool {
  let args = m_tree_map__replace_object.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = match old_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = new_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_tree_map__replace_object.invoke_bool(self.0, args)
  m_tree_map__replace_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_tree_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"size", b"()I", false)
/// Returns the number of key-value mappings in this map.
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#size()>
pub fn[K, V] TreeMap::size(self : TreeMap[K, V]) -> Int {
  let value = m_tree_map__size.invoke_i32_0(self.0)
  value
}

let m_tree_map__sub_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"subMap", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;", false)
/// signature: (TK;TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#subMap(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::sub_map(self : TreeMap[K, V], from_key : K, to_key : K) -> SortedMap[K, V] {
  let args = m_tree_map__sub_map.borrow_args(2)
  let held0 = from_key.as_jobject()
  args.set_obj(0, held0)
  let held1 = to_key.as_jobject()
  args.set_obj(1, held1)
  let value = m_tree_map__sub_map.invoke_obj(self.0, args)
  m_tree_map__sub_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

let m_tree_map__sub_map_bool_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"subMap", b"(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;", false)
/// signature: (TK;ZTK;Z)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#subMap(java.lang.Object,%20boolean,%20java.lang.Object,%20boolean)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::sub_map_bool_object_bool(self : TreeMap[K, V], from_key : K, from_inclusive : Bool, to_key : K, to_inclusive : Bool) -> NavigableMap[K, V] {
  let args = m_tree_map__sub_map_bool_object_bool.borrow_args(4)
  let held0 = from_key.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, from_inclusive)
  let held2 = to_key.as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, to_inclusive)
  let value = m_tree_map__sub_map_bool_object_bool.invoke_obj(self.0, args)
  m_tree_map__sub_map_bool_object_bool.release_args()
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

let m_tree_map__tail_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"tailMap", b"(Ljava/lang/Object;)Ljava/util/SortedMap;", false)
/// signature: (TK;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#tailMap(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::tail_map(self : TreeMap[K, V], from_key : K) -> SortedMap[K, V] {
  let value = m_tree_map__tail_map.invoke_obj_obj(self.0, from_key.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

let m_tree_map__tail_map_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"tailMap", b"(Ljava/lang/Object;Z)Ljava/util/NavigableMap;", false)
/// signature: (TK;Z)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#tailMap(java.lang.Object,%20boolean)>
pub fn[K : @JniRuntime.JavaObject, V] TreeMap::tail_map_bool(self : TreeMap[K, V], from_key : K, inclusive : Bool) -> NavigableMap[K, V] {
  let args = m_tree_map__tail_map_bool.borrow_args(2)
  let held0 = from_key.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_tree_map__tail_map_bool.invoke_obj(self.0, args)
  m_tree_map__tail_map_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

let m_tree_map__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/util/TreeMap", b"values", b"()Ljava/util/Collection;", false)
/// Returns a `Collection` view of the values contained in this map.
/// signature: ()Ljava/util/Collection<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeMap#values()>
pub fn[K, V] TreeMap::values(self : TreeMap[K, V]) -> Collection[V] {
  let value = m_tree_map__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject, K, V] TreeMap::cast(obj : T) -> TreeMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#isEmpty()>
pub fn[K, V] TreeMap::is_empty(self : TreeMap[K, V]) -> Bool {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.is_empty()
}

/// Compares the specified object with this map for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] TreeMap::equals(self : TreeMap[K, V], o : T?) -> Bool {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.equals(o)
}

/// Returns the hash code value for this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#hashCode()>
pub fn[K, V] TreeMap::hash_code(self : TreeMap[K, V]) -> Int {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.hash_code()
}

/// Returns a string representation of this map.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap#toString()>
pub fn[K, V] TreeMap::to_string_(self : TreeMap[K, V]) -> String {
  let super_ : AbstractMap[K, V] = AbstractMap::from_jobject(self.0)
  super_.to_string_()
}

/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] TreeMap::get_or_default(self : TreeMap[K, V], key : T?, default_value : V?) -> V? {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.get_or_default(key, default_value)
}

/// Removes the entry for the specified key only if it is currently mapped to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Map#remove(java.lang.Object,%20java.lang.Object)>
pub fn[K, V, T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] TreeMap::remove_object(self : TreeMap[K, V], key : T0?, value : T1?) -> Bool {
  let super_ : Map[K, V] = Map::from_jobject(self.0)
  super_.remove_object(key, value)
}

/// This method is equivalent to `#descendingMap descendingMap`.
/// signature: ()Ljava/util/NavigableMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableMap#reversed()>
pub fn[K, V] TreeMap::reversed(self : TreeMap[K, V]) -> NavigableMap[K, V] raise @JniRuntime.JniError {
  let super_ : NavigableMap[K, V] = NavigableMap::from_jobject(self.0)
  super_.reversed()
}

/// Returns a `SequencedSet` view of this map's `#keySet keySet`.
/// signature: ()Ljava/util/SequencedSet<TK;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedKeySet()>
pub fn[K, V] TreeMap::sequenced_key_set(self : TreeMap[K, V]) -> SequencedSet[K]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_key_set()
}

/// Returns a `SequencedCollection` view of this map's `#values values` collection.
/// signature: ()Ljava/util/SequencedCollection<TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedValues()>
pub fn[K, V] TreeMap::sequenced_values(self : TreeMap[K, V]) -> SequencedCollection[V]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_values()
}

/// Returns a `SequencedSet` view of this map's `#entrySet entrySet`.
/// signature: ()Ljava/util/SequencedSet<Ljava/util/Map$Entry<TK;TV;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedMap#sequencedEntrySet()>
pub fn[K, V] TreeMap::sequenced_entry_set(self : TreeMap[K, V]) -> SequencedSet[Map_Entry[K, V]]? raise @JniRuntime.JniError {
  let super_ : SequencedMap[K, V] = SequencedMap::from_jobject(self.0)
  super_.sequenced_entry_set()
}

/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TreeMap::iter2(self : TreeMap[K, V]) -> Iter2[K?, V?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0).iter().map(fn(p) { (p.0.map(K::from_jobject), p.1.map(V::from_jobject)) }),
  )
}

