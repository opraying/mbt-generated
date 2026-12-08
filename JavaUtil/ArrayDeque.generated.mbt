///|
/// Resizable-array implementation of the `Deque` interface.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractCollection<TE;>;Ljava/util/Deque<TE;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque>
/// java: java.util.ArrayDeque
pub struct ArrayDeque[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for ArrayDeque[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for ArrayDeque[E] with fn from_jobject(obj) {
  ArrayDeque(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for ArrayDeque[E] with fn static_class_name() {
  Some(b"java/util/ArrayDeque")
}

///|
pub impl[E] Eq for ArrayDeque[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for ArrayDeque[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for ArrayDeque[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayDeque with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayDeque with Eq::{equal, not_equal}

///|
pub extend ArrayDeque with Hash::{hash_combine, hash}

///|
pub extend ArrayDeque with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for ArrayDeque[E] with fn to_repr(self) {
  @debug.Repr::opaque_("ArrayDeque", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArrayDeque with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayDeque {
  fn as_array_deque(Self) -> ArrayDeque[@JniRuntime.JObject]
}

///|
pub impl[E] IsArrayDeque for ArrayDeque[E] with fn as_array_deque(self) {
  ArrayDeque::from_jobject(self.0)
}

///|
pub extend ArrayDeque with IsArrayDeque::{as_array_deque}

///|
pub impl[E] @JavaIo.IsSerializable for ArrayDeque[E] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ArrayDeque with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for ArrayDeque[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend ArrayDeque with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for ArrayDeque[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend ArrayDeque with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for ArrayDeque[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArrayDeque with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for ArrayDeque[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend ArrayDeque with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsCollection for ArrayDeque[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend ArrayDeque with IsCollection::{as_collection}

///|
pub impl[E] IsDeque for ArrayDeque[E] with fn as_deque(self) {
  Deque::from_jobject(self.0)
}

///|
pub extend ArrayDeque with IsDeque::{as_deque}

///|
pub impl[E] IsQueue for ArrayDeque[E] with fn as_queue(self) {
  Queue::from_jobject(self.0)
}

///|
pub extend ArrayDeque with IsQueue::{as_queue}

///|
pub impl[E] IsSequencedCollection for ArrayDeque[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend ArrayDeque with IsSequencedCollection::{as_sequenced_collection}

///|
let m_array_deque__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the end of this deque.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::add(
  self : ArrayDeque[E],
  e : E,
) -> Bool {
  let value = m_array_deque__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_array_deque__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Adds all of the elements in the specified collection at the end of this deque, as if by calling `#addLast` on each one, in the order that they are returned by the collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayDeque::add_all(
  self : ArrayDeque[E],
  c : T,
) -> Bool {
  let value = m_array_deque__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_deque__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the front of this deque.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::add_first(
  self : ArrayDeque[E],
  e : E,
) -> Unit {
  m_array_deque__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_array_deque__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the end of this deque.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::add_last(
  self : ArrayDeque[E],
  e : E,
) -> Unit {
  m_array_deque__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_array_deque__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this deque.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#clear()>
pub fn[E] ArrayDeque::clear(self : ArrayDeque[E]) -> Unit {
  m_array_deque__clear.invoke_void_0(self.0)
}

///|
let m_array_deque__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"clone", b"()Ljava/util/ArrayDeque;", false,
)

///|
/// Returns a copy of this deque.
/// signature: ()Ljava/util/ArrayDeque<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#clone()>
pub fn[E] ArrayDeque::clone(self : ArrayDeque[E]) -> ArrayDeque[E] {
  let value = m_array_deque__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ArrayDeque::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArrayDeque::from_jobject(obj)
  }
}

///|
let m_array_deque__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this deque contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayDeque::contains(
  self : ArrayDeque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_deque__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_deque__descending_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"descendingIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#descendingIterator()>
pub fn[E] ArrayDeque::descending_iterator(self : ArrayDeque[E]) -> Iterator[E] {
  let value = m_array_deque__descending_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_array_deque__element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"element", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of the queue represented by this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#element()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::element(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#getFirst()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::first(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] ArrayDeque::for_each(
  self : ArrayDeque[E],
  action : T,
) -> Unit {
  m_array_deque__for_each.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_array_deque__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this deque contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#isEmpty()>
pub fn[E] ArrayDeque::is_empty(self : ArrayDeque[E]) -> Bool {
  let value = m_array_deque__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_array_deque__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this deque.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#iterator()>
pub fn[E] ArrayDeque::iterator(self : ArrayDeque[E]) -> Iterator[E] {
  let value = m_array_deque__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_array_deque__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#getLast()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::last(self : ArrayDeque[E]) -> E? {
  let value = m_array_deque__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"<init>", b"()V", false,
)

///|
/// Constructs an empty array deque with an initial capacity sufficient to hold 16 elements.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#ArrayDeque()>
pub fn[E] ArrayDeque::new() -> ArrayDeque[E] {
  let made = m_array_deque__new.invoke_new_0()
  match made {
    Some(obj) => ArrayDeque::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayDeque::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_deque__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a deque containing the elements of the specified collection, in the order they are returned by the collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#ArrayDeque(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayDeque::new_collection(c : T) -> ArrayDeque[E] {
  let made = m_array_deque__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => ArrayDeque::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayDeque::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_deque__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"<init>", b"(I)V", false,
)

///|
/// Constructs an empty array deque with an initial capacity sufficient to hold the specified number of elements.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#ArrayDeque(int)>
pub fn[E] ArrayDeque::new_int(num_elements : Int32) -> ArrayDeque[E] {
  let made = m_array_deque__new_int.invoke_new_i32(num_elements)
  match made {
    Some(obj) => ArrayDeque::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayDeque::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_deque__offer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"offer", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the end of this deque.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#offer(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::offer(
  self : ArrayDeque[E],
  e : E,
) -> Bool {
  let value = m_array_deque__offer.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_array_deque__offer_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"offerFirst", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the front of this deque.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#offerFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::offer_first(
  self : ArrayDeque[E],
  e : E,
) -> Bool {
  let value = m_array_deque__offer_first.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_array_deque__offer_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"offerLast", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the end of this deque.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#offerLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::offer_last(
  self : ArrayDeque[E],
  e : E,
) -> Bool {
  let value = m_array_deque__offer_last.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_array_deque__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"peek", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of the queue represented by this deque, or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#peek()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::peek(self : ArrayDeque[E]) -> E? {
  let value = m_array_deque__peek.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__peek_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"peekFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#peekFirst()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::peek_first(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__peek_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__peek_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"peekLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#peekLast()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::peek_last(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__peek_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__poll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"poll", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#poll()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::poll(self : ArrayDeque[E]) -> E? {
  let value = m_array_deque__poll.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__poll_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"pollFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#pollFirst()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::poll_first(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__poll_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__poll_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"pollLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#pollLast()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::poll_last(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__poll_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__pop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"pop", b"()Ljava/lang/Object;", false,
)

///|
/// Pops an element from the stack represented by this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#pop()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::pop(self : ArrayDeque[E]) -> E? {
  let value = m_array_deque__pop.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__push : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"push", b"(Ljava/lang/Object;)V", false,
)

///|
/// Pushes an element onto the stack represented by this deque.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#push(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::push(
  self : ArrayDeque[E],
  e : E,
) -> Unit {
  m_array_deque__push.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_array_deque__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"remove", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of the queue represented by this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#remove()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::remove(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__remove.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayDeque::remove_all(
  self : ArrayDeque[E],
  c : T,
) -> Bool {
  let value = m_array_deque__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_deque__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::remove_first(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__remove_first_occurrence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"removeFirstOccurrence", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element in this deque (when traversing the deque from head to tail).
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#removeFirstOccurrence(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayDeque::remove_first_occurrence(
  self : ArrayDeque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_deque__remove_first_occurrence.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_array_deque__remove_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"removeIf", b"(Ljava/util/function/Predicate;)Z", false,
)

///|
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] ArrayDeque::remove_if(
  self : ArrayDeque[E],
  filter : T,
) -> Bool {
  let value = m_array_deque__remove_if.invoke_bool_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  value
}

///|
let m_array_deque__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#removeLast()>
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::remove_last(
  self : ArrayDeque[E],
) -> E? {
  let value = m_array_deque__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_deque__remove_last_occurrence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"removeLastOccurrence", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the last occurrence of the specified element in this deque (when traversing the deque from head to tail).
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#removeLastOccurrence(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayDeque::remove_last_occurrence(
  self : ArrayDeque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_deque__remove_last_occurrence.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_array_deque__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes a single instance of the specified element from this deque.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayDeque::remove_object(
  self : ArrayDeque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_deque__remove_object.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_deque__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayDeque::retain_all(
  self : ArrayDeque[E],
  c : T,
) -> Bool {
  let value = m_array_deque__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_deque__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this deque.
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#size()>
pub fn[E] ArrayDeque::size(self : ArrayDeque[E]) -> Int32 {
  let value = m_array_deque__size.invoke_i32_0(self.0)
  value
}

///|
let m_array_deque__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this deque.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#spliterator()>
pub fn[E] ArrayDeque::spliterator(self : ArrayDeque[E]) -> Spliterator[E] {
  let value = m_array_deque__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_array_deque__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this deque in proper sequence (from first to last element).
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#toArray()>
pub fn[E] ArrayDeque::to_array(
  self : ArrayDeque[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_array_deque__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_array_deque__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayDeque", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns an array containing all of the elements in this deque in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/ArrayDeque#toArray(java.lang.Object[])>
pub fn[E] ArrayDeque::to_array_array_object(
  self : ArrayDeque[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_array_deque__to_array_array_object.invoke_obj_obj(
    self.0,
    a.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] ArrayDeque::cast(
  obj : T,
) -> ArrayDeque[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayDeque::contains_all(
  self : ArrayDeque[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] ArrayDeque::to_string_(self : ArrayDeque[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] ArrayDeque::to_array_int_function(
  self : ArrayDeque[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayDeque::equals(
  self : ArrayDeque[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] ArrayDeque::hash_code(self : ArrayDeque[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] ArrayDeque::stream(self : ArrayDeque[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] ArrayDeque::parallel_stream(
  self : ArrayDeque[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// signature: ()Ljava/util/Deque<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Deque#reversed()>
pub fn[E] ArrayDeque::reversed(
  self : ArrayDeque[E],
) -> Deque[E] raise @JniRuntime.JniError {
  let super_ : Deque[E] = Deque::from_jobject(self.0)
  super_.reversed()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] ArrayDeque::iter(
  self : ArrayDeque[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
