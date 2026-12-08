///|
/// An unbounded priority `Queue queue` based on a priority heap.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractQueue<TE;>;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue>
/// java: java.util.PriorityQueue
pub struct PriorityQueue[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for PriorityQueue[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for PriorityQueue[E] with fn from_jobject(
  obj,
) {
  PriorityQueue(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for PriorityQueue[E] with fn static_class_name() {
  Some(b"java/util/PriorityQueue")
}

///|
pub impl[E] Eq for PriorityQueue[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for PriorityQueue[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for PriorityQueue[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PriorityQueue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PriorityQueue with Eq::{equal, not_equal}

///|
pub extend PriorityQueue with Hash::{hash_combine, hash}

///|
pub extend PriorityQueue with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for PriorityQueue[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PriorityQueue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PriorityQueue with @debug.Debug::{to_repr}

///|
pub(open) trait IsPriorityQueue {
  fn as_priority_queue(Self) -> PriorityQueue[@JniRuntime.JObject]
}

///|
pub impl[E] IsPriorityQueue for PriorityQueue[E] with fn as_priority_queue(self) {
  PriorityQueue::from_jobject(self.0)
}

///|
pub extend PriorityQueue with IsPriorityQueue::{as_priority_queue}

///|
pub impl[E] @JavaIo.IsSerializable for PriorityQueue[E] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PriorityQueue with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsIterable for PriorityQueue[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend PriorityQueue with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for PriorityQueue[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PriorityQueue with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for PriorityQueue[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend PriorityQueue with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractQueue for PriorityQueue[E] with fn as_abstract_queue(self) {
  AbstractQueue::from_jobject(self.0)
}

///|
pub extend PriorityQueue with IsAbstractQueue::{as_abstract_queue}

///|
pub impl[E] IsCollection for PriorityQueue[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend PriorityQueue with IsCollection::{as_collection}

///|
pub impl[E] IsQueue for PriorityQueue[E] with fn as_queue(self) {
  Queue::from_jobject(self.0)
}

///|
pub extend PriorityQueue with IsQueue::{as_queue}

///|
let m_priority_queue__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into this priority queue.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::add(
  self : PriorityQueue[E],
  e : E,
) -> Bool {
  let value = m_priority_queue__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_priority_queue__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this priority queue.
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#clear()>
pub fn[E] PriorityQueue::clear(self : PriorityQueue[E]) -> Unit {
  m_priority_queue__clear.invoke_void_0(self.0)
}

///|
let m_priority_queue__comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"comparator", b"()Ljava/util/Comparator;", false,
)

///|
/// Returns the comparator used to order the elements in this queue, or `null` if this queue is sorted according to the `Comparable natural ordering` of its elements.
/// signature: ()Ljava/util/Comparator<-TE;>;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#comparator()>
pub fn[E] PriorityQueue::comparator(
  self : PriorityQueue[E],
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_priority_queue__comparator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_priority_queue__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this queue contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] PriorityQueue::contains(
  self : PriorityQueue[E],
  o : T,
) -> Bool {
  let value = m_priority_queue__contains.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_priority_queue__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] PriorityQueue::for_each(
  self : PriorityQueue[E],
  action : T,
) -> Unit {
  m_priority_queue__for_each.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_priority_queue__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this queue.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#iterator()>
pub fn[E] PriorityQueue::iterator(self : PriorityQueue[E]) -> Iterator[E]? {
  let value = m_priority_queue__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_priority_queue__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"()V", false,
)

///|
/// Creates a `PriorityQueue` with the default initial capacity (11) that orders its elements according to their `Comparable natural ordering`.
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue()>
pub fn[E] PriorityQueue::new() -> PriorityQueue[E] {
  let made = m_priority_queue__new.invoke_new_0()
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Creates a `PriorityQueue` containing the elements in the specified collection.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue(java.util.Collection)>
pub fn[E, T : IsCollection] PriorityQueue::new_collection(
  c : T,
) -> PriorityQueue[E] {
  let made = m_priority_queue__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__new_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"(Ljava/util/Comparator;)V", false,
)

///|
/// Creates a `PriorityQueue` with the default initial capacity and whose elements are ordered according to the specified comparator.
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue(java.util.Comparator)>
pub fn[E, T : IsComparator] PriorityQueue::new_comparator(
  comparator : T,
) -> PriorityQueue[E] {
  let made = m_priority_queue__new_comparator.invoke_new_obj(
    comparator.as_comparator().as_jobject(),
  )
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"(I)V", false,
)

///|
/// Creates a `PriorityQueue` with the specified initial capacity that orders its elements according to their `Comparable natural ordering`.
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue(int)>
pub fn[E] PriorityQueue::new_int(initial_capacity : Int32) -> PriorityQueue[E] {
  let made = m_priority_queue__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__new_int_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"(ILjava/util/Comparator;)V", false,
)

///|
/// Creates a `PriorityQueue` with the specified initial capacity that orders its elements according to the specified comparator.
/// signature: (ILjava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue(int,%20java.util.Comparator)>
pub fn[E, T : IsComparator] PriorityQueue::new_int_comparator(
  initial_capacity : Int32,
  comparator : T,
) -> PriorityQueue[E] {
  let args = m_priority_queue__new_int_comparator.borrow_args(2)
  args.set_i32(0, initial_capacity)
  let held1 = comparator.as_comparator().as_jobject()
  args.set_obj(1, held1)
  let made = m_priority_queue__new_int_comparator.invoke_new(args)
  m_priority_queue__new_int_comparator.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__new_priority_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"(Ljava/util/PriorityQueue;)V", false,
)

///|
/// Creates a `PriorityQueue` containing the elements in the specified priority queue.
/// signature: (Ljava/util/PriorityQueue<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue(java.util.PriorityQueue)>
pub fn[E, T : IsPriorityQueue] PriorityQueue::new_priority_queue(
  c : T,
) -> PriorityQueue[E] {
  let made = m_priority_queue__new_priority_queue.invoke_new_obj(
    c.as_priority_queue().as_jobject(),
  )
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__new_sorted_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"<init>", b"(Ljava/util/SortedSet;)V", false,
)

///|
/// Creates a `PriorityQueue` containing the elements in the specified sorted set.
/// signature: (Ljava/util/SortedSet<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#PriorityQueue(java.util.SortedSet)>
pub fn[E, T : IsSortedSet] PriorityQueue::new_sorted_set(
  c : T,
) -> PriorityQueue[E] {
  let made = m_priority_queue__new_sorted_set.invoke_new_obj(
    c.as_sorted_set().as_jobject(),
  )
  match made {
    Some(obj) => PriorityQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PriorityQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_priority_queue__offer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"offer", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into this priority queue.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#offer(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::offer(
  self : PriorityQueue[E],
  e : E,
) -> Bool {
  let value = m_priority_queue__offer.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_priority_queue__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"peek", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#peek()>
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::peek(
  self : PriorityQueue[E],
) -> E? {
  let value = m_priority_queue__peek.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_priority_queue__poll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"poll", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#poll()>
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::poll(
  self : PriorityQueue[E],
) -> E? {
  let value = m_priority_queue__poll.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_priority_queue__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] PriorityQueue::remove_all(
  self : PriorityQueue[E],
  c : T,
) -> Bool {
  let value = m_priority_queue__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_priority_queue__remove_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"removeIf", b"(Ljava/util/function/Predicate;)Z",
  false,
)

///|
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] PriorityQueue::remove_if(
  self : PriorityQueue[E],
  filter : T,
) -> Bool {
  let value = m_priority_queue__remove_if.invoke_bool_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  value
}

///|
let m_priority_queue__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes a single instance of the specified element from this queue, if it is present.
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] PriorityQueue::remove_object(
  self : PriorityQueue[E],
  o : T,
) -> Bool {
  let value = m_priority_queue__remove_object.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_priority_queue__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] PriorityQueue::retain_all(
  self : PriorityQueue[E],
  c : T,
) -> Bool {
  let value = m_priority_queue__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_priority_queue__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#size()>
pub fn[E] PriorityQueue::size(self : PriorityQueue[E]) -> Int32 {
  let value = m_priority_queue__size.invoke_i32_0(self.0)
  value
}

///|
let m_priority_queue__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this queue.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#spliterator()>
pub fn[E] PriorityQueue::spliterator(
  self : PriorityQueue[E],
) -> Spliterator[E]? {
  let value = m_priority_queue__spliterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_priority_queue__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this queue.
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#toArray()>
pub fn[E] PriorityQueue::to_array(
  self : PriorityQueue[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let value = m_priority_queue__to_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_priority_queue__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PriorityQueue", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns an array containing all of the elements in this queue; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/PriorityQueue#toArray(java.lang.Object[])>
pub fn[E] PriorityQueue::to_array_array_object(
  self : PriorityQueue[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let value = m_priority_queue__to_array_array_object.invoke_obj_obj(
    self.0,
    a.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] PriorityQueue::cast(
  obj : T,
) -> PriorityQueue[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieves and removes the head of this queue.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#remove()>
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::remove(
  self : PriorityQueue[E],
) -> E? {
  let super_ : AbstractQueue[E] = AbstractQueue::from_jobject(self.0)
  super_.remove()
}

///|
/// Retrieves, but does not remove, the head of this queue.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#element()>
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::element(
  self : PriorityQueue[E],
) -> E? {
  let super_ : AbstractQueue[E] = AbstractQueue::from_jobject(self.0)
  super_.element()
}

///|
/// Adds all of the elements in the specified collection to this queue.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractQueue#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] PriorityQueue::add_all(
  self : PriorityQueue[E],
  c : T,
) -> Bool {
  let super_ : AbstractQueue[E] = AbstractQueue::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Returns `true` if this collection contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Collection#isEmpty()>
pub fn[E] PriorityQueue::is_empty(self : PriorityQueue[E]) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] PriorityQueue::to_array_int_function(
  self : PriorityQueue[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Returns `true` if this collection contains all of the elements in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] PriorityQueue::contains_all(
  self : PriorityQueue[E],
  c : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] PriorityQueue::equals(
  self : PriorityQueue[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] PriorityQueue::hash_code(self : PriorityQueue[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] PriorityQueue::stream(
  self : PriorityQueue[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] PriorityQueue::parallel_stream(
  self : PriorityQueue[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] PriorityQueue::to_string_(self : PriorityQueue[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] PriorityQueue::iter(
  self : PriorityQueue[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
