///|
/// A `Set` that further provides a total ordering on its elements.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Set<TE;>;Ljava/util/SequencedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet>
/// java: java.util.SortedSet
pub struct SortedSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for SortedSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for SortedSet[E] with fn from_jobject(obj) {
  SortedSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for SortedSet[E] with fn static_class_name() {
  Some(b"java/util/SortedSet")
}

///|
pub impl[E] Eq for SortedSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for SortedSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for SortedSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SortedSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SortedSet with Eq::{equal, not_equal}

///|
pub extend SortedSet with Hash::{hash_combine, hash}

///|
pub extend SortedSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for SortedSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("SortedSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SortedSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsSortedSet {
  fn as_sorted_set(Self) -> SortedSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsSortedSet for SortedSet[E] with fn as_sorted_set(self) {
  SortedSet::from_jobject(self.0)
}

///|
pub extend SortedSet with IsSortedSet::{as_sorted_set}

///|
pub impl[E] @JavaLang.IsIterable for SortedSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend SortedSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for SortedSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SortedSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for SortedSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend SortedSet with IsCollection::{as_collection}

///|
pub impl[E] IsSequencedCollection for SortedSet[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend SortedSet with IsSequencedCollection::{as_sequenced_collection}

///|
pub impl[E] IsSequencedSet for SortedSet[E] with fn as_sequenced_set(self) {
  SequencedSet::from_jobject(self.0)
}

///|
pub extend SortedSet with IsSequencedSet::{as_sequenced_set}

///|
pub impl[E] IsSet for SortedSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend SortedSet with IsSet::{as_set}

///|
let m_sorted_set__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SortedSet::add_first(
  self : SortedSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sorted_set__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn SortedSet::add_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SortedSet::add_last(
  self : SortedSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sorted_set__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn SortedSet::add_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"comparator", b"()Ljava/util/Comparator;", false,
)

///|
/// Returns the comparator used to order the elements in this set, or `null` if this set uses the `Comparable` natural ordering} of its elements.
/// signature: ()Ljava/util/Comparator<-TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#comparator()>
pub fn[E] SortedSet::comparator(
  self : SortedSet[E],
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_sorted_set__comparator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_sorted_set__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"first", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the first (lowest) element currently in this set.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#first()>
pub fn[E : @JniRuntime.JavaObject] SortedSet::first(self : SortedSet[E]) -> E? {
  let value = m_sorted_set__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_sorted_set__get_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#getFirst()>
pub fn[E : @JniRuntime.JavaObject] SortedSet::get_first(
  self : SortedSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_set__get_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SortedSet::get_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__get_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#getLast()>
pub fn[E : @JniRuntime.JavaObject] SortedSet::get_last(
  self : SortedSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_set__get_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SortedSet::get_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__head_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"headSet", b"(Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// Returns a view of the portion of this set whose elements are strictly less than `toElement`.
/// signature: (TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#headSet(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SortedSet::head_set(
  self : SortedSet[E],
  to_element : E,
) -> SortedSet[E]? {
  let value = m_sorted_set__head_set.invoke_obj_obj(
    self.0,
    to_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
let m_sorted_set__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"last", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the last (highest) element currently in this set.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#last()>
pub fn[E : @JniRuntime.JavaObject] SortedSet::last(self : SortedSet[E]) -> E? {
  let value = m_sorted_set__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_sorted_set__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] SortedSet::remove_first(
  self : SortedSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_set__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SortedSet::remove_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#removeLast()>
pub fn[E : @JniRuntime.JavaObject] SortedSet::remove_last(
  self : SortedSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_set__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SortedSet::remove_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"reversed", b"()Ljava/util/SortedSet;", false,
)

///|
/// signature: ()Ljava/util/SortedSet<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#reversed()>
pub fn[E] SortedSet::reversed(
  self : SortedSet[E],
) -> SortedSet[E]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sorted_set__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
pub fn SortedSet::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sorted_set__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a `Spliterator` over the elements in this sorted set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#spliterator()>
pub fn[E] SortedSet::spliterator(self : SortedSet[E]) -> Spliterator[E]? {
  let value = m_sorted_set__spliterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_sorted_set__sub_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"subSet", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// Returns a view of the portion of this set whose elements range from `fromElement`, inclusive, to `toElement`, exclusive.
/// signature: (TE;TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#subSet(java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SortedSet::sub_set(
  self : SortedSet[E],
  from_element : E,
  to_element : E,
) -> SortedSet[E]? {
  let value = m_sorted_set__sub_set.invoke_obj_obj_obj(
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
let m_sorted_set__tail_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SortedSet", b"tailSet", b"(Ljava/lang/Object;)Ljava/util/SortedSet;",
  false,
)

///|
/// Returns a view of the portion of this set whose elements are greater than or equal to `fromElement`.
/// signature: (TE;)Ljava/util/SortedSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/SortedSet#tailSet(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SortedSet::tail_set(
  self : SortedSet[E],
  from_element : E,
) -> SortedSet[E]? {
  let value = m_sorted_set__tail_set.invoke_obj_obj(
    self.0,
    from_element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SortedSet::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] SortedSet::cast(obj : T) -> SortedSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/Set#size()>
pub fn[E] SortedSet::size(self : SortedSet[E]) -> Int32 {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Set#isEmpty()>
pub fn[E] SortedSet::is_empty(self : SortedSet[E]) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Set#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SortedSet::contains(
  self : SortedSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an iterator over the elements in this set.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Set#iterator()>
pub fn[E] SortedSet::iterator(self : SortedSet[E]) -> Iterator[E] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.iterator()
}

///|
/// Returns an array containing all of the elements in this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray()>
pub fn[E] SortedSet::to_array(
  self : SortedSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray(java.lang.Object[])>
pub fn[E] SortedSet::to_array_array_object(
  self : SortedSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Adds the specified element to this set if it is not already present (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SortedSet::add(
  self : SortedSet[E],
  e : E,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes the specified element from this set if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SortedSet::remove(
  self : SortedSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] SortedSet::contains_all(
  self : SortedSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] SortedSet::add_all(
  self : SortedSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] SortedSet::retain_all(
  self : SortedSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] SortedSet::remove_all(
  self : SortedSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Removes all of the elements from this set (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#clear()>
pub fn[E] SortedSet::clear(self : SortedSet[E]) -> Unit {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/Set#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SortedSet::equals(
  self : SortedSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#hashCode()>
pub fn[E] SortedSet::hash_code(self : SortedSet[E]) -> Int32 {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] SortedSet::to_array_int_function(
  self : SortedSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] SortedSet::remove_if(
  self : SortedSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] SortedSet::stream(self : SortedSet[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] SortedSet::parallel_stream(
  self : SortedSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] SortedSet::for_each(
  self : SortedSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] SortedSet::iter(
  self : SortedSet[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
