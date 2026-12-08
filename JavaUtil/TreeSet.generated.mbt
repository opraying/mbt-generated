///|
/// A `NavigableSet` implementation based on a `TreeMap`.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractSet<TE;>;Ljava/util/NavigableSet<TE;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet>
/// java: java.util.TreeSet
pub struct TreeSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for TreeSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for TreeSet[E] with fn from_jobject(obj) {
  TreeSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for TreeSet[E] with fn static_class_name() {
  Some(b"java/util/TreeSet")
}

///|
pub impl[E] Eq for TreeSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for TreeSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for TreeSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TreeSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TreeSet with Eq::{equal, not_equal}

///|
pub extend TreeSet with Hash::{hash_combine, hash}

///|
pub extend TreeSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for TreeSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("TreeSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TreeSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsTreeSet {
  fn as_tree_set(Self) -> TreeSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsTreeSet for TreeSet[E] with fn as_tree_set(self) {
  TreeSet::from_jobject(self.0)
}

///|
pub extend TreeSet with IsTreeSet::{as_tree_set}

///|
pub impl[E] @JavaIo.IsSerializable for TreeSet[E] with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TreeSet with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for TreeSet[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend TreeSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for TreeSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend TreeSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for TreeSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TreeSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for TreeSet[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend TreeSet with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractSet for TreeSet[E] with fn as_abstract_set(self) {
  AbstractSet::from_jobject(self.0)
}

///|
pub extend TreeSet with IsAbstractSet::{as_abstract_set}

///|
pub impl[E] IsCollection for TreeSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend TreeSet with IsCollection::{as_collection}

///|
pub impl[E] IsNavigableSet for TreeSet[E] with fn as_navigable_set(self) {
  NavigableSet::from_jobject(self.0)
}

///|
pub extend TreeSet with IsNavigableSet::{as_navigable_set}

///|
pub impl[E] IsSequencedCollection for TreeSet[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend TreeSet with IsSequencedCollection::{as_sequenced_collection}

///|
pub impl[E] IsSequencedSet for TreeSet[E] with fn as_sequenced_set(self) {
  SequencedSet::from_jobject(self.0)
}

///|
pub extend TreeSet with IsSequencedSet::{as_sequenced_set}

///|
pub impl[E] IsSet for TreeSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend TreeSet with IsSet::{as_set}

///|
pub impl[E] IsSortedSet for TreeSet[E] with fn as_sorted_set(self) {
  SortedSet::from_jobject(self.0)
}

///|
pub extend TreeSet with IsSortedSet::{as_sorted_set}

///|
let m_tree_set__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Adds the specified element to this set if it is not already present.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::add(
  self : TreeSet[E],
  e : E,
) -> Bool {
  let value = m_tree_set__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_tree_set__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Adds all of the elements in the specified collection to this set.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] TreeSet::add_all(self : TreeSet[E], c : T) -> Bool {
  let value = m_tree_set__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_tree_set__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::add_first(
  self : TreeSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_tree_set__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn TreeSet::add_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_tree_set__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::add_last(
  self : TreeSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_tree_set__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn TreeSet::add_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_tree_set__ceiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"ceiling", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#ceiling(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::ceiling(
  self : TreeSet[E],
  e : E,
) -> E? {
  let value = m_tree_set__ceiling.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this set.
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#clear()>
pub fn[E] TreeSet::clear(self : TreeSet[E]) -> Unit {
  m_tree_set__clear.invoke_void_0(self.0)
}

///|
let m_tree_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a shallow copy of this `TreeSet` instance.
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#clone()>
pub fn[E] TreeSet::clone(self : TreeSet[E]) -> @JavaLang.Object? {
  let value = m_tree_set__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_tree_set__comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"comparator", b"()Ljava/util/Comparator;", false,
)

///|
/// signature: ()Ljava/util/Comparator<-TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#comparator()>
pub fn[E] TreeSet::comparator(
  self : TreeSet[E],
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_tree_set__comparator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_tree_set__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] TreeSet::contains(
  self : TreeSet[E],
  o : T,
) -> Bool {
  let value = m_tree_set__contains.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_tree_set__descending_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"descendingIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this set in descending order.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#descendingIterator()>
pub fn[E] TreeSet::descending_iterator(self : TreeSet[E]) -> Iterator[E]? {
  let value = m_tree_set__descending_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_tree_set__descending_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"descendingSet", b"()Ljava/util/NavigableSet;", false,
)

///|
/// signature: ()Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#descendingSet()>
pub fn[E] TreeSet::descending_set(self : TreeSet[E]) -> NavigableSet[E]? {
  let value = m_tree_set__descending_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
let m_tree_set__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"first", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#first()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::first(self : TreeSet[E]) -> E? {
  let value = m_tree_set__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__floor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"floor", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#floor(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::floor(
  self : TreeSet[E],
  e : E,
) -> E? {
  let value = m_tree_set__floor.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__head_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"headSet", b"(Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// signature: (TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#headSet(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::head_set(
  self : TreeSet[E],
  to_element : E,
) -> SortedSet[E]? {
  let value = m_tree_set__head_set.invoke_obj_obj(
    self.0,
    to_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
let m_tree_set__head_set_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"headSet", b"(Ljava/lang/Object;Z)Ljava/util/NavigableSet;",
  false,
)

///|
/// signature: (TE;Z)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#headSet(java.lang.Object,%20boolean)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::head_set_bool(
  self : TreeSet[E],
  to_element : E,
  inclusive : Bool,
) -> NavigableSet[E]? {
  let args = m_tree_set__head_set_bool.borrow_args(2)
  let held0 = to_element.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_tree_set__head_set_bool.invoke_obj(self.0, args)
  m_tree_set__head_set_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
let m_tree_set__higher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"higher", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#higher(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::higher(
  self : TreeSet[E],
  e : E,
) -> E? {
  let value = m_tree_set__higher.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#isEmpty()>
pub fn[E] TreeSet::is_empty(self : TreeSet[E]) -> Bool {
  let value = m_tree_set__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_tree_set__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this set in ascending order.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#iterator()>
pub fn[E] TreeSet::iterator(self : TreeSet[E]) -> Iterator[E]? {
  let value = m_tree_set__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_tree_set__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"last", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#last()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::last(self : TreeSet[E]) -> E? {
  let value = m_tree_set__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__lower : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"lower", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#lower(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::lower(
  self : TreeSet[E],
  e : E,
) -> E? {
  let value = m_tree_set__lower.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty tree set, sorted according to the natural ordering of its elements.
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#TreeSet()>
pub fn[E] TreeSet::new() -> TreeSet[E] {
  let made = m_tree_set__new.invoke_new_0()
  match made {
    Some(obj) => TreeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tree_set__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a new tree set containing the elements in the specified collection, sorted according to the natural ordering of its elements.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#TreeSet(java.util.Collection)>
pub fn[E, T : IsCollection] TreeSet::new_collection(c : T) -> TreeSet[E] {
  let made = m_tree_set__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => TreeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tree_set__new_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"<init>", b"(Ljava/util/Comparator;)V", false,
)

///|
/// Constructs a new, empty tree set, sorted according to the specified comparator.
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#TreeSet(java.util.Comparator)>
pub fn[E, T : IsComparator] TreeSet::new_comparator(
  comparator : T,
) -> TreeSet[E] {
  let made = m_tree_set__new_comparator.invoke_new_obj(
    comparator.as_comparator().as_jobject(),
  )
  match made {
    Some(obj) => TreeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tree_set__new_sorted_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"<init>", b"(Ljava/util/SortedSet;)V", false,
)

///|
/// Constructs a new tree set containing the same elements and using the same ordering as the specified sorted set.
/// signature: (Ljava/util/SortedSet<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#TreeSet(java.util.SortedSet)>
pub fn[E, T : IsSortedSet] TreeSet::new_sorted_set(s : T) -> TreeSet[E] {
  let made = m_tree_set__new_sorted_set.invoke_new_obj(
    s.as_sorted_set().as_jobject(),
  )
  match made {
    Some(obj) => TreeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tree_set__poll_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"pollFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#pollFirst()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::poll_first(self : TreeSet[E]) -> E? {
  let value = m_tree_set__poll_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__poll_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"pollLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#pollLast()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::poll_last(self : TreeSet[E]) -> E? {
  let value = m_tree_set__poll_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_tree_set__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the specified element from this set if it is present.
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] TreeSet::remove(
  self : TreeSet[E],
  o : T,
) -> Bool {
  let value = m_tree_set__remove.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_tree_set__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#size()>
pub fn[E] TreeSet::size(self : TreeSet[E]) -> Int32 {
  let value = m_tree_set__size.invoke_i32_0(self.0)
  value
}

///|
let m_tree_set__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#spliterator()>
pub fn[E] TreeSet::spliterator(self : TreeSet[E]) -> Spliterator[E]? {
  let value = m_tree_set__spliterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_tree_set__sub_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"subSet", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// signature: (TE;TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#subSet(java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::sub_set(
  self : TreeSet[E],
  from_element : E,
  to_element : E,
) -> SortedSet[E]? {
  let value = m_tree_set__sub_set.invoke_obj_obj_obj(
    self.0,
    from_element.as_jobject(),
    to_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
let m_tree_set__sub_set_bool_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"subSet", b"(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;",
  false,
)

///|
/// signature: (TE;ZTE;Z)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#subSet(java.lang.Object,%20boolean,%20java.lang.Object,%20boolean)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::sub_set_bool_object_bool(
  self : TreeSet[E],
  from_element : E,
  from_inclusive : Bool,
  to_element : E,
  to_inclusive : Bool,
) -> NavigableSet[E]? {
  let args = m_tree_set__sub_set_bool_object_bool.borrow_args(4)
  let held0 = from_element.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, from_inclusive)
  let held2 = to_element.as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, to_inclusive)
  let value = m_tree_set__sub_set_bool_object_bool.invoke_obj(self.0, args)
  m_tree_set__sub_set_bool_object_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
let m_tree_set__tail_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"tailSet", b"(Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// signature: (TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#tailSet(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::tail_set(
  self : TreeSet[E],
  from_element : E,
) -> SortedSet[E]? {
  let value = m_tree_set__tail_set.invoke_obj_obj(
    self.0,
    from_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
let m_tree_set__tail_set_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TreeSet", b"tailSet", b"(Ljava/lang/Object;Z)Ljava/util/NavigableSet;",
  false,
)

///|
/// signature: (TE;Z)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/TreeSet#tailSet(java.lang.Object,%20boolean)>
pub fn[E : @JniRuntime.JavaObject] TreeSet::tail_set_bool(
  self : TreeSet[E],
  from_element : E,
  inclusive : Bool,
) -> NavigableSet[E]? {
  let args = m_tree_set__tail_set_bool.borrow_args(2)
  let held0 = from_element.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_tree_set__tail_set_bool.invoke_obj(self.0, args)
  m_tree_set__tail_set_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] TreeSet::cast(obj : T) -> TreeSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] TreeSet::equals(
  self : TreeSet[E],
  o : T?,
) -> Bool {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#hashCode()>
pub fn[E] TreeSet::hash_code(self : TreeSet[E]) -> Int32 {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] TreeSet::remove_all(
  self : TreeSet[E],
  c : T,
) -> Bool {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Returns an array containing all of the elements in this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray()>
pub fn[E] TreeSet::to_array(
  self : TreeSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray(java.lang.Object[])>
pub fn[E] TreeSet::to_array_array_object(
  self : TreeSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] TreeSet::contains_all(
  self : TreeSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] TreeSet::retain_all(
  self : TreeSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] TreeSet::to_array_int_function(
  self : TreeSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] TreeSet::remove_if(
  self : TreeSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] TreeSet::stream(self : TreeSet[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] TreeSet::parallel_stream(
  self : TreeSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] TreeSet::for_each(
  self : TreeSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] TreeSet::to_string_(self : TreeSet[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::remove_first(
  self : TreeSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : NavigableSet[E] = NavigableSet::from_jobject(self.0)
  super_.remove_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#removeLast()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::remove_last(
  self : TreeSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : NavigableSet[E] = NavigableSet::from_jobject(self.0)
  super_.remove_last()
}

///|
/// This method is equivalent to `#descendingSet descendingSet`.
/// signature: ()Ljava/util/NavigableSet<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#reversed()>
pub fn[E] TreeSet::reversed(
  self : TreeSet[E],
) -> NavigableSet[E]? raise @JniRuntime.JniError {
  let super_ : NavigableSet[E] = NavigableSet::from_jobject(self.0)
  super_.reversed()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#getFirst()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::get_first(
  self : TreeSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.get_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#getLast()>
pub fn[E : @JniRuntime.JavaObject] TreeSet::get_last(
  self : TreeSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.get_last()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] TreeSet::iter(self : TreeSet[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
