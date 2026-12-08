///|
/// A collection that has a well-defined encounter order, that supports operations at both ends, and that is reversible.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Collection<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection>
/// java: java.util.SequencedCollection
pub struct SequencedCollection[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for SequencedCollection[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for SequencedCollection[E] with fn from_jobject(
  obj,
) {
  SequencedCollection(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for SequencedCollection[E] with fn static_class_name() {
  Some(b"java/util/SequencedCollection")
}

///|
pub impl[E] Eq for SequencedCollection[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for SequencedCollection[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for SequencedCollection[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SequencedCollection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SequencedCollection with Eq::{equal, not_equal}

///|
pub extend SequencedCollection with Hash::{hash_combine, hash}

///|
pub extend SequencedCollection with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for SequencedCollection[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SequencedCollection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SequencedCollection with @debug.Debug::{to_repr}

///|
pub(open) trait IsSequencedCollection {
  fn as_sequenced_collection(Self) -> SequencedCollection[@JniRuntime.JObject]
}

///|
pub impl[E] IsSequencedCollection for SequencedCollection[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend SequencedCollection with IsSequencedCollection::{
  as_sequenced_collection,
}

///|
pub impl[E] @JavaLang.IsIterable for SequencedCollection[E] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend SequencedCollection with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for SequencedCollection[E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SequencedCollection with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for SequencedCollection[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend SequencedCollection with IsCollection::{as_collection}

///|
let m_sequenced_collection__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// Adds an element as the first element of this collection (optional operation).
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::add_first(
  self : SequencedCollection[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sequenced_collection__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn SequencedCollection::add_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_collection__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// Adds an element as the last element of this collection (optional operation).
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::add_last(
  self : SequencedCollection[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sequenced_collection__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn SequencedCollection::add_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_collection__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Gets the first element of this collection.
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#getFirst()>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::first(
  self : SequencedCollection[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_collection__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SequencedCollection::first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_collection__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// Gets the last element of this collection.
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#getLast()>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::last(
  self : SequencedCollection[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_collection__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SequencedCollection::last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_collection__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Removes and returns the first element of this collection (optional operation).
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::remove_first(
  self : SequencedCollection[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_collection__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SequencedCollection::remove_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_collection__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// Removes and returns the last element of this collection (optional operation).
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#removeLast()>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::remove_last(
  self : SequencedCollection[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_collection__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn SequencedCollection::remove_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sequenced_collection__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SequencedCollection", b"reversed", b"()Ljava/util/SequencedCollection;",
  false,
)

///|
/// Returns a reverse-ordered view of this collection.
/// signature: ()Ljava/util/SequencedCollection<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SequencedCollection#reversed()>
pub fn[E] SequencedCollection::reversed(
  self : SequencedCollection[E],
) -> SequencedCollection[E]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sequenced_collection__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedCollection::from_jobject(obj))
  }
}

///|
pub fn SequencedCollection::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject, E] SequencedCollection::cast(
  obj : T,
) -> SequencedCollection[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#size()>
pub fn[E] SequencedCollection::size(self : SequencedCollection[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this collection contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Collection#isEmpty()>
pub fn[E] SequencedCollection::is_empty(self : SequencedCollection[E]) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this collection contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Collection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SequencedCollection::contains(
  self : SequencedCollection[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an iterator over the elements in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#iterator()>
pub fn[E] SequencedCollection::iterator(
  self : SequencedCollection[E],
) -> Iterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.iterator()
}

///|
/// Returns an array containing all of the elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray()>
pub fn[E] SequencedCollection::to_array(
  self : SequencedCollection[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.lang.Object[])>
pub fn[E] SequencedCollection::to_array_array_object(
  self : SequencedCollection[E],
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
pub fn[E] SequencedCollection::to_array_int_function(
  self : SequencedCollection[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Ensures that this collection contains the specified element (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::add(
  self : SequencedCollection[E],
  e : E,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes a single instance of the specified element from this collection, if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SequencedCollection::remove(
  self : SequencedCollection[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Returns `true` if this collection contains all of the elements in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedCollection::contains_all(
  self : SequencedCollection[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this collection (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedCollection::add_all(
  self : SequencedCollection[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Removes all of this collection's elements that are also contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedCollection::remove_all(
  self : SequencedCollection[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] SequencedCollection::remove_if(
  self : SequencedCollection[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Retains only the elements in this collection that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] SequencedCollection::retain_all(
  self : SequencedCollection[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes all of the elements from this collection (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#clear()>
pub fn[E] SequencedCollection::clear(self : SequencedCollection[E]) -> Unit {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] SequencedCollection::equals(
  self : SequencedCollection[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] SequencedCollection::hash_code(
  self : SequencedCollection[E],
) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] SequencedCollection::spliterator(
  self : SequencedCollection[E],
) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] SequencedCollection::stream(
  self : SequencedCollection[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] SequencedCollection::parallel_stream(
  self : SequencedCollection[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] SequencedCollection::for_each(
  self : SequencedCollection[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] SequencedCollection::iter(
  self : SequencedCollection[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
