///|
/// This class consists exclusively of static methods that operate on or return collections.
/// Docs: <https://developer.android.com/reference/java/util/Collections>
/// java: java.util.Collections
pub struct Collections(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Collections with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Collections with fn from_jobject(obj) {
  Collections(obj)
}

///|
pub impl @JniRuntime.JavaObject for Collections with fn static_class_name() {
  Some(b"java/util/Collections")
}

///|
pub impl Eq for Collections with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Collections with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Collections with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Collections with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Collections with Eq::{equal, not_equal}

///|
pub extend Collections with Hash::{hash_combine, hash}

///|
pub extend Collections with Show::{output, to_string}

///|
pub impl @debug.Debug for Collections with fn to_repr(self) {
  @debug.Repr::opaque_("Collections", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Collections with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollections {
  fn as_collections(Self) -> Collections
}

///|
pub impl IsCollections for Collections with fn as_collections(self) {
  self
}

///|
pub extend Collections with IsCollections::{as_collections}

///|
pub impl @JavaLang.IsObject for Collections with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Collections with @JavaLang.IsObject::{as_object}

///|
let f_collections__empty_list : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Collections", b"EMPTY_LIST", b"Ljava/util/List;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Collections#EMPTY_LIST>
pub fn Collections::get_empty_list() -> List[@JniRuntime.JObject] {
  match f_collections__empty_list.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let f_collections__empty_map : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Collections", b"EMPTY_MAP", b"Ljava/util/Map;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Collections#EMPTY_MAP>
pub fn Collections::get_empty_map() -> Map[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
] {
  match f_collections__empty_map.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
let f_collections__empty_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Collections", b"EMPTY_SET", b"Ljava/util/Set;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Collections#EMPTY_SET>
pub fn Collections::get_empty_set() -> Set[@JniRuntime.JObject] {
  match f_collections__empty_set.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"addAll", b"(Ljava/util/Collection;[Ljava/lang/Object;)Z",
  true,
)

///|
/// Adds all of the specified elements to the specified collection.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<-TT;>;[TT;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collections#addAll(java.util.Collection,%20java.lang.Object[])>
pub fn[W : IsCollection] Collections::add_all(
  c : W,
  elements : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Bool {
  let args = m_collections__add_all.borrow_args(2)
  let held0 = c.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = elements.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__add_all.invoke_static_bool(args)
  m_collections__add_all.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collections__as_lifo_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"asLifoQueue", b"(Ljava/util/Deque;)Ljava/util/Queue;",
  true,
)

///|
/// Returns a view of a `Deque` as a Last-in-first-out (Lifo) `Queue`.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Deque<TT;>;)Ljava/util/Queue<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#asLifoQueue(java.util.Deque)>
pub fn[T] Collections::as_lifo_queue(deque : Deque[T]) -> Queue[T] {
  let value = m_collections__as_lifo_queue.invoke_static_obj_obj(
    deque.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Queue::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Queue::from_jobject(obj)
  }
}

///|
let m_collections__binary_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"binarySearch", b"(Ljava/util/List;Ljava/lang/Object;)I",
  true,
)

///|
/// Searches the specified list for the specified object using the binary search algorithm.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<+Ljava/lang/Comparable<-TT;>;>;TT;)I
/// Docs: <https://developer.android.com/reference/java/util/Collections#binarySearch(java.util.List,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsList] Collections::binary_search(
  list : W,
  key : T,
) -> Int32 {
  let args = m_collections__binary_search.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__binary_search.invoke_static_i32(args)
  m_collections__binary_search.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collections__binary_search_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"binarySearch", b"(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I",
  true,
)

///|
/// Searches the specified list for the specified object using the binary search algorithm.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<+TT;>;TT;Ljava/util/Comparator<-TT;>;)I
/// Docs: <https://developer.android.com/reference/java/util/Collections#binarySearch(java.util.List,%20java.lang.Object,%20java.util.Comparator)>
pub fn[T : @JniRuntime.JavaObject, T0 : IsList, T2 : IsComparator] Collections::binary_search_comparator(
  list : T0,
  key : T,
  c : T2?,
) -> Int32 {
  let args = m_collections__binary_search_comparator.borrow_args(3)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let held2 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_collections__binary_search_comparator.invoke_static_i32(args)
  m_collections__binary_search_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_collections__checked_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedCollection", b"(Ljava/util/Collection;Ljava/lang/Class;)Ljava/util/Collection;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified collection.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/Collection<TE;>;Ljava/lang/Class<TE;>;)Ljava/util/Collection<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedCollection(java.util.Collection,%20java.lang.Class)>
pub fn[E] Collections::checked_collection(
  c : Collection[E],
  type_ : @JavaLang.Class[E],
) -> Collection[E] {
  let args = m_collections__checked_collection.borrow_args(2)
  let held0 = c.as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__checked_collection.invoke_static_obj(args)
  m_collections__checked_collection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
let m_collections__checked_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedList", b"(Ljava/util/List;Ljava/lang/Class;)Ljava/util/List;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified list.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/List<TE;>;Ljava/lang/Class<TE;>;)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedList(java.util.List,%20java.lang.Class)>
pub fn[E] Collections::checked_list(
  list : List[E],
  type_ : @JavaLang.Class[E],
) -> List[E] {
  let args = m_collections__checked_list.borrow_args(2)
  let held0 = list.as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__checked_list.invoke_static_obj(args)
  m_collections__checked_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_collections__checked_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedMap", b"(Ljava/util/Map;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/Map;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Map<TK;TV;>;Ljava/lang/Class<TK;>;Ljava/lang/Class<TV;>;)Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedMap(java.util.Map,%20java.lang.Class,%20java.lang.Class)>
pub fn[K, V] Collections::checked_map(
  m : Map[K, V],
  key_type : @JavaLang.Class[K],
  value_type : @JavaLang.Class[V],
) -> Map[K, V] {
  let args = m_collections__checked_map.borrow_args(3)
  let held0 = m.as_jobject()
  args.set_obj(0, held0)
  let held1 = key_type.as_jobject()
  args.set_obj(1, held1)
  let held2 = value_type.as_jobject()
  args.set_obj(2, held2)
  let value = m_collections__checked_map.invoke_static_obj(args)
  m_collections__checked_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
let m_collections__checked_navigable_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedNavigableMap", b"(Ljava/util/NavigableMap;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/NavigableMap;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified navigable map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/NavigableMap<TK;TV;>;Ljava/lang/Class<TK;>;Ljava/lang/Class<TV;>;)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedNavigableMap(java.util.NavigableMap,%20java.lang.Class,%20java.lang.Class)>
pub fn[K, V] Collections::checked_navigable_map(
  m : NavigableMap[K, V],
  key_type : @JavaLang.Class[K],
  value_type : @JavaLang.Class[V],
) -> NavigableMap[K, V] {
  let args = m_collections__checked_navigable_map.borrow_args(3)
  let held0 = m.as_jobject()
  args.set_obj(0, held0)
  let held1 = key_type.as_jobject()
  args.set_obj(1, held1)
  let held2 = value_type.as_jobject()
  args.set_obj(2, held2)
  let value = m_collections__checked_navigable_map.invoke_static_obj(args)
  m_collections__checked_navigable_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_collections__checked_navigable_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedNavigableSet", b"(Ljava/util/NavigableSet;Ljava/lang/Class;)Ljava/util/NavigableSet;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified navigable set.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/NavigableSet<TE;>;Ljava/lang/Class<TE;>;)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedNavigableSet(java.util.NavigableSet,%20java.lang.Class)>
pub fn[E] Collections::checked_navigable_set(
  s : NavigableSet[E],
  type_ : @JavaLang.Class[E],
) -> NavigableSet[E] {
  let args = m_collections__checked_navigable_set.borrow_args(2)
  let held0 = s.as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__checked_navigable_set.invoke_static_obj(args)
  m_collections__checked_navigable_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

///|
let m_collections__checked_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedQueue", b"(Ljava/util/Queue;Ljava/lang/Class;)Ljava/util/Queue;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified queue.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/Queue<TE;>;Ljava/lang/Class<TE;>;)Ljava/util/Queue<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedQueue(java.util.Queue,%20java.lang.Class)>
pub fn[E] Collections::checked_queue(
  queue : Queue[E],
  type_ : @JavaLang.Class[E],
) -> Queue[E] {
  let args = m_collections__checked_queue.borrow_args(2)
  let held0 = queue.as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__checked_queue.invoke_static_obj(args)
  m_collections__checked_queue.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Queue::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Queue::from_jobject(obj)
  }
}

///|
let m_collections__checked_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedSet", b"(Ljava/util/Set;Ljava/lang/Class;)Ljava/util/Set;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified set.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/Set<TE;>;Ljava/lang/Class<TE;>;)Ljava/util/Set<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedSet(java.util.Set,%20java.lang.Class)>
pub fn[E] Collections::checked_set(
  s : Set[E],
  type_ : @JavaLang.Class[E],
) -> Set[E] {
  let args = m_collections__checked_set.borrow_args(2)
  let held0 = s.as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__checked_set.invoke_static_obj(args)
  m_collections__checked_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__checked_sorted_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedSortedMap", b"(Ljava/util/SortedMap;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/SortedMap;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified sorted map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/SortedMap<TK;TV;>;Ljava/lang/Class<TK;>;Ljava/lang/Class<TV;>;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedSortedMap(java.util.SortedMap,%20java.lang.Class,%20java.lang.Class)>
pub fn[K, V] Collections::checked_sorted_map(
  m : SortedMap[K, V],
  key_type : @JavaLang.Class[K],
  value_type : @JavaLang.Class[V],
) -> SortedMap[K, V] {
  let args = m_collections__checked_sorted_map.borrow_args(3)
  let held0 = m.as_jobject()
  args.set_obj(0, held0)
  let held1 = key_type.as_jobject()
  args.set_obj(1, held1)
  let held2 = value_type.as_jobject()
  args.set_obj(2, held2)
  let value = m_collections__checked_sorted_map.invoke_static_obj(args)
  m_collections__checked_sorted_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_collections__checked_sorted_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"checkedSortedSet", b"(Ljava/util/SortedSet;Ljava/lang/Class;)Ljava/util/SortedSet;",
  true,
)

///|
/// Returns a dynamically typesafe view of the specified sorted set.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/SortedSet<TE;>;Ljava/lang/Class<TE;>;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#checkedSortedSet(java.util.SortedSet,%20java.lang.Class)>
pub fn[E] Collections::checked_sorted_set(
  s : SortedSet[E],
  type_ : @JavaLang.Class[E],
) -> SortedSet[E] {
  let args = m_collections__checked_sorted_set.borrow_args(2)
  let held0 = s.as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__checked_sorted_set.invoke_static_obj(args)
  m_collections__checked_sorted_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedSet::from_jobject(obj)
  }
}

///|
let m_collections__copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"copy", b"(Ljava/util/List;Ljava/util/List;)V", true,
)

///|
/// Copies all of the elements from one list into another.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<-TT;>;Ljava/util/List<+TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#copy(java.util.List,%20java.util.List)>
pub fn[T0 : IsList, T1 : IsList] Collections::copy(dest : T0, src : T1) -> Unit {
  let args = m_collections__copy.borrow_args(2)
  let held0 = dest.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = src.as_list().as_jobject()
  args.set_obj(1, held1)
  m_collections__copy.invoke_static_void(args)
  m_collections__copy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_collections__disjoint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"disjoint", b"(Ljava/util/Collection;Ljava/util/Collection;)Z",
  true,
)

///|
/// Returns `true` if the two specified collections have no elements in common.
/// signature: (Ljava/util/Collection<*>;Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collections#disjoint(java.util.Collection,%20java.util.Collection)>
pub fn[T0 : IsCollection, T1 : IsCollection] Collections::disjoint(
  c1 : T0,
  c2 : T1,
) -> Bool {
  let args = m_collections__disjoint.borrow_args(2)
  let held0 = c1.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = c2.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__disjoint.invoke_static_bool(args)
  m_collections__disjoint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collections__empty_enumeration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyEnumeration", b"()Ljava/util/Enumeration;", true,
)

///|
/// Returns an enumeration that has no elements.
/// signature: <T:Ljava/lang/Object;>()Ljava/util/Enumeration<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyEnumeration()>
pub fn[T] Collections::empty_enumeration() -> Enumeration[T] {
  let value = m_collections__empty_enumeration.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Enumeration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Enumeration::from_jobject(obj)
  }
}

///|
let m_collections__empty_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyIterator", b"()Ljava/util/Iterator;", true,
)

///|
/// Returns an iterator that has no elements.
/// signature: <T:Ljava/lang/Object;>()Ljava/util/Iterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyIterator()>
pub fn[T] Collections::empty_iterator() -> Iterator[T] {
  let value = m_collections__empty_iterator.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_collections__empty_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyList", b"()Ljava/util/List;", true,
)

///|
/// Returns an empty list (immutable).
/// signature: <T:Ljava/lang/Object;>()Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyList()>
pub fn[T] Collections::empty_list() -> List[T] {
  let value = m_collections__empty_list.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_collections__empty_list_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyListIterator", b"()Ljava/util/ListIterator;",
  true,
)

///|
/// Returns a list iterator that has no elements.
/// signature: <T:Ljava/lang/Object;>()Ljava/util/ListIterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyListIterator()>
pub fn[T] Collections::empty_list_iterator() -> ListIterator[T] {
  let value = m_collections__empty_list_iterator.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_collections__empty_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyMap", b"()Ljava/util/Map;", true,
)

///|
/// Returns an empty map (immutable).
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>()Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyMap()>
pub fn[K, V] Collections::empty_map() -> Map[K, V] {
  let value = m_collections__empty_map.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
let m_collections__empty_navigable_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyNavigableMap", b"()Ljava/util/NavigableMap;",
  true,
)

///|
/// Returns an empty navigable map (immutable).
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>()Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyNavigableMap()>
pub fn[K, V] Collections::empty_navigable_map() -> NavigableMap[K, V] {
  let value = m_collections__empty_navigable_map.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_collections__empty_navigable_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptyNavigableSet", b"()Ljava/util/NavigableSet;",
  true,
)

///|
/// Returns an empty navigable set (immutable).
/// signature: <E:Ljava/lang/Object;>()Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptyNavigableSet()>
pub fn[E] Collections::empty_navigable_set() -> NavigableSet[E] {
  let value = m_collections__empty_navigable_set.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

///|
let m_collections__empty_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptySet", b"()Ljava/util/Set;", true,
)

///|
/// Returns an empty set (immutable).
/// signature: <T:Ljava/lang/Object;>()Ljava/util/Set<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptySet()>
pub fn[T] Collections::empty_set() -> Set[T] {
  let value = m_collections__empty_set.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__empty_sorted_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptySortedMap", b"()Ljava/util/SortedMap;", true,
)

///|
/// Returns an empty sorted map (immutable).
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>()Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptySortedMap()>
pub fn[K, V] Collections::empty_sorted_map() -> SortedMap[K, V] {
  let value = m_collections__empty_sorted_map.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_collections__empty_sorted_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"emptySortedSet", b"()Ljava/util/SortedSet;", true,
)

///|
/// Returns an empty sorted set (immutable).
/// signature: <E:Ljava/lang/Object;>()Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#emptySortedSet()>
pub fn[E] Collections::empty_sorted_set() -> SortedSet[E] {
  let value = m_collections__empty_sorted_set.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedSet::from_jobject(obj)
  }
}

///|
let m_collections__enumeration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"enumeration", b"(Ljava/util/Collection;)Ljava/util/Enumeration;",
  true,
)

