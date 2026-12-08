///|
/// A collection designed for holding elements prior to processing.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Collection<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Queue>
/// java: java.util.Queue
pub struct Queue[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Queue[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Queue[E] with fn from_jobject(obj) {
  Queue(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Queue[E] with fn static_class_name() {
  Some(b"java/util/Queue")
}

///|
pub impl[E] Eq for Queue[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Queue[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Queue[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Queue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Queue with Eq::{equal, not_equal}

///|
pub extend Queue with Hash::{hash_combine, hash}

///|
pub extend Queue with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Queue[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Queue", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Queue with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueue {
  fn as_queue(Self) -> Queue[@JniRuntime.JObject]
}

///|
pub impl[E] IsQueue for Queue[E] with fn as_queue(self) {
  Queue::from_jobject(self.0)
}

///|
pub extend Queue with IsQueue::{as_queue}

///|
pub impl[E] @JavaLang.IsIterable for Queue[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Queue with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for Queue[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Queue with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for Queue[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend Queue with IsCollection::{as_collection}

///|
let m_queue__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Queue", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and throwing an `IllegalStateException` if
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Queue#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Queue::add(self : Queue[E], e : E) -> Bool {
  let value = m_queue__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_queue__element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Queue", b"element", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of this queue.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Queue#element()>
pub fn[E : @JniRuntime.JavaObject] Queue::element(self : Queue[E]) -> E? {
  let value = m_queue__element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_queue__offer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Queue", b"offer", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Queue#offer(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Queue::offer(self : Queue[E], e : E) -> Bool {
  let value = m_queue__offer.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_queue__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Queue", b"peek", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Queue#peek()>
pub fn[E : @JniRuntime.JavaObject] Queue::peek(self : Queue[E]) -> E? {
  let value = m_queue__peek.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_queue__poll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Queue", b"poll", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of this queue, or returns `null` if this queue is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Queue#poll()>
pub fn[E : @JniRuntime.JavaObject] Queue::poll(self : Queue[E]) -> E? {
  let value = m_queue__poll.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_queue__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Queue", b"remove", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of this queue.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Queue#remove()>
pub fn[E : @JniRuntime.JavaObject] Queue::remove(self : Queue[E]) -> E? {
  let value = m_queue__remove.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Queue::cast(obj : T) -> Queue[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#size()>
pub fn[E] Queue::size(self : Queue[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this collection contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Collection#isEmpty()>
pub fn[E] Queue::is_empty(self : Queue[E]) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this collection contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Collection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Queue::contains(
  self : Queue[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an iterator over the elements in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#iterator()>
pub fn[E] Queue::iterator(self : Queue[E]) -> Iterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.iterator()
}

///|
/// Returns an array containing all of the elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray()>
pub fn[E] Queue::to_array(
  self : Queue[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.lang.Object[])>
pub fn[E] Queue::to_array_array_object(
  self : Queue[E],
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
pub fn[E] Queue::to_array_int_function(
  self : Queue[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Returns `true` if this collection contains all of the elements in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] Queue::contains_all(self : Queue[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this collection (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] Queue::add_all(self : Queue[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Removes all of this collection's elements that are also contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] Queue::remove_all(self : Queue[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] Queue::remove_if(
  self : Queue[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Retains only the elements in this collection that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] Queue::retain_all(self : Queue[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes all of the elements from this collection (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#clear()>
pub fn[E] Queue::clear(self : Queue[E]) -> Unit {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Queue::equals(
  self : Queue[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] Queue::hash_code(self : Queue[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] Queue::spliterator(self : Queue[E]) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] Queue::stream(self : Queue[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] Queue::parallel_stream(self : Queue[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Queue::for_each(
  self : Queue[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Queue::iter(self : Queue[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
