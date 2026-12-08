///|
/// This class provides a skeletal implementation of the `List` interface to minimize the effort required to implement this interface backed by a "random access" data store (such as an
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractCollection<TE;>;Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList>
/// java: java.util.AbstractList
pub struct AbstractList[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for AbstractList[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractList[E] with fn from_jobject(obj) {
  AbstractList(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractList[E] with fn static_class_name() {
  Some(b"java/util/AbstractList")
}

///|
pub impl[E] Eq for AbstractList[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for AbstractList[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for AbstractList[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractList with Eq::{equal, not_equal}

///|
pub extend AbstractList with Hash::{hash_combine, hash}

///|
pub extend AbstractList with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for AbstractList[E] with fn to_repr(self) {
  @debug.Repr::opaque_("AbstractList", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AbstractList with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractList {
  fn as_abstract_list(Self) -> AbstractList[@JniRuntime.JObject]
}

///|
pub impl[E] IsAbstractList for AbstractList[E] with fn as_abstract_list(self) {
  AbstractList::from_jobject(self.0)
}

///|
pub extend AbstractList with IsAbstractList::{as_abstract_list}

///|
pub impl[E] @JavaLang.IsIterable for AbstractList[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AbstractList with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for AbstractList[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractList with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for AbstractList[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend AbstractList with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsCollection for AbstractList[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend AbstractList with IsCollection::{as_collection}

///|
pub impl[E] IsList for AbstractList[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend AbstractList with IsList::{as_list}

///|
pub impl[E] IsSequencedCollection for AbstractList[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend AbstractList with IsSequencedCollection::{as_sequenced_collection}

///|
let f_abstract_list__mod_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/AbstractList", b"modCount", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#modCount>
pub fn[E] AbstractList::get_mod_count(self : AbstractList[E]) -> Int32 {
  f_abstract_list__mod_count.get_i32(self.0)
}

///|
pub fn[E] AbstractList::set_mod_count(
  self : AbstractList[E],
  value : Int32,
) -> Unit {
  f_abstract_list__mod_count.set_i32(self.0, value)
}

///|
let m_abstract_list__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Appends the specified element to the end of this list (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::add(
  self : AbstractList[E],
  e : E,
) -> Bool {
  let value = m_abstract_list__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_abstract_list__add_all_int_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"addAll", b"(ILjava/util/Collection;)Z", false,
)

///|
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] AbstractList::add_all_int_collection(
  self : AbstractList[E],
  index : Int32,
  c : T,
) -> Bool {
  let args = m_abstract_list__add_all_int_collection.borrow_args(2)
  args.set_i32(0, index)
  let held1 = c.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_abstract_list__add_all_int_collection.invoke_bool(self.0, args)
  m_abstract_list__add_all_int_collection.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_abstract_list__add_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"add", b"(ILjava/lang/Object;)V", false,
)

///|
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::add_int_object(
  self : AbstractList[E],
  index : Int32,
  element : E,
) -> Unit {
  m_abstract_list__add_int_object.invoke_void_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
}

///|
let m_abstract_list__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this list (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#clear()>
pub fn[E] AbstractList::clear(self : AbstractList[E]) -> Unit {
  m_abstract_list__clear.invoke_void_0(self.0)
}

///|
let m_abstract_list__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this list for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractList::equals(
  self : AbstractList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_list__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#get(int)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::get(
  self : AbstractList[E],
  index : Int32,
) -> E? {
  let value = m_abstract_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_abstract_list__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this list.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#hashCode()>
pub fn[E] AbstractList::hash_code(self : AbstractList[E]) -> Int32 {
  let value = m_abstract_list__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_list__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"indexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractList::index_of(
  self : AbstractList[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_list__index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_abstract_list__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this list in proper sequence.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#iterator()>
pub fn[E] AbstractList::iterator(self : AbstractList[E]) -> Iterator[E] {
  let value = m_abstract_list__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_abstract_list__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"lastIndexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractList::last_index_of(
  self : AbstractList[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_list__last_index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_abstract_list__list_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"listIterator", b"()Ljava/util/ListIterator;", false,
)

///|
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#listIterator()>
pub fn[E] AbstractList::list_iterator(
  self : AbstractList[E],
) -> ListIterator[E] {
  let value = m_abstract_list__list_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_abstract_list__list_iterator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"listIterator", b"(I)Ljava/util/ListIterator;", false,
)

///|
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#listIterator(int)>
pub fn[E] AbstractList::list_iterator_int(
  self : AbstractList[E],
  index : Int32,
) -> ListIterator[E] {
  let value = m_abstract_list__list_iterator_int.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_abstract_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#AbstractList()>
pub fn[E] AbstractList::new() -> AbstractList[E] {
  let made = m_abstract_list__new.invoke_new_0()
  match made {
    Some(obj) => AbstractList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_list__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#remove(int)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::remove_int(
  self : AbstractList[E],
  index : Int32,
) -> E? {
  let value = m_abstract_list__remove_int.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_abstract_list__remove_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"removeRange", b"(II)V", false,
)

///|
/// Removes from this list all of the elements whose index is between `fromIndex`, inclusive, and `toIndex`, exclusive.
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#removeRange(int,%20int)>
pub fn[E] AbstractList::remove_range(
  self : AbstractList[E],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_abstract_list__remove_range.invoke_void_i32_i32(
    self.0,
    from_index,
    to_index,
  )
}

///|
let m_abstract_list__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"set", b"(ILjava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::set(
  self : AbstractList[E],
  index : Int32,
  element : E,
) -> E? {
  let value = m_abstract_list__set.invoke_obj_i32_obj(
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
let m_abstract_list__sub_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractList", b"subList", b"(II)Ljava/util/List;", false,
)

///|
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractList#subList(int,%20int)>
pub fn[E] AbstractList::sub_list(
  self : AbstractList[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let value = m_abstract_list__sub_list.invoke_obj_i32_i32(
    self.0,
    from_index,
    to_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] AbstractList::cast(
  obj : T,
) -> AbstractList[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#size()>
pub fn[E] AbstractList::size(self : AbstractList[E]) -> Int32 {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.size()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#isEmpty()>
pub fn[E] AbstractList::is_empty(self : AbstractList[E]) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractList::contains(
  self : AbstractList[E],
  o : T?,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray()>
pub fn[E] AbstractList::to_array(
  self : AbstractList[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_array()
}

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray(java.lang.Object[])>
pub fn[E] AbstractList::to_array_array_object(
  self : AbstractList[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractList::remove(
  self : AbstractList[E],
  o : T?,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.remove(o)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractList::contains_all(
  self : AbstractList[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractList::add_all(
  self : AbstractList[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractList::remove_all(
  self : AbstractList[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractList::retain_all(
  self : AbstractList[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] AbstractList::to_string_(self : AbstractList[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] AbstractList::to_array_int_function(
  self : AbstractList[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] AbstractList::remove_if(
  self : AbstractList[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] AbstractList::spliterator(self : AbstractList[E]) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] AbstractList::stream(
  self : AbstractList[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] AbstractList::parallel_stream(
  self : AbstractList[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] AbstractList::for_each(
  self : AbstractList[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Replaces each element of this list with the result of applying the operator to that element.
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] AbstractList::replace_all(
  self : AbstractList[E],
  operator : T,
) -> Unit {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.replace_all(operator)
}

///|
/// Sorts this list according to the order induced by the specified `Comparator`.
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] AbstractList::sort(
  self : AbstractList[E],
  c : T?,
) -> Unit {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.sort(c)
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::add_first(
  self : AbstractList[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_first(e)
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractList::add_last(
  self : AbstractList[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_last(e)
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getFirst()>
pub fn[E : @JniRuntime.JavaObject] AbstractList::first(
  self : AbstractList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getLast()>
pub fn[E : @JniRuntime.JavaObject] AbstractList::last(
  self : AbstractList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.last()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] AbstractList::remove_first(
  self : AbstractList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeLast()>
pub fn[E : @JniRuntime.JavaObject] AbstractList::remove_last(
  self : AbstractList[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_last()
}

///|
/// signature: ()Ljava/util/List<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#reversed()>
pub fn[E] AbstractList::reversed(
  self : AbstractList[E],
) -> List[E] raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.reversed()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] AbstractList::iter(
  self : AbstractList[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