///|
/// Returns an enumeration over the specified collection.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<TT;>;)Ljava/util/Enumeration<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#enumeration(java.util.Collection)>
pub fn[T] Collections::enumeration(c : Collection[T]) -> Enumeration[T] {
  let value = m_collections__enumeration.invoke_static_obj_obj(c.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Enumeration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Enumeration::from_jobject(obj)
  }
}

///|
let m_collections__fill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"fill", b"(Ljava/util/List;Ljava/lang/Object;)V", true,
)

///|
/// Replaces all of the elements of the specified list with the specified element.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<-TT;>;TT;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#fill(java.util.List,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsList] Collections::fill(
  list : W,
  obj : T,
) -> Unit {
  let args = m_collections__fill.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = obj.as_jobject()
  args.set_obj(1, held1)
  m_collections__fill.invoke_static_void(args)
  m_collections__fill.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_collections__frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"frequency", b"(Ljava/util/Collection;Ljava/lang/Object;)I",
  true,
)

///|
/// Returns the number of elements in the specified collection equal to the specified object.
/// signature: (Ljava/util/Collection<*>;Ljava/lang/Object;)I
/// Docs: <https://developer.android.com/reference/java/util/Collections#frequency(java.util.Collection,%20java.lang.Object)>
pub fn[T0 : IsCollection, T1 : @JavaLang.IsObject] Collections::frequency(
  c : T0,
  o : T1?,
) -> Int32 {
  let args = m_collections__frequency.borrow_args(2)
  let held0 = c.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_collections__frequency.invoke_static_i32(args)
  m_collections__frequency.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collections__index_of_sub_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"indexOfSubList", b"(Ljava/util/List;Ljava/util/List;)I",
  true,
)

