///|
/// A linear collection that supports element insertion and removal at both ends.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Queue<TE;>;Ljava/util/SequencedCollection<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Deque>
/// java: java.util.Deque
pub struct Deque[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Deque[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Deque[E] with fn from_jobject(obj) {
  Deque(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Deque[E] with fn static_class_name() {
  Some(b"java/util/Deque")
}

///|
pub impl[E] Eq for Deque[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Deque[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Deque[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Deque with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Deque with Eq::{equal, not_equal}

///|
pub extend Deque with Hash::{hash_combine, hash}

///|
pub extend Deque with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Deque[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Deque", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Deque with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeque {
  fn as_deque(Self) -> Deque[@JniRuntime.JObject]
}

///|
pub impl[E] IsDeque for Deque[E] with fn as_deque(self) {
  Deque::from_jobject(self.0)
}

///|
pub extend Deque with IsDeque::{as_deque}

///|
pub impl[E] @JavaLang.IsIterable for Deque[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Deque with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for Deque[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Deque with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for Deque[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend Deque with IsCollection::{as_collection}

///|
pub impl[E] IsQueue for Deque[E] with fn as_queue(self) {
  Queue::from_jobject(self.0)
}

///|
pub extend Deque with IsQueue::{as_queue}

///|
pub impl[E] IsSequencedCollection for Deque[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend Deque with IsSequencedCollection::{as_sequenced_collection}

///|
let m_deque__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque) if it is possible to do so immediately without violating capacity
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Deque#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::add(self : Deque[E], e : E) -> Bool {
  let value = m_deque__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_deque__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Adds all of the elements in the specified collection at the end of this deque, as if by calling `#addLast` on each one, in the order that they are returned by the collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Deque#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] Deque::add_all(self : Deque[E], c : T) -> Bool {
  let value = m_deque__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_deque__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the front of this deque if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/Deque#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::add_first(
  self : Deque[E],
  e : E,
) -> Unit {
  m_deque__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_deque__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the end of this deque if it is possible to do so immediately without violating capacity restrictions, throwing an `IllegalStateException` if no space
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/Deque#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::add_last(
  self : Deque[E],
  e : E,
) -> Unit {
  m_deque__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_deque__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this deque contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Deque#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Deque::contains(
  self : Deque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_deque__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_deque__descending_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"descendingIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this deque in reverse sequential order.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Deque#descendingIterator()>
pub fn[E] Deque::descending_iterator(self : Deque[E]) -> Iterator[E] {
  let value = m_deque__descending_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_deque__element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"element", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque).
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#element()>
pub fn[E : @JniRuntime.JavaObject] Deque::element(self : Deque[E]) -> E? {
  let value = m_deque__element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the first element of this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#getFirst()>
pub fn[E : @JniRuntime.JavaObject] Deque::first(self : Deque[E]) -> E? {
  let value = m_deque__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this deque in proper sequence.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Deque#iterator()>
pub fn[E] Deque::iterator(self : Deque[E]) -> Iterator[E] {
  let value = m_deque__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_deque__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the last element of this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#getLast()>
pub fn[E : @JniRuntime.JavaObject] Deque::last(self : Deque[E]) -> E? {
  let value = m_deque__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__offer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"offer", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element into the queue represented by this deque (in other words, at the tail of this deque) if it is possible to do so immediately without violating capacity
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Deque#offer(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::offer(self : Deque[E], e : E) -> Bool {
  let value = m_deque__offer.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_deque__offer_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"offerFirst", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the front of this deque unless it would violate capacity restrictions.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Deque#offerFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::offer_first(
  self : Deque[E],
  e : E,
) -> Bool {
  let value = m_deque__offer_first.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_deque__offer_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"offerLast", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the end of this deque unless it would violate capacity restrictions.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Deque#offerLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::offer_last(
  self : Deque[E],
  e : E,
) -> Bool {
  let value = m_deque__offer_last.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_deque__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"peek", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#peek()>
pub fn[E : @JniRuntime.JavaObject] Deque::peek(self : Deque[E]) -> E? {
  let value = m_deque__peek.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__peek_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"peekFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the first element of this deque, or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#peekFirst()>
pub fn[E : @JniRuntime.JavaObject] Deque::peek_first(self : Deque[E]) -> E? {
  let value = m_deque__peek_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__peek_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"peekLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the last element of this deque, or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#peekLast()>
pub fn[E : @JniRuntime.JavaObject] Deque::peek_last(self : Deque[E]) -> E? {
  let value = m_deque__peek_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__poll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"poll", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque), or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#poll()>
pub fn[E : @JniRuntime.JavaObject] Deque::poll(self : Deque[E]) -> E? {
  let value = m_deque__poll.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__poll_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"pollFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the first element of this deque, or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#pollFirst()>
pub fn[E : @JniRuntime.JavaObject] Deque::poll_first(self : Deque[E]) -> E? {
  let value = m_deque__poll_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__poll_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"pollLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the last element of this deque, or returns `null` if this deque is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#pollLast()>
pub fn[E : @JniRuntime.JavaObject] Deque::poll_last(self : Deque[E]) -> E? {
  let value = m_deque__poll_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__pop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"pop", b"()Ljava/lang/Object;", false,
)

///|
/// Pops an element from the stack represented by this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#pop()>
pub fn[E : @JniRuntime.JavaObject] Deque::pop(self : Deque[E]) -> E? {
  let value = m_deque__pop.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__push : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"push", b"(Ljava/lang/Object;)V", false,
)

///|
/// Pushes an element onto the stack represented by this deque (in other words, at the head of this deque) if it is possible to do so immediately without violating capacity restrictions,
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/Deque#push(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Deque::push(self : Deque[E], e : E) -> Unit {
  m_deque__push.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_deque__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"remove", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head of the queue represented by this deque (in other words, the first element of this deque).
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#remove()>
pub fn[E : @JniRuntime.JavaObject] Deque::remove(self : Deque[E]) -> E? {
  let value = m_deque__remove.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the first element of this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] Deque::remove_first(self : Deque[E]) -> E? {
  let value = m_deque__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__remove_first_occurrence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"removeFirstOccurrence", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element from this deque.
/// Docs: <https://developer.android.com/reference/java/util/Deque#removeFirstOccurrence(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Deque::remove_first_occurrence(
  self : Deque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_deque__remove_first_occurrence.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_deque__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the last element of this deque.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Deque#removeLast()>
pub fn[E : @JniRuntime.JavaObject] Deque::remove_last(self : Deque[E]) -> E? {
  let value = m_deque__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_deque__remove_last_occurrence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"removeLastOccurrence", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the last occurrence of the specified element from this deque.
/// Docs: <https://developer.android.com/reference/java/util/Deque#removeLastOccurrence(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Deque::remove_last_occurrence(
  self : Deque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_deque__remove_last_occurrence.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_deque__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element from this deque.
/// Docs: <https://developer.android.com/reference/java/util/Deque#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Deque::remove_object(
  self : Deque[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_deque__remove_object.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_deque__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"reversed", b"()Ljava/util/Deque;", false,
)

///|
/// signature: ()Ljava/util/Deque<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Deque#reversed()>
pub fn[E] Deque::reversed(
  self : Deque[E],
) -> Deque[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_deque__reversed.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Deque::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Deque::from_jobject(obj)
  }
}

///|
pub fn Deque::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_deque__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Deque", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this deque.
/// Docs: <https://developer.android.com/reference/java/util/Deque#size()>
pub fn[E] Deque::size(self : Deque[E]) -> Int32 {
  let value = m_deque__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Deque::cast(obj : T) -> Deque[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this collection contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Collection#isEmpty()>
pub fn[E] Deque::is_empty(self : Deque[E]) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns an array containing all of the elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray()>
pub fn[E] Deque::to_array(
  self : Deque[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.lang.Object[])>
pub fn[E] Deque::to_array_array_object(
  self : Deque[E],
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
pub fn[E] Deque::to_array_int_function(
  self : Deque[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Returns `true` if this collection contains all of the elements in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] Deque::contains_all(self : Deque[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Removes all of this collection's elements that are also contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] Deque::remove_all(self : Deque[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] Deque::remove_if(
  self : Deque[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Retains only the elements in this collection that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] Deque::retain_all(self : Deque[E], c : T) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes all of the elements from this collection (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#clear()>
pub fn[E] Deque::clear(self : Deque[E]) -> Unit {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.clear()
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Deque::equals(
  self : Deque[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] Deque::hash_code(self : Deque[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] Deque::spliterator(self : Deque[E]) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] Deque::stream(self : Deque[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] Deque::parallel_stream(self : Deque[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Deque::for_each(
  self : Deque[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Deque::iter(self : Deque[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
