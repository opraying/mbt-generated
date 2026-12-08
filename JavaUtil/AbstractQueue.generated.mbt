///|
/// This class provides skeletal implementations of some `Queue` operations.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractCollection<TE;>;Ljava/util/Queue<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue>
/// java: java.util.AbstractQueue
pub struct AbstractQueue[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for AbstractQueue[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractQueue[E] with fn from_jobject(
  obj,
) {
  AbstractQueue(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractQueue[E] with fn static_class_name() {
  Some(b"java/util/AbstractQueue")
}

///|
pub impl[E] Eq for AbstractQueue[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for AbstractQueue[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for AbstractQueue[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractQueue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractQueue with Eq::{equal, not_equal}

///|
pub extend AbstractQueue with Hash::{hash_combine, hash}

///|
pub extend AbstractQueue with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for AbstractQueue[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractQueue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractQueue with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractQueue {
  fn as_abstract_queue(Self) -> AbstractQueue[@JniRuntime.JObject]
}

///|
pub impl[E] IsAbstractQueue for AbstractQueue[E] with fn as_abstract_queue(self) {
  AbstractQueue::from_jobject(self.0)
}

///|
pub extend AbstractQueue with IsAbstractQueue::{as_abstract_queue}

///|
pub impl[E] @JavaLang.IsIterable for AbstractQueue[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AbstractQueue with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for AbstractQueue[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractQueue with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for AbstractQueue[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend AbstractQueue with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsCollection for AbstractQueue[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend AbstractQueue with IsCollection::{as_collection}

///|
pub impl[E] IsQueue for AbstractQueue[E] with fn as_queue(self) {
  Queue::from_jobject(self.0)
}

///|
pub extend AbstractQueue with IsQueue::{as_queue}

///|
let m_abstract_queue__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractQueue", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions, returning `true` upon success and throwing an `IllegalStateException` if
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::add(
  self : AbstractQueue[E],
  e : E,
) -> Bool {
  let value = m_abstract_queue__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_abstract_queue__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractQueue", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Adds all of the elements in the specified collection to this queue.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractQueue::add_all(
  self : AbstractQueue[E],
  c : T,
) -> Bool {
  let value = m_abstract_queue__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_abstract_queue__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractQueue", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this queue.
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#clear()>
pub fn[E] AbstractQueue::clear(self : AbstractQueue[E]) -> Unit {
  m_abstract_queue__clear.invoke_void_0(self.0)
}

///|
let m_abstract_queue__element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractQueue", b"element", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of this queue.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#element()>
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::element(
  self : AbstractQueue[E],
) -> E? {
  let value = m_abstract_queue__element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_abstract_queue__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractQueue", b"<init>", b"()V", false,
)

///|
/// Constructor for use by subclasses.
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#AbstractQueue()>
pub fn[E] AbstractQueue::new() -> AbstractQueue[E] {
  let made = m_abstract_queue__new.invoke_new_0()
  match made {
    Some(obj) => AbstractQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_queue__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractQueue", b"remove", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of this queue.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#remove()>
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::remove(
  self : AbstractQueue[E],
) -> E? {
  let value = m_abstract_queue__remove.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] AbstractQueue::cast(
  obj : T,
) -> AbstractQueue[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an iterator over the elements contained in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#iterator()>
pub fn[E] AbstractQueue::iterator(self : AbstractQueue[E]) -> Iterator[E] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.iterator()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#size()>
pub fn[E] AbstractQueue::size(self : AbstractQueue[E]) -> Int32 {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.size()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#isEmpty()>
pub fn[E] AbstractQueue::is_empty(self : AbstractQueue[E]) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractQueue::contains(
  self : AbstractQueue[E],
  o : T?,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray()>
pub fn[E] AbstractQueue::to_array(
  self : AbstractQueue[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_array()
}

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray(java.lang.Object[])>
pub fn[E] AbstractQueue::to_array_array_object(
  self : AbstractQueue[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractQueue::contains_all(
  self : AbstractQueue[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractQueue::remove_all(
  self : AbstractQueue[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractQueue::retain_all(
  self : AbstractQueue[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] AbstractQueue::to_string_(self : AbstractQueue[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] AbstractQueue::to_array_int_function(
  self : AbstractQueue[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] AbstractQueue::remove_if(
  self : AbstractQueue[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractQueue::equals(
  self : AbstractQueue[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] AbstractQueue::hash_code(self : AbstractQueue[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] AbstractQueue::spliterator(self : AbstractQueue[E]) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] AbstractQueue::stream(
  self : AbstractQueue[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] AbstractQueue::parallel_stream(
  self : AbstractQueue[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] AbstractQueue::for_each(
  self : AbstractQueue[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Inserts the specified element into this queue if it is possible to do so immediately without violating capacity restrictions.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Queue#offer(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::offer(
  self : AbstractQueue[E],
  e : E,
) -> Bool {
  let super_ : Queue[E] = Queue::from_jobject(self.0)
  super_.offer(e)
}

///|
/// Retrieves and removes the head of this queue, or returns `null` if this queue is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Queue#poll()>
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::poll(
  self : AbstractQueue[E],
) -> E? {
  let super_ : Queue[E] = Queue::from_jobject(self.0)
  super_.poll()
}

///|
/// Retrieves, but does not remove, the head of this queue, or returns `null` if this queue is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Queue#peek()>
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::peek(
  self : AbstractQueue[E],
) -> E? {
  let super_ : Queue[E] = Queue::from_jobject(self.0)
  super_.peek()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] AbstractQueue::iter(
  self : AbstractQueue[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