///|
/// Returns the starting position of the first occurrence of the specified target list within the specified source list, or -1 if there is no such occurrence.
/// signature: (Ljava/util/List<*>;Ljava/util/List<*>;)I
/// Docs: <https://developer.android.com/reference/java/util/Collections#indexOfSubList(java.util.List,%20java.util.List)>
pub fn[T0 : IsList, T1 : IsList] Collections::index_of_sub_list(
  source : T0,
  target : T1,
) -> Int32 {
  let args = m_collections__index_of_sub_list.borrow_args(2)
  let held0 = source.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__index_of_sub_list.invoke_static_i32(args)
  m_collections__index_of_sub_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collections__last_index_of_sub_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"lastIndexOfSubList", b"(Ljava/util/List;Ljava/util/List;)I",
  true,
)

///|
/// Returns the starting position of the last occurrence of the specified target list within the specified source list, or -1 if there is no such occurrence.
/// signature: (Ljava/util/List<*>;Ljava/util/List<*>;)I
/// Docs: <https://developer.android.com/reference/java/util/Collections#lastIndexOfSubList(java.util.List,%20java.util.List)>
pub fn[T0 : IsList, T1 : IsList] Collections::last_index_of_sub_list(
  source : T0,
  target : T1,
) -> Int32 {
  let args = m_collections__last_index_of_sub_list.borrow_args(2)
  let held0 = source.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__last_index_of_sub_list.invoke_static_i32(args)
  m_collections__last_index_of_sub_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collections__list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"list", b"(Ljava/util/Enumeration;)Ljava/util/ArrayList;",
  true,
)

