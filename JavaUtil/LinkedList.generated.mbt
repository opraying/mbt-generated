///|
/// Doubly-linked list implementation of the `List` and `Deque` interfaces.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractSequentialList<TE;>;Ljava/util/List<TE;>;Ljava/util/Deque<TE;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList>
/// java: java.util.LinkedList
pub struct LinkedList[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for LinkedList[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for LinkedList[E] with fn from_jobject(obj) {
  LinkedList(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for LinkedList[E] with fn static_class_name() {
  Some(b"java/util/LinkedList")
}

///|
pub impl[E] Eq for LinkedList[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for LinkedList[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for LinkedList[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkedList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkedList with Eq::{equal, not_equal}

///|
pub extend LinkedList with Hash::{hash_combine, hash}

///|
pub extend LinkedList with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for LinkedList[E] with fn to_repr(self) {
  @debug.Repr::opaque_("LinkedList", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LinkedList with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkedList {
  fn as_linked_list(Self) -> LinkedList[@JniRuntime.JObject]
}

///|
pub impl[E] IsLinkedList for LinkedList[E] with fn as_linked_list(self) {
  LinkedList::from_jobject(self.0)
}

///|
pub extend LinkedList with IsLinkedList::{as_linked_list}

///|
pub impl[E] @JavaIo.IsSerializable for LinkedList[E] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LinkedList with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for LinkedList[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend LinkedList with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for LinkedList[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend LinkedList with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for LinkedList[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkedList with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for LinkedList[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend LinkedList with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractList for LinkedList[E] with fn as_abstract_list(self) {
  AbstractList::from_jobject(self.0)
}

///|
pub extend LinkedList with IsAbstractList::{as_abstract_list}

///|
pub impl[E] IsAbstractSequentialList for LinkedList[E] with fn as_abstract_sequential_list(
  self,
) {
  AbstractSequentialList::from_jobject(self.0)
}

///|
pub extend LinkedList with IsAbstractSequentialList::{
  as_abstract_sequential_list,
}

///|
pub impl[E] IsCollection for LinkedList[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend LinkedList with IsCollection::{as_collection}

///|
pub impl[E] IsDeque for LinkedList[E] with fn as_deque(self) {
  Deque::from_jobject(self.0)
}

///|
pub extend LinkedList with IsDeque::{as_deque}

///|
pub impl[E] IsList for LinkedList[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend LinkedList with IsList::{as_list}

///|
pub impl[E] IsQueue for LinkedList[E] with fn as_queue(self) {
  Queue::from_jobject(self.0)
}

///|
pub extend LinkedList with IsQueue::{as_queue}

///|
pub impl[E] IsSequencedCollection for LinkedList[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend LinkedList with IsSequencedCollection::{as_sequenced_collection}

///|
let m_linked_list__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Appends the specified element to the end of this list.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::add(
  self : LinkedList[E],
  e : E,
) -> Bool {
  let value = m_linked_list__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_linked_list__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedList::add_all(
  self : LinkedList[E],
  c : T,
) -> Bool {
  let value = m_linked_list__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_linked_list__add_all_int_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"addAll", b"(ILjava/util/Collection;)Z", false,
)

///|
/// Inserts all of the elements in the specified collection into this list, starting at the specified position.
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] LinkedList::add_all_int_collection(
  self : LinkedList[E],
  index : Int32,
  c : T,
) -> Bool {
  let args = m_linked_list__add_all_int_collection.borrow_args(2)
  args.set_i32(0, index)
  let held1 = c.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_linked_list__add_all_int_collection.invoke_bool(self.0, args)
  m_linked_list__add_all_int_collection.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_linked_list__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the beginning of this list.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::add_first(
  self : LinkedList[E],
  e : E,
) -> Unit {
  m_linked_list__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_linked_list__add_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"add", b"(ILjava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the specified position in this list.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::add_int_object(
  self : LinkedList[E],
  index : Int32,
  element : E,
) -> Unit {
  m_linked_list__add_int_object.invoke_void_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
}

///|
let m_linked_list__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// Appends the specified element to the end of this list.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::add_last(
  self : LinkedList[E],
  e : E,
) -> Unit {
  m_linked_list__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_linked_list__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this list.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#clear()>
pub fn[E] LinkedList::clear(self : LinkedList[E]) -> Unit {
  m_linked_list__clear.invoke_void_0(self.0)
}

///|
let m_linked_list__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a shallow copy of this `LinkedList`.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#clone()>
pub fn[E] LinkedList::clone(self : LinkedList[E]) -> @JavaLang.Object {
  let value = m_linked_list__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_linked_list__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this list contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::contains(
  self : LinkedList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_linked_list__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_linked_list__descending_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"descendingIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#descendingIterator()>
pub fn[E] LinkedList::descending_iterator(self : LinkedList[E]) -> Iterator[E] {
  let value = m_linked_list__descending_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_linked_list__element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"element", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head (first element) of this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#element()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::element(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the first element in this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#getFirst()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::first(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the element at the specified position in this list.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#get(int)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::get(
  self : LinkedList[E],
  index : Int32,
) -> E? {
  let value = m_linked_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"indexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::index_of(
  self : LinkedList[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_linked_list__index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_linked_list__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the last element in this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#getLast()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::last(self : LinkedList[E]) -> E? {
  let value = m_linked_list__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"lastIndexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::last_index_of(
  self : LinkedList[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_linked_list__last_index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_linked_list__list_iterator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"listIterator", b"(I)Ljava/util/ListIterator;", false,
)

///|
/// Returns a list-iterator of the elements in this list (in proper sequence), starting at the specified position in the list.
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#listIterator(int)>
pub fn[E] LinkedList::list_iterator_int(
  self : LinkedList[E],
  index : Int32,
) -> ListIterator[E] {
  let value = m_linked_list__list_iterator_int.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_linked_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"<init>", b"()V", false,
)

///|
/// Constructs an empty list.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#LinkedList()>
pub fn[E] LinkedList::new() -> LinkedList[E] {
  let made = m_linked_list__new.invoke_new_0()
  match made {
    Some(obj) => LinkedList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_list__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a list containing the elements of the specified collection, in the order they are returned by the collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#LinkedList(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedList::new_collection(c : T) -> LinkedList[E] {
  let made = m_linked_list__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => LinkedList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_list__offer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"offer", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Adds the specified element as the tail (last element) of this list.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#offer(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::offer(
  self : LinkedList[E],
  e : E,
) -> Bool {
  let value = m_linked_list__offer.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_linked_list__offer_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"offerFirst", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the front of this list.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#offerFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::offer_first(
  self : LinkedList[E],
  e : E,
) -> Bool {
  let value = m_linked_list__offer_first.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_linked_list__offer_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"offerLast", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Inserts the specified element at the end of this list.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#offerLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::offer_last(
  self : LinkedList[E],
  e : E,
) -> Bool {
  let value = m_linked_list__offer_last.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_linked_list__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"peek", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the head (first element) of this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#peek()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::peek(self : LinkedList[E]) -> E? {
  let value = m_linked_list__peek.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__peek_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"peekFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the first element of this list, or returns `null` if this list is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#peekFirst()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::peek_first(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__peek_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__peek_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"peekLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves, but does not remove, the last element of this list, or returns `null` if this list is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#peekLast()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::peek_last(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__peek_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__poll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"poll", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head (first element) of this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#poll()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::poll(self : LinkedList[E]) -> E? {
  let value = m_linked_list__poll.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__poll_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"pollFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the first element of this list, or returns `null` if this list is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#pollFirst()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::poll_first(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__poll_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__poll_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"pollLast", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the last element of this list, or returns `null` if this list is empty.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#pollLast()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::poll_last(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__poll_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__pop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"pop", b"()Ljava/lang/Object;", false,
)

///|
/// Pops an element from the stack represented by this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#pop()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::pop(self : LinkedList[E]) -> E? {
  let value = m_linked_list__pop.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__push : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"push", b"(Ljava/lang/Object;)V", false,
)

///|
/// Pushes an element onto the stack represented by this list.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#push(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::push(
  self : LinkedList[E],
  e : E,
) -> Unit {
  m_linked_list__push.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_linked_list__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"remove", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieves and removes the head (first element) of this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#remove()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::remove(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__remove.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// Removes and returns the first element from this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::remove_first(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__remove_first_occurrence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"removeFirstOccurrence", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element in this list (when traversing the list from head to tail).
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#removeFirstOccurrence(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::remove_first_occurrence(
  self : LinkedList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_linked_list__remove_first_occurrence.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_linked_list__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// Removes the element at the specified position in this list.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#remove(int)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::remove_int(
  self : LinkedList[E],
  index : Int32,
) -> E? {
  let value = m_linked_list__remove_int.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// Removes and returns the last element from this list.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#removeLast()>
pub fn[E : @JniRuntime.JavaObject] LinkedList::remove_last(
  self : LinkedList[E],
) -> E? {
  let value = m_linked_list__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__remove_last_occurrence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"removeLastOccurrence", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the last occurrence of the specified element in this list (when traversing the list from head to tail).
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#removeLastOccurrence(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::remove_last_occurrence(
  self : LinkedList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_linked_list__remove_last_occurrence.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_linked_list__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element from this list, if it is present.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::remove_object(
  self : LinkedList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_linked_list__remove_object.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_linked_list__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"reversed", b"()Ljava/util/LinkedList;", false,
)

///|
/// Modifications to the reversed view are permitted and will be propagated to this list.
/// signature: ()Ljava/util/LinkedList<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#reversed()>
pub fn[E] LinkedList::reversed(
  self : LinkedList[E],
) -> LinkedList[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_list__reversed.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LinkedList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LinkedList::from_jobject(obj)
  }
}

///|
pub fn LinkedList::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_list__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"set", b"(ILjava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Replaces the element at the specified position in this list with the specified element.
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedList::set(
  self : LinkedList[E],
  index : Int32,
  element : E,
) -> E? {
  let value = m_linked_list__set.invoke_obj_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_linked_list__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this list.
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#size()>
pub fn[E] LinkedList::size(self : LinkedList[E]) -> Int32 {
  let value = m_linked_list__size.invoke_i32_0(self.0)
  value
}

///|
let m_linked_list__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this list.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#spliterator()>
pub fn[E] LinkedList::spliterator(self : LinkedList[E]) -> Spliterator[E] {
  let value = m_linked_list__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_linked_list__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element).
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#toArray()>
pub fn[E] LinkedList::to_array(
  self : LinkedList[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_linked_list__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_linked_list__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedList", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/LinkedList#toArray(java.lang.Object[])>
pub fn[E] LinkedList::to_array_array_object(
  self : LinkedList[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_linked_list__to_array_array_object.invoke_obj_obj(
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
pub fn[T : @JniRuntime.JavaObject, E] LinkedList::cast(
  obj : T,
) -> LinkedList[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an iterator over the elements in this list (in proper sequence).
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#iterator()>
pub fn[E] LinkedList::iterator(self : LinkedList[E]) -> Iterator[E] {
  let super_ : AbstractSequentialList[E] = AbstractSequentialList::from_jobject(
    self.0,
  )
  super_.iterator()
}

///|
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#listIterator()>
pub fn[E] LinkedList::list_iterator(self : LinkedList[E]) -> ListIterator[E] {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.list_iterator()
}

///|
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#subList(int,%20int)>
pub fn[E] LinkedList::sub_list(
  self : LinkedList[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.sub_list(from_index, to_index)
}

///|
/// Compares the specified object with this list for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedList::equals(
  self : LinkedList[E],
  o : T?,
) -> Bool {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this list.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#hashCode()>
pub fn[E] LinkedList::hash_code(self : LinkedList[E]) -> Int32 {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Removes from this list all of the elements whose index is between `fromIndex`, inclusive, and `toIndex`, exclusive.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#removeRange(int,%20int)>
pub fn[E] LinkedList::remove_range(
  self : LinkedList[E],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.remove_range(from_index, to_index)
}

///|
/// Returns `true` if this list contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/List#isEmpty()>
pub fn[E] LinkedList::is_empty(self : LinkedList[E]) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this list contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedList::contains_all(
  self : LinkedList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Removes from this list all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedList::remove_all(
  self : LinkedList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Retains only the elements in this list that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedList::retain_all(
  self : LinkedList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Replaces each element of this list with the result of applying the operator to that element.
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] LinkedList::replace_all(
  self : LinkedList[E],
  operator : T,
) -> Unit {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.replace_all(operator)
}

///|
/// Sorts this list according to the order induced by the specified `Comparator`.
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] LinkedList::sort(
  self : LinkedList[E],
  c : T?,
) -> Unit {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.sort(c)
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] LinkedList::to_array_int_function(
  self : LinkedList[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] LinkedList::remove_if(
  self : LinkedList[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] LinkedList::stream(self : LinkedList[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] LinkedList::parallel_stream(
  self : LinkedList[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] LinkedList::for_each(
  self : LinkedList[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] LinkedList::to_string_(self : LinkedList[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] LinkedList::iter(
  self : LinkedList[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
