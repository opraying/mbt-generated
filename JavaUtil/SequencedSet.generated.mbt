///|
/// A collection that is both a `SequencedCollection` and a `Set`.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/SequencedCollection<TE;>;Ljava/util/Set<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedSet>
/// java: java.util.SequencedSet
pub struct SequencedSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for SequencedSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for SequencedSet[E] with fn from_jobject(obj) {
  SequencedSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for SequencedSet[E] with fn static_class_name() {
  Some(b"java/util/SequencedSet")
}

///|
pub impl[E] Eq for SequencedSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for SequencedSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for SequencedSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SequencedSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SequencedSet with Eq::{equal, not_equal}

///|
pub extend SequencedSet with Hash::{hash_combine, hash}

///|
pub extend SequencedSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for SequencedSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("SequencedSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SequencedSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsSequencedSet {
  fn as_sequenced_set(Self) -> SequencedSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsSequencedSet for SequencedSet[E] with fn as_sequenced_set(self) {
  SequencedSet::from_jobject(self.0)
}

///|
pub extend SequencedSet with IsSequencedSet::{as_sequenced_set}

///|
pub impl[E] @JavaLang.IsIterable for SequencedSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend SequencedSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for SequencedSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SequencedSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for SequencedSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend SequencedSet with IsCollection::{as_collection}

///|
pub impl[E] IsSequencedCollection for SequencedSet[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend SequencedSet with IsSequencedCollection::{as_sequenced_collection}

///|
pub impl[E] IsSet for SequencedSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend SequencedSet with IsSet::{as_set}

///|
let m_sequenced_set__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedSet", b"reversed", b"()Ljava/util/SequencedSet;", false,
)

///|
/// signature: ()Ljava/util/SequencedSet<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedSet#reversed()>
pub fn[E] SequencedSet::reversed(
  self : SequencedSet[E],
) -> SequencedSet[E]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_set__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedSet::from_jobject(obj))
  }
}

///|
pub fn SequencedSet::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject, E] SequencedSet::cast(
  obj : T,
) -> SequencedSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Adds an element as the first element of this collection (optional operation).
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::add_first(
  self : SequencedSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : SequencedCollection[E] = SequencedCollection::from_jobject(
    self.0,
  )
  super_.add_first(e)
}

///|
/// Adds an element as the last element of this collection (optional operation).
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::add_last(
  self : SequencedSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : SequencedCollection[E] = SequencedCollection::from_jobject(
    self.0,
  )
  super_.add_last(e)
}

///|
/// Gets the first element of this collection.
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#getFirst()>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::first(
  self : SequencedSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SequencedCollection[E] = SequencedCollection::from_jobject(
    self.0,
  )
  super_.first()
}

///|
/// Gets the last element of this collection.
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#getLast()>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::last(
  self : SequencedSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SequencedCollection[E] = SequencedCollection::from_jobject(
    self.0,
  )
  super_.last()
}

///|
/// Removes and returns the first element of this collection (optional operation).
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::remove_first(
  self : SequencedSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SequencedCollection[E] = SequencedCollection::from_jobject(
    self.0,
  )
  super_.remove_first()
}

///|
/// Removes and returns the last element of this collection (optional operation).
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#removeLast()>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::remove_last(
  self : SequencedSet[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : SequencedCollection[E] = SequencedCollection::from_jobject(
    self.0,
  )
  super_.remove_last()
}

///|
/// Returns the number of elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#size()>
pub fn[E] SequencedSet::size(self : SequencedSet[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this collection contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Collection#isEmpty()>
pub fn[E] SequencedSet::is_empty(self : SequencedSet[E]) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this collection contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Collection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SequencedSet::contains(
  self : SequencedSet[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an iterator over the elements in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#iterator()>
pub fn[E] SequencedSet::iterator(self : SequencedSet[E]) -> Iterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.iterator()
}

///|
/// Returns an array containing all of the elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray()>
pub fn[E] SequencedSet::to_array(
  self : SequencedSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.lang.Object[])>
pub fn[E] SequencedSet::to_array_array_object(
  self : SequencedSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] SequencedSet::to_array_int_function(
  self : SequencedSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Ensures that this collection contains the specified element (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SequencedSet::add(
  self : SequencedSet[E],
  e : E,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes a single instance of the specified element from this collection, if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SequencedSet::remove(
  self : SequencedSet[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Returns `true` if this collection contains all of the elements in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedSet::contains_all(
  self : SequencedSet[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this collection (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedSet::add_all(
  self : SequencedSet[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Removes all of this collection's elements that are also contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedSet::remove_all(
  self : SequencedSet[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] SequencedSet::remove_if(
  self : SequencedSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Retains only the elements in this collection that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedSet::retain_all(
  self : SequencedSet[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes all of the elements from this collection (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#clear()>
pub fn[E] SequencedSet::clear(self : SequencedSet[E]) -> Unit {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SequencedSet::equals(
  self : SequencedSet[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] SequencedSet::hash_code(self : SequencedSet[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] SequencedSet::spliterator(self : SequencedSet[E]) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] SequencedSet::stream(
  self : SequencedSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] SequencedSet::parallel_stream(
  self : SequencedSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] SequencedSet::for_each(
  self : SequencedSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] SequencedSet::iter(
  self : SequencedSet[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