///|
/// Returns an array list containing the elements returned by the specified enumeration in the order they are returned by the enumeration.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Enumeration<TT;>;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#list(java.util.Enumeration)>
pub fn[T] Collections::list(e : Enumeration[T]) -> ArrayList[T] {
  let value = m_collections__list.invoke_static_obj_obj(e.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      ArrayList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArrayList::from_jobject(obj)
  }
}

///|
let m_collections__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"max", b"(Ljava/util/Collection;)Ljava/lang/Object;",
  true,
)

///|
/// Returns the maximum element of the given collection, according to the natural ordering of its elements.
/// signature: <T:Ljava/lang/Object;:Ljava/lang/Comparable<-TT;>;>(Ljava/util/Collection<+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Collections#max(java.util.Collection)>
pub fn[W : IsCollection] Collections::max(coll : W) -> @JavaLang.Object {
  let value = m_collections__max.invoke_static_obj_obj(
    coll.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_collections__max_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"max", b"(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;",
  true,
)

///|
/// Returns the maximum element of the given collection, according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<+TT;>;Ljava/util/Comparator<-TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Collections#max(java.util.Collection,%20java.util.Comparator)>
pub fn[T0 : IsCollection, T1 : IsComparator] Collections::max_comparator(
  coll : T0,
  comp : T1?,
) -> @JavaLang.Object? {
  let args = m_collections__max_comparator.borrow_args(2)
  let held0 = coll.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = match comp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_collections__max_comparator.invoke_static_obj(args)
  m_collections__max_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_collections__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"min", b"(Ljava/util/Collection;)Ljava/lang/Object;",
  true,
)

///|
/// Returns the minimum element of the given collection, according to the natural ordering of its elements.
/// signature: <T:Ljava/lang/Object;:Ljava/lang/Comparable<-TT;>;>(Ljava/util/Collection<+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Collections#min(java.util.Collection)>
pub fn[W : IsCollection] Collections::min(coll : W) -> @JavaLang.Object {
  let value = m_collections__min.invoke_static_obj_obj(
    coll.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_collections__min_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"min", b"(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;",
  true,
)

///|
/// Returns the minimum element of the given collection, according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<+TT;>;Ljava/util/Comparator<-TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Collections#min(java.util.Collection,%20java.util.Comparator)>
pub fn[T0 : IsCollection, T1 : IsComparator] Collections::min_comparator(
  coll : T0,
  comp : T1?,
) -> @JavaLang.Object? {
  let args = m_collections__min_comparator.borrow_args(2)
  let held0 = coll.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = match comp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_collections__min_comparator.invoke_static_obj(args)
  m_collections__min_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_collections__n_copies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"nCopies", b"(ILjava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an immutable list consisting of `n` copies of the specified object.
/// signature: <T:Ljava/lang/Object;>(ITT;)Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#nCopies(int,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Collections::n_copies(
  n : Int32,
  o : T,
) -> List[T] {
  let args = m_collections__n_copies.borrow_args(2)
  args.set_i32(0, n)
  let held1 = o.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__n_copies.invoke_static_obj(args)
  m_collections__n_copies.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_collections__new_sequenced_set_from_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"newSequencedSetFromMap", b"(Ljava/util/SequencedMap;)Ljava/util/SequencedSet;",
  true,
)

///|
/// Returns a sequenced set backed by the specified map.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/SequencedMap<TE;Ljava/lang/Boolean;>;)Ljava/util/SequencedSet<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collections#newSequencedSetFromMap(java.util.SequencedMap)>
pub fn[E] Collections::new_sequenced_set_from_map(
  map : SequencedMap[E, @JavaLang.Boolean],
) -> SequencedSet[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_collections__new_sequenced_set_from_map.invoke_static_obj_obj(
    map.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SequencedSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SequencedSet::from_jobject(obj)
  }
}

///|
pub fn Collections::new_sequenced_set_from_map_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_collections__new_set_from_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"newSetFromMap", b"(Ljava/util/Map;)Ljava/util/Set;",
  true,
)

///|
/// Returns a set backed by the specified map.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/Map<TE;Ljava/lang/Boolean;>;)Ljava/util/Set<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#newSetFromMap(java.util.Map)>
pub fn[E] Collections::new_set_from_map(
  map : Map[E, @JavaLang.Boolean],
) -> Set[E] {
  let value = m_collections__new_set_from_map.invoke_static_obj_obj(
    map.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"replaceAll", b"(Ljava/util/List;Ljava/lang/Object;Ljava/lang/Object;)Z",
  true,
)

///|
/// Replaces all occurrences of one specified value in a list with another.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<TT;>;TT;TT;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collections#replaceAll(java.util.List,%20java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsList] Collections::replace_all(
  list : W,
  old_val : T,
  new_val : T,
) -> Bool {
  let args = m_collections__replace_all.borrow_args(3)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = old_val.as_jobject()
  args.set_obj(1, held1)
  let held2 = new_val.as_jobject()
  args.set_obj(2, held2)
  let value = m_collections__replace_all.invoke_static_bool(args)
  m_collections__replace_all.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_collections__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"reverse", b"(Ljava/util/List;)V", true,
)

///|
/// Reverses the order of the elements in the specified list.
/// signature: (Ljava/util/List<*>;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#reverse(java.util.List)>
pub fn[T : IsList] Collections::reverse(list : T) -> Unit {
  m_collections__reverse.invoke_static_void_obj(list.as_list().as_jobject())
}

///|
let m_collections__reverse_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"reverseOrder", b"()Ljava/util/Comparator;", true,
)

