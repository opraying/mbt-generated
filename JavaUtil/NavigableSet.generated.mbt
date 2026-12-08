///|
/// A `SortedSet` extended with navigation methods reporting closest matches for given search targets.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet>
/// java: java.util.NavigableSet
pub struct NavigableSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for NavigableSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for NavigableSet[E] with fn from_jobject(obj) {
  NavigableSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for NavigableSet[E] with fn static_class_name() {
  Some(b"java/util/NavigableSet")
}

///|
pub impl[E] Eq for NavigableSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for NavigableSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for NavigableSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigableSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigableSet with Eq::{equal, not_equal}

///|
pub extend NavigableSet with Hash::{hash_combine, hash}

///|
pub extend NavigableSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for NavigableSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("NavigableSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NavigableSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigableSet {
  fn as_navigable_set(Self) -> NavigableSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsNavigableSet for NavigableSet[E] with fn as_navigable_set(self) {
  NavigableSet::from_jobject(self.0)
}

///|
pub extend NavigableSet with IsNavigableSet::{as_navigable_set}

///|
pub impl[E] @JavaLang.IsIterable for NavigableSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend NavigableSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for NavigableSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigableSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for NavigableSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend NavigableSet with IsCollection::{as_collection}

///|
pub impl[E] IsSequencedCollection for NavigableSet[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend NavigableSet with IsSequencedCollection::{as_sequenced_collection}

///|
pub impl[E] IsSequencedSet for NavigableSet[E] with fn as_sequenced_set(self) {
  SequencedSet::from_jobject(self.0)
}

///|
pub extend NavigableSet with IsSequencedSet::{as_sequenced_set}

///|
pub impl[E] IsSet for NavigableSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend NavigableSet with IsSet::{as_set}

///|
pub impl[E] IsSortedSet for NavigableSet[E] with fn as_sorted_set(self) {
  SortedSet::from_jobject(self.0)
}

///|
pub extend NavigableSet with IsSortedSet::{as_sorted_set}

///|
let m_navigable_set__ceiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"ceiling", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the least element in this set greater than or equal to the given element, or `null` if there is no such element.
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#ceiling(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::ceiling(
  self : NavigableSet[E],
  e : E,
) -> E? {
  let value = m_navigable_set__ceiling.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_navigable_set__descending_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"descendingIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this set, in descending order.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#descendingIterator()>
pub fn[E] NavigableSet::descending_iterator(
  self : NavigableSet[E],
) -> Iterator[E]? {
  let value = m_navigable_set__descending_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_navigable_set__descending_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"descendingSet", b"()Ljava/util/NavigableSet;", false,
)

///|
/// Returns a reverse order view of the elements contained in this set.
/// signature: ()Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#descendingSet()>
pub fn[E] NavigableSet::descending_set(
  self : NavigableSet[E],
) -> NavigableSet[E]? {
  let value = m_navigable_set__descending_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
let m_navigable_set__floor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"floor", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the greatest element in this set less than or equal to the given element, or `null` if there is no such element.
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#floor(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::floor(
  self : NavigableSet[E],
  e : E,
) -> E? {
  let value = m_navigable_set__floor.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_navigable_set__head_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"headSet", b"(Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// Equivalent to `headSet(toElement, false)`.
/// signature: (TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#headSet(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::head_set(
  self : NavigableSet[E],
  to_element : E,
) -> SortedSet[E]? {
  let value = m_navigable_set__head_set.invoke_obj_obj(
    self.0,
    to_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
let m_navigable_set__head_set_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"headSet", b"(Ljava/lang/Object;Z)Ljava/util/NavigableSet;",
  false,
)

///|
/// Returns a view of the portion of this set whose elements are less than (or equal to, if `inclusive` is true) `toElement`.
/// signature: (TE;Z)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#headSet(java.lang.Object,%20boolean)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::head_set_bool(
  self : NavigableSet[E],
  to_element : E,
  inclusive : Bool,
) -> NavigableSet[E]? {
  let args = m_navigable_set__head_set_bool.borrow_args(2)
  let held0 = to_element.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_navigable_set__head_set_bool.invoke_obj(self.0, args)
  m_navigable_set__head_set_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
let m_navigable_set__higher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"higher", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the least element in this set strictly greater than the given element, or `null` if there is no such element.
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#higher(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::higher(
  self : NavigableSet[E],
  e : E,
) -> E? {
  let value = m_navigable_set__higher.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_navigable_set__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this set, in ascending order.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#iterator()>
pub fn[E] NavigableSet::iterator(self : NavigableSet[E]) -> Iterator[E]? {
  let value = m_navigable_set__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_navigable_set__lower : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"lower", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the greatest element in this set strictly less than the given element, or `null` if there is no such element.
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#lower(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::lower(
  self : NavigableSet[E],
  e : E,
) -> E? {
  let value = m_navigable_set__lower.invoke_obj_obj(self.0, e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_navigable_set__poll_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"pollFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the first (lowest) element, or returns `null` if this set is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#pollFirst()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::poll_first(
  self : NavigableSet[E],
) -> E? {
  let value = m_navigable_set__poll_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_navigable_set__poll_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"pollLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the last (highest) element, or returns `null` if this set is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#pollLast()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::poll_last(
  self : NavigableSet[E],
) -> E? {
  let value = m_navigable_set__poll_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_navigable_set__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::remove_first(
  self : NavigableSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_navigable_set__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn NavigableSet::remove_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_navigable_set__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#removeLast()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::remove_last(
  self : NavigableSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_navigable_set__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn NavigableSet::remove_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_navigable_set__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"reversed", b"()Ljava/util/NavigableSet;", false,
)

///|
/// This method is equivalent to `#descendingSet descendingSet`.
/// signature: ()Ljava/util/NavigableSet<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#reversed()>
pub fn[E] NavigableSet::reversed(
  self : NavigableSet[E],
) -> NavigableSet[E]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_navigable_set__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
pub fn NavigableSet::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_navigable_set__sub_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"subSet", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// Equivalent to `subSet(fromElement, true, toElement, false)`.
/// signature: (TE;TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#subSet(java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::sub_set(
  self : NavigableSet[E],
  from_element : E,
  to_element : E,
) -> SortedSet[E]? {
  let value = m_navigable_set__sub_set.invoke_obj_obj_obj(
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
let m_navigable_set__sub_set_bool_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"subSet", b"(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;",
  false,
)

///|
/// Returns a view of the portion of this set whose elements range from `fromElement` to `toElement`.
/// signature: (TE;ZTE;Z)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#subSet(java.lang.Object,%20boolean,%20java.lang.Object,%20boolean)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::sub_set_bool_object_bool(
  self : NavigableSet[E],
  from_element : E,
  from_inclusive : Bool,
  to_element : E,
  to_inclusive : Bool,
) -> NavigableSet[E]? {
  let args = m_navigable_set__sub_set_bool_object_bool.borrow_args(4)
  let held0 = from_element.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, from_inclusive)
  let held2 = to_element.as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, to_inclusive)
  let value = m_navigable_set__sub_set_bool_object_bool.invoke_obj(self.0, args)
  m_navigable_set__sub_set_bool_object_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
let m_navigable_set__tail_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"tailSet", b"(Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// Equivalent to `tailSet(fromElement, true)`.
/// signature: (TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#tailSet(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::tail_set(
  self : NavigableSet[E],
  from_element : E,
) -> SortedSet[E]? {
  let value = m_navigable_set__tail_set.invoke_obj_obj(
    self.0,
    from_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
let m_navigable_set__tail_set_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NavigableSet", b"tailSet", b"(Ljava/lang/Object;Z)Ljava/util/NavigableSet;",
  false,
)

///|
/// Returns a view of the portion of this set whose elements are greater than (or equal to, if `inclusive` is true) `fromElement`.
/// signature: (TE;Z)Ljava/util/NavigableSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/NavigableSet#tailSet(java.lang.Object,%20boolean)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::tail_set_bool(
  self : NavigableSet[E],
  from_element : E,
  inclusive : Bool,
) -> NavigableSet[E]? {
  let args = m_navigable_set__tail_set_bool.borrow_args(2)
  let held0 = from_element.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, inclusive)
  let value = m_navigable_set__tail_set_bool.invoke_obj(self.0, args)
  m_navigable_set__tail_set_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NavigableSet::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] NavigableSet::cast(
  obj : T,
) -> NavigableSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the comparator used to order the elements in this set, or `null` if this set uses the `Comparable` natural ordering} of its elements.
/// signature: ()Ljava/util/Comparator<-TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#comparator()>
pub fn[E] NavigableSet::comparator(
  self : NavigableSet[E],
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.comparator()
}

///|
/// Returns the first (lowest) element currently in this set.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#first()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::first(
  self : NavigableSet[E],
) -> E? {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.first()
}

