///|
/// This class provides a skeletal implementation of the `List` interface to minimize the effort required to implement this interface backed by a "sequential access" data store (such as
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractList<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList>
/// java: java.util.AbstractSequentialList
pub struct AbstractSequentialList[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for AbstractSequentialList[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractSequentialList[E] with fn from_jobject(
  obj,
) {
  AbstractSequentialList(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractSequentialList[E] with fn static_class_name() {
  Some(b"java/util/AbstractSequentialList")
}

///|
pub impl[E] Eq for AbstractSequentialList[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for AbstractSequentialList[E] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for AbstractSequentialList[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractSequentialList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractSequentialList with Eq::{equal, not_equal}

///|
pub extend AbstractSequentialList with Hash::{hash_combine, hash}

///|
pub extend AbstractSequentialList with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for AbstractSequentialList[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractSequentialList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractSequentialList with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractSequentialList {
  fn as_abstract_sequential_list(Self) -> AbstractSequentialList[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[E] IsAbstractSequentialList for AbstractSequentialList[E] with fn as_abstract_sequential_list(
  self,
) {
  AbstractSequentialList::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with IsAbstractSequentialList::{
  as_abstract_sequential_list,
}

///|
pub impl[E] @JavaLang.IsIterable for AbstractSequentialList[E] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for AbstractSequentialList[E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for AbstractSequentialList[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with IsAbstractCollection::{
  as_abstract_collection,
}

///|
pub impl[E] IsAbstractList for AbstractSequentialList[E] with fn as_abstract_list(
  self,
) {
  AbstractList::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with IsAbstractList::{as_abstract_list}

///|
pub impl[E] IsCollection for AbstractSequentialList[E] with fn as_collection(
  self,
) {
  Collection::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with IsCollection::{as_collection}

///|
pub impl[E] IsList for AbstractSequentialList[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with IsList::{as_list}

///|
pub impl[E] IsSequencedCollection for AbstractSequentialList[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend AbstractSequentialList with IsSequencedCollection::{
  as_sequenced_collection,
}

///|
let m_abstract_sequential_list__add_all_int_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"addAll", b"(ILjava/util/Collection;)Z",
  false,
)

///|
/// Inserts all of the elements in the specified collection into this list at the specified position (optional operation).
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSequentialList::add_all_int_collection(
  self : AbstractSequentialList[E],
  index : Int32,
  c : T,
) -> Bool {
  let args = m_abstract_sequential_list__add_all_int_collection.borrow_args(2)
  args.set_i32(0, index)
  let held1 = c.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_abstract_sequential_list__add_all_int_collection.invoke_bool(
    self.0,
    args,
  )
  m_abstract_sequential_list__add_all_int_collection.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_abstract_sequential_list__add_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"add", b"(ILjava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the specified position in this list (optional operation).
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::add_int_object(
  self : AbstractSequentialList[E],
  index : Int32,
  element : E,
) -> Unit {
  m_abstract_sequential_list__add_int_object.invoke_void_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
}

///|
let m_abstract_sequential_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the element at the specified position in this list.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#get(int)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::get(
  self : AbstractSequentialList[E],
  index : Int32,
) -> E? {
  let value = m_abstract_sequential_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_abstract_sequential_list__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this list (in proper sequence).
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#iterator()>
pub fn[E] AbstractSequentialList::iterator(
  self : AbstractSequentialList[E],
) -> Iterator[E] {
  let value = m_abstract_sequential_list__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_abstract_sequential_list__list_iterator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"listIterator", b"(I)Ljava/util/ListIterator;",
  false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence).
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#listIterator(int)>
pub fn[E] AbstractSequentialList::list_iterator_int(
  self : AbstractSequentialList[E],
  index : Int32,
) -> ListIterator[E] {
  let value = m_abstract_sequential_list__list_iterator_int.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_abstract_sequential_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#AbstractSequentialList()>
pub fn[E] AbstractSequentialList::new() -> AbstractSequentialList[E] {
  let made = m_abstract_sequential_list__new.invoke_new_0()
  match made {
    Some(obj) => AbstractSequentialList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractSequentialList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_sequential_list__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// Removes the element at the specified position in this list (optional operation).
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#remove(int)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::remove_int(
  self : AbstractSequentialList[E],
  index : Int32,
) -> E? {
  let value = m_abstract_sequential_list__remove_int.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_abstract_sequential_list__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSequentialList", b"set", b"(ILjava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Replaces the element at the specified position in this list with the specified element (optional operation).
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSequentialList#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::set(
  self : AbstractSequentialList[E],
  index : Int32,
  element : E,
) -> E? {
  let value = m_abstract_sequential_list__set.invoke_obj_i32_obj(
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
pub fn[T : @JniRuntime.JavaObject, E] AbstractSequentialList::cast(
  obj : T,
) -> AbstractSequentialList[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Appends the specified element to the end of this list (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::add(
  self : AbstractSequentialList[E],
  e : E,
) -> Bool {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.add(e)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSequentialList::index_of(
  self : AbstractSequentialList[E],
  o : T?,
) -> Int32 {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.index_of(o)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSequentialList::last_index_of(
  self : AbstractSequentialList[E],
  o : T?,
) -> Int32 {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.last_index_of(o)
}

///|
/// Removes all of the elements from this list (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#clear()>
pub fn[E] AbstractSequentialList::clear(
  self : AbstractSequentialList[E],
) -> Unit {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.clear()
}

///|
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#listIterator()>
pub fn[E] AbstractSequentialList::list_iterator(
  self : AbstractSequentialList[E],
) -> ListIterator[E] {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.list_iterator()
}

///|
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#subList(int,%20int)>
pub fn[E] AbstractSequentialList::sub_list(
  self : AbstractSequentialList[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.sub_list(from_index, to_index)
}

///|
/// Compares the specified object with this list for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSequentialList::equals(
  self : AbstractSequentialList[E],
  o : T?,
) -> Bool {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this list.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#hashCode()>
pub fn[E] AbstractSequentialList::hash_code(
  self : AbstractSequentialList[E],
) -> Int32 {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Removes from this list all of the elements whose index is between `fromIndex`, inclusive, and `toIndex`, exclusive.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#removeRange(int,%20int)>
pub fn[E] AbstractSequentialList::remove_range(
  self : AbstractSequentialList[E],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let super_ : AbstractList[E] = AbstractList::from_jobject(self.0)
  super_.remove_range(from_index, to_index)
}

///|
/// Returns the number of elements in this list.
/// Docs: <https://developer.android.com/reference/java/util/List#size()>
pub fn[E] AbstractSequentialList::size(
  self : AbstractSequentialList[E],
) -> Int32 {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this list contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/List#isEmpty()>
pub fn[E] AbstractSequentialList::is_empty(
  self : AbstractSequentialList[E],
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this list contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/List#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSequentialList::contains(
  self : AbstractSequentialList[E],
  o : T?,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element).
/// Docs: <https://developer.android.com/reference/java/util/List#toArray()>
pub fn[E] AbstractSequentialList::to_array(
  self : AbstractSequentialList[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/List#toArray(java.lang.Object[])>
pub fn[E] AbstractSequentialList::to_array_array_object(
  self : AbstractSequentialList[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Removes the first occurrence of the specified element from this list, if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/List#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSequentialList::remove(
  self : AbstractSequentialList[E],
  o : T?,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Returns `true` if this list contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSequentialList::contains_all(
  self : AbstractSequentialList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSequentialList::add_all(
  self : AbstractSequentialList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Removes from this list all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSequentialList::remove_all(
  self : AbstractSequentialList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Retains only the elements in this list that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSequentialList::retain_all(
  self : AbstractSequentialList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Replaces each element of this list with the result of applying the operator to that element.
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] AbstractSequentialList::replace_all(
  self : AbstractSequentialList[E],
  operator : T,
) -> Unit {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.replace_all(operator)
}

///|
/// Sorts this list according to the order induced by the specified `Comparator`.
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] AbstractSequentialList::sort(
  self : AbstractSequentialList[E],
  c : T?,
) -> Unit {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.sort(c)
}

///|
/// Creates a `Spliterator` over the elements in this list.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List#spliterator()>
pub fn[E] AbstractSequentialList::spliterator(
  self : AbstractSequentialList[E],
) -> Spliterator[E] {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.spliterator()
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::add_first(
  self : AbstractSequentialList[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_first(e)
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::add_last(
  self : AbstractSequentialList[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_last(e)
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getFirst()>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::first(
  self : AbstractSequentialList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getLast()>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::last(
  self : AbstractSequentialList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.last()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::remove_first(
  self : AbstractSequentialList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeLast()>
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::remove_last(
  self : AbstractSequentialList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_last()
}

///|
/// signature: ()Ljava/util/List<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#reversed()>
pub fn[E] AbstractSequentialList::reversed(
  self : AbstractSequentialList[E],
) -> List[E] raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.reversed()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] AbstractSequentialList::to_array_int_function(
  self : AbstractSequentialList[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] AbstractSequentialList::remove_if(
  self : AbstractSequentialList[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] AbstractSequentialList::stream(
  self : AbstractSequentialList[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] AbstractSequentialList::parallel_stream(
  self : AbstractSequentialList[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] AbstractSequentialList::for_each(
  self : AbstractSequentialList[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] AbstractSequentialList::to_string_(
  self : AbstractSequentialList[E],
) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] AbstractSequentialList::iter(
  self : AbstractSequentialList[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