///|
/// Returns a comparator that imposes the reverse of the natural ordering on a collection of objects that implement the `Comparable` interface.
/// signature: <T:Ljava/lang/Object;>()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#reverseOrder()>
pub fn[T] Collections::reverse_order() -> Comparator[T] {
  let value = m_collections__reverse_order.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Comparator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Comparator::from_jobject(obj)
  }
}

///|
let m_collections__reverse_order_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"reverseOrder", b"(Ljava/util/Comparator;)Ljava/util/Comparator;",
  true,
)

///|
/// Returns a comparator that imposes the reverse ordering of the specified comparator.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Comparator<TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#reverseOrder(java.util.Comparator)>
pub fn[T] Collections::reverse_order_comparator(
  cmp : Comparator[T]?,
) -> Comparator[T] {
  let held0 = match cmp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_collections__reverse_order_comparator.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Comparator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Comparator::from_jobject(obj)
  }
}

///|
let m_collections__rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"rotate", b"(Ljava/util/List;I)V", true,
)

///|
/// Rotates the elements in the specified list by the specified distance.
/// signature: (Ljava/util/List<*>;I)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#rotate(java.util.List,%20int)>
pub fn[T : IsList] Collections::rotate(list : T, distance : Int32) -> Unit {
  let args = m_collections__rotate.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, distance)
  m_collections__rotate.invoke_static_void(args)
  m_collections__rotate.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_collections__shuffle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"shuffle", b"(Ljava/util/List;)V", true,
)