///|
/// Returns the last (highest) element currently in this set.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#last()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::last(
  self : NavigableSet[E],
) -> E? {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.last()
}

///|
/// Creates a `Spliterator` over the elements in this sorted set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#spliterator()>
pub fn[E] NavigableSet::spliterator(self : NavigableSet[E]) -> Spliterator[E]? {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::add_first(
  self : NavigableSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.add_first(e)
}

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::add_last(
  self : NavigableSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.add_last(e)
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#getFirst()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::get_first(
  self : NavigableSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.get_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#getLast()>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::get_last(
  self : NavigableSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SortedSet[E] = SortedSet::from_jobject(self.0)
  super_.get_last()
}

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/Set#size()>
pub fn[E] NavigableSet::size(self : NavigableSet[E]) -> Int32 {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Set#isEmpty()>
pub fn[E] NavigableSet::is_empty(self : NavigableSet[E]) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Set#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] NavigableSet::contains(
  self : NavigableSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an array containing all of the elements in this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray()>
pub fn[E] NavigableSet::to_array(
  self : NavigableSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray(java.lang.Object[])>
pub fn[E] NavigableSet::to_array_array_object(
  self : NavigableSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Adds the specified element to this set if it is not already present (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] NavigableSet::add(
  self : NavigableSet[E],
  e : E,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes the specified element from this set if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] NavigableSet::remove(
  self : NavigableSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] NavigableSet::contains_all(
  self : NavigableSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] NavigableSet::add_all(
  self : NavigableSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] NavigableSet::retain_all(
  self : NavigableSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] NavigableSet::remove_all(
  self : NavigableSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Removes all of the elements from this set (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#clear()>
pub fn[E] NavigableSet::clear(self : NavigableSet[E]) -> Unit {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/Set#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] NavigableSet::equals(
  self : NavigableSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#hashCode()>
pub fn[E] NavigableSet::hash_code(self : NavigableSet[E]) -> Int32 {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] NavigableSet::to_array_int_function(
  self : NavigableSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] NavigableSet::remove_if(
  self : NavigableSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] NavigableSet::stream(
  self : NavigableSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] NavigableSet::parallel_stream(
  self : NavigableSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] NavigableSet::for_each(
  self : NavigableSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] NavigableSet::iter(
  self : NavigableSet[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