///|
/// Randomly permutes the specified list using a default source of randomness.
/// signature: (Ljava/util/List<*>;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#shuffle(java.util.List)>
pub fn[T : IsList] Collections::shuffle(list : T) -> Unit {
  m_collections__shuffle.invoke_static_void_obj(list.as_list().as_jobject())
}

///|
let m_collections__shuffle_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"shuffle", b"(Ljava/util/List;Ljava/util/Random;)V",
  true,
)

///|
/// Randomly permute the specified list using the specified source of randomness.
/// signature: (Ljava/util/List<*>;Ljava/util/Random;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#shuffle(java.util.List,%20java.util.Random)>
pub fn[T0 : IsList, T1 : IsRandom] Collections::shuffle_random(
  list : T0,
  rnd : T1,
) -> Unit {
  let args = m_collections__shuffle_random.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = rnd.as_random().as_jobject()
  args.set_obj(1, held1)
  m_collections__shuffle_random.invoke_static_void(args)
  m_collections__shuffle_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_collections__shuffle_random_generator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"shuffle", b"(Ljava/util/List;Ljava/util/random/RandomGenerator;)V",
  true,
)

///|
/// Randomly permute the specified list using the specified source of randomness.
/// signature: (Ljava/util/List<*>;Ljava/util/random/RandomGenerator;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collections#shuffle(java.util.List,%20java.util.random.RandomGenerator)>
pub fn[T0 : IsList, T1 : @JavaUtilRandom.IsRandomGenerator] Collections::shuffle_random_generator(
  list : T0,
  rnd : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_collections__shuffle_random_generator.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = rnd.as_random_generator().as_jobject()
  args.set_obj(1, held1)
  m_collections__shuffle_random_generator.invoke_static_void(args)
  m_collections__shuffle_random_generator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn Collections::shuffle_random_generator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_collections__singleton : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"singleton", b"(Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an immutable set containing only the specified object.
/// signature: <T:Ljava/lang/Object;>(TT;)Ljava/util/Set<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#singleton(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Collections::singleton(o : T) -> Set[T] {
  let value = m_collections__singleton.invoke_static_obj_obj(o.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__singleton_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"singletonList", b"(Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an immutable list containing only the specified object.
/// signature: <T:Ljava/lang/Object;>(TT;)Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#singletonList(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Collections::singleton_list(
  o : T,
) -> List[T] {
  let value = m_collections__singleton_list.invoke_static_obj_obj(
    o.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_collections__singleton_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"singletonMap", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;",
  true,
)

///|
/// Returns an immutable map, mapping only the specified key to the specified value.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(TK;TV;)Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#singletonMap(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Collections::singleton_map(
  key : K,
  value : V,
) -> Map[K, V] {
  let args = m_collections__singleton_map.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_collections__singleton_map.invoke_static_obj(args)
  m_collections__singleton_map.release_args()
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
let m_collections__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"sort", b"(Ljava/util/List;)V", true,
)

///|
/// Sorts the specified list into ascending order, according to the `Comparable natural ordering` of its elements.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>(Ljava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#sort(java.util.List)>
pub fn[W : IsList] Collections::sort(list : W) -> Unit {
  m_collections__sort.invoke_static_void_obj(list.as_list().as_jobject())
}

///|
let m_collections__sort_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"sort", b"(Ljava/util/List;Ljava/util/Comparator;)V",
  true,
)

///|
/// Sorts the specified list according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<TT;>;Ljava/util/Comparator<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#sort(java.util.List,%20java.util.Comparator)>
pub fn[T0 : IsList, T1 : IsComparator] Collections::sort_comparator(
  list : T0,
  c : T1?,
) -> Unit {
  let args = m_collections__sort_comparator.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(1, held1)
  m_collections__sort_comparator.invoke_static_void(args)
  m_collections__sort_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_collections__swap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"swap", b"(Ljava/util/List;II)V", true,
)

///|
/// Swaps the elements at the specified positions in the specified list.
/// signature: (Ljava/util/List<*>;II)V
/// Docs: <https://developer.android.com/reference/java/util/Collections#swap(java.util.List,%20int,%20int)>
pub fn[T : IsList] Collections::swap(list : T, i : Int32, j : Int32) -> Unit {
  let args = m_collections__swap.borrow_args(3)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, i)
  args.set_i32(2, j)
  m_collections__swap.invoke_static_void(args)
  m_collections__swap.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_collections__synchronized_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedCollection", b"(Ljava/util/Collection;)Ljava/util/Collection;",
  true,
)

///|
/// Returns a synchronized (thread-safe) collection backed by the specified collection.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<TT;>;)Ljava/util/Collection<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedCollection(java.util.Collection)>
pub fn[T] Collections::synchronized_collection(
  c : Collection[T],
) -> Collection[T] {
  let value = m_collections__synchronized_collection.invoke_static_obj_obj(
    c.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedList", b"(Ljava/util/List;)Ljava/util/List;",
  true,
)

///|
/// Returns a synchronized (thread-safe) list backed by the specified list.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<TT;>;)Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedList(java.util.List)>
pub fn[T] Collections::synchronized_list(list : List[T]) -> List[T] {
  let value = m_collections__synchronized_list.invoke_static_obj_obj(
    list.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedMap", b"(Ljava/util/Map;)Ljava/util/Map;",
  true,
)

///|
/// Returns a synchronized (thread-safe) map backed by the specified map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Map<TK;TV;>;)Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedMap(java.util.Map)>
pub fn[K, V] Collections::synchronized_map(m : Map[K, V]) -> Map[K, V] {
  let value = m_collections__synchronized_map.invoke_static_obj_obj(
    m.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_navigable_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedNavigableMap", b"(Ljava/util/NavigableMap;)Ljava/util/NavigableMap;",
  true,
)

///|
/// Returns a synchronized (thread-safe) navigable map backed by the specified navigable map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/NavigableMap<TK;TV;>;)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedNavigableMap(java.util.NavigableMap)>
pub fn[K, V] Collections::synchronized_navigable_map(
  m : NavigableMap[K, V],
) -> NavigableMap[K, V] {
  let value = m_collections__synchronized_navigable_map.invoke_static_obj_obj(
    m.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_navigable_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedNavigableSet", b"(Ljava/util/NavigableSet;)Ljava/util/NavigableSet;",
  true,
)

///|
/// Returns a synchronized (thread-safe) navigable set backed by the specified navigable set.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/NavigableSet<TT;>;)Ljava/util/NavigableSet<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedNavigableSet(java.util.NavigableSet)>
pub fn[T] Collections::synchronized_navigable_set(
  s : NavigableSet[T],
) -> NavigableSet[T] {
  let value = m_collections__synchronized_navigable_set.invoke_static_obj_obj(
    s.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedSet", b"(Ljava/util/Set;)Ljava/util/Set;",
  true,
)

///|
/// Returns a synchronized (thread-safe) set backed by the specified set.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Set<TT;>;)Ljava/util/Set<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedSet(java.util.Set)>
pub fn[T] Collections::synchronized_set(s : Set[T]) -> Set[T] {
  let value = m_collections__synchronized_set.invoke_static_obj_obj(
    s.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_sorted_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedSortedMap", b"(Ljava/util/SortedMap;)Ljava/util/SortedMap;",
  true,
)

///|
/// Returns a synchronized (thread-safe) sorted map backed by the specified sorted map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/SortedMap<TK;TV;>;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedSortedMap(java.util.SortedMap)>
pub fn[K, V] Collections::synchronized_sorted_map(
  m : SortedMap[K, V],
) -> SortedMap[K, V] {
  let value = m_collections__synchronized_sorted_map.invoke_static_obj_obj(
    m.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_collections__synchronized_sorted_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"synchronizedSortedSet", b"(Ljava/util/SortedSet;)Ljava/util/SortedSet;",
  true,
)

///|
/// Returns a synchronized (thread-safe) sorted set backed by the specified sorted set.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/SortedSet<TT;>;)Ljava/util/SortedSet<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#synchronizedSortedSet(java.util.SortedSet)>
pub fn[T] Collections::synchronized_sorted_set(
  s : SortedSet[T],
) -> SortedSet[T] {
  let value = m_collections__synchronized_sorted_set.invoke_static_obj_obj(
    s.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedSet::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableCollection", b"(Ljava/util/Collection;)Ljava/util/Collection;",
  true,
)

///|
/// Returns an unmodifiable view of the specified collection.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<+TT;>;)Ljava/util/Collection<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableCollection(java.util.Collection)>
pub fn[W : IsCollection] Collections::unmodifiable_collection(
  c : W,
) -> Collection[@JniRuntime.JObject] {
  let value = m_collections__unmodifiable_collection.invoke_static_obj_obj(
    c.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Collection::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableList", b"(Ljava/util/List;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable view of the specified list.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<+TT;>;)Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableList(java.util.List)>
pub fn[W : IsList] Collections::unmodifiable_list(
  list : W,
) -> List[@JniRuntime.JObject] {
  let value = m_collections__unmodifiable_list.invoke_static_obj_obj(
    list.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableMap", b"(Ljava/util/Map;)Ljava/util/Map;",
  true,
)

///|
/// Returns an unmodifiable view of the specified map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Map<+TK;+TV;>;)Ljava/util/Map<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableMap(java.util.Map)>
pub fn[T : IsMap] Collections::unmodifiable_map(
  m : T,
) -> Map[@JniRuntime.JObject, @JniRuntime.JObject] {
  let value = m_collections__unmodifiable_map.invoke_static_obj_obj(
    m.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_navigable_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableNavigableMap", b"(Ljava/util/NavigableMap;)Ljava/util/NavigableMap;",
  true,
)

///|
/// Returns an unmodifiable view of the specified navigable map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/NavigableMap<TK;+TV;>;)Ljava/util/NavigableMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableNavigableMap(java.util.NavigableMap)>
pub fn[T : IsNavigableMap] Collections::unmodifiable_navigable_map(
  m : T,
) -> NavigableMap[@JniRuntime.JObject, @JniRuntime.JObject] {
  let value = m_collections__unmodifiable_navigable_map.invoke_static_obj_obj(
    m.as_navigable_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableMap::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_navigable_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableNavigableSet", b"(Ljava/util/NavigableSet;)Ljava/util/NavigableSet;",
  true,
)

///|
/// Returns an unmodifiable view of the specified navigable set.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/NavigableSet<TT;>;)Ljava/util/NavigableSet<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableNavigableSet(java.util.NavigableSet)>
pub fn[T] Collections::unmodifiable_navigable_set(
  s : NavigableSet[T],
) -> NavigableSet[T] {
  let value = m_collections__unmodifiable_navigable_set.invoke_static_obj_obj(
    s.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigableSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigableSet::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_sequenced_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableSequencedCollection", b"(Ljava/util/SequencedCollection;)Ljava/util/SequencedCollection;",
  true,
)

///|
/// Returns an unmodifiable view of the specified `SequencedCollection`.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/SequencedCollection<+TT;>;)Ljava/util/SequencedCollection<TT;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableSequencedCollection(java.util.SequencedCollection)>
pub fn[W : IsSequencedCollection] Collections::unmodifiable_sequenced_collection(
  c : W,
) -> SequencedCollection[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_collections__unmodifiable_sequenced_collection.invoke_static_obj_obj(
    c.as_sequenced_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SequencedCollection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SequencedCollection::from_jobject(obj)
  }
}

///|
pub fn Collections::unmodifiable_sequenced_collection_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_collections__unmodifiable_sequenced_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableSequencedMap", b"(Ljava/util/SequencedMap;)Ljava/util/SequencedMap;",
  true,
)

///|
/// Returns an unmodifiable view of the specified `SequencedMap`.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/SequencedMap<+TK;+TV;>;)Ljava/util/SequencedMap<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableSequencedMap(java.util.SequencedMap)>
pub fn[T : IsSequencedMap] Collections::unmodifiable_sequenced_map(
  m : T,
) -> SequencedMap[@JniRuntime.JObject, @JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_collections__unmodifiable_sequenced_map.invoke_static_obj_obj(
    m.as_sequenced_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SequencedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SequencedMap::from_jobject(obj)
  }
}

///|
pub fn Collections::unmodifiable_sequenced_map_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_collections__unmodifiable_sequenced_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableSequencedSet", b"(Ljava/util/SequencedSet;)Ljava/util/SequencedSet;",
  true,
)

///|
/// Returns an unmodifiable view of the specified `SequencedSet`.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/SequencedSet<+TT;>;)Ljava/util/SequencedSet<TT;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableSequencedSet(java.util.SequencedSet)>
pub fn[W : IsSequencedSet] Collections::unmodifiable_sequenced_set(
  s : W,
) -> SequencedSet[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_collections__unmodifiable_sequenced_set.invoke_static_obj_obj(
    s.as_sequenced_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SequencedSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SequencedSet::from_jobject(obj)
  }
}

///|
pub fn Collections::unmodifiable_sequenced_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_collections__unmodifiable_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableSet", b"(Ljava/util/Set;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable view of the specified set.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Set<+TT;>;)Ljava/util/Set<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableSet(java.util.Set)>
pub fn[W : IsSet] Collections::unmodifiable_set(
  s : W,
) -> Set[@JniRuntime.JObject] {
  let value = m_collections__unmodifiable_set.invoke_static_obj_obj(
    s.as_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_sorted_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableSortedMap", b"(Ljava/util/SortedMap;)Ljava/util/SortedMap;",
  true,
)

///|
/// Returns an unmodifiable view of the specified sorted map.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/SortedMap<TK;+TV;>;)Ljava/util/SortedMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableSortedMap(java.util.SortedMap)>
pub fn[T : IsSortedMap] Collections::unmodifiable_sorted_map(
  m : T,
) -> SortedMap[@JniRuntime.JObject, @JniRuntime.JObject] {
  let value = m_collections__unmodifiable_sorted_map.invoke_static_obj_obj(
    m.as_sorted_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedMap::from_jobject(obj)
  }
}

///|
let m_collections__unmodifiable_sorted_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collections", b"unmodifiableSortedSet", b"(Ljava/util/SortedSet;)Ljava/util/SortedSet;",
  true,
)

///|
/// Returns an unmodifiable view of the specified sorted set.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/SortedSet<TT;>;)Ljava/util/SortedSet<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Collections#unmodifiableSortedSet(java.util.SortedSet)>
pub fn[T] Collections::unmodifiable_sorted_set(
  s : SortedSet[T],
) -> SortedSet[T] {
  let value = m_collections__unmodifiable_sorted_set.invoke_static_obj_obj(
    s.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SortedSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SortedSet::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Collections::cast(obj : T) -> Collections? {
  @JniRuntime.cast(obj.as_jobject())
}
