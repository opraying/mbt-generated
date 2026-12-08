///|
/// Resizable-array implementation of the `List` interface.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractList<TE;>;Ljava/util/List<TE;>;Ljava/util/RandomAccess;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList>
/// java: java.util.ArrayList
pub struct ArrayList[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for ArrayList[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for ArrayList[E] with fn from_jobject(obj) {
  ArrayList(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for ArrayList[E] with fn static_class_name() {
  Some(b"java/util/ArrayList")
}

///|
pub impl[E] Eq for ArrayList[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for ArrayList[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for ArrayList[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayList with Eq::{equal, not_equal}

///|
pub extend ArrayList with Hash::{hash_combine, hash}

///|
pub extend ArrayList with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for ArrayList[E] with fn to_repr(self) {
  @debug.Repr::opaque_("ArrayList", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArrayList with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayList {
  fn as_array_list(Self) -> ArrayList[@JniRuntime.JObject]
}

///|
pub impl[E] IsArrayList for ArrayList[E] with fn as_array_list(self) {
  ArrayList::from_jobject(self.0)
}

///|
pub extend ArrayList with IsArrayList::{as_array_list}

///|
pub impl[E] @JavaIo.IsSerializable for ArrayList[E] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ArrayList with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for ArrayList[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend ArrayList with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for ArrayList[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend ArrayList with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for ArrayList[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArrayList with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for ArrayList[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend ArrayList with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractList for ArrayList[E] with fn as_abstract_list(self) {
  AbstractList::from_jobject(self.0)
}

///|
pub extend ArrayList with IsAbstractList::{as_abstract_list}

///|
pub impl[E] IsCollection for ArrayList[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend ArrayList with IsCollection::{as_collection}

///|
pub impl[E] IsList for ArrayList[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend ArrayList with IsList::{as_list}

///|
pub impl[E] IsRandomAccess for ArrayList[E] with fn as_random_access(self) {
  RandomAccess::from_jobject(self.0)
}

///|
pub extend ArrayList with IsRandomAccess::{as_random_access}

///|
pub impl[E] IsSequencedCollection for ArrayList[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend ArrayList with IsSequencedCollection::{as_sequenced_collection}

///|
let m_array_list__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Appends the specified element to the end of this list.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::add(
  self : ArrayList[E],
  e : E,
) -> Bool {
  let value = m_array_list__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_array_list__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's Iterator.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayList::add_all(
  self : ArrayList[E],
  c : T,
) -> Bool {
  let value = m_array_list__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_list__add_all_int_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"addAll", b"(ILjava/util/Collection;)Z", false,
)

///|
/// Inserts all of the elements in the specified collection into this list, starting at the specified position.
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] ArrayList::add_all_int_collection(
  self : ArrayList[E],
  index : Int32,
  c : T,
) -> Bool {
  let args = m_array_list__add_all_int_collection.borrow_args(2)
  args.set_i32(0, index)
  let held1 = c.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_array_list__add_all_int_collection.invoke_bool(self.0, args)
  m_array_list__add_all_int_collection.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_array_list__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::add_first(
  self : ArrayList[E],
  element : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_array_list__add_first.invoke_void_obj(self.0, element.as_jobject())
}

///|
pub fn ArrayList::add_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_array_list__add_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"add", b"(ILjava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the specified position in this list.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::add_int_object(
  self : ArrayList[E],
  index : Int32,
  element : E,
) -> Unit {
  m_array_list__add_int_object.invoke_void_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
}

///|
let m_array_list__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::add_last(
  self : ArrayList[E],
  element : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_array_list__add_last.invoke_void_obj(self.0, element.as_jobject())
}

///|
pub fn ArrayList::add_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_array_list__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this list.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#clear()>
pub fn[E] ArrayList::clear(self : ArrayList[E]) -> Unit {
  m_array_list__clear.invoke_void_0(self.0)
}

///|
let m_array_list__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a shallow copy of this `ArrayList` instance.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#clone()>
pub fn[E] ArrayList::clone(self : ArrayList[E]) -> @JavaLang.Object {
  let value = m_array_list__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_array_list__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this list contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayList::contains(
  self : ArrayList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_list__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_list__ensure_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"ensureCapacity", b"(I)V", false,
)

///|
/// Increases the capacity of this `ArrayList` instance, if necessary, to ensure that it can hold at least the number of elements specified by the minimum capacity argument.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#ensureCapacity(int)>
pub fn[E] ArrayList::ensure_capacity(
  self : ArrayList[E],
  min_capacity : Int32,
) -> Unit {
  m_array_list__ensure_capacity.invoke_void_i32(self.0, min_capacity)
}

///|
let m_array_list__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayList::equals(
  self : ArrayList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_list__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_list__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#getFirst()>
pub fn[E : @JniRuntime.JavaObject] ArrayList::first(
  self : ArrayList[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_array_list__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn ArrayList::first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_array_list__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] ArrayList::for_each(
  self : ArrayList[E],
  action : T,
) -> Unit {
  m_array_list__for_each.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_array_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the element at the specified position in this list.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#get(int)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::get(
  self : ArrayList[E],
  index : Int32,
) -> E? {
  let value = m_array_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_list__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#hashCode()>
pub fn[E] ArrayList::hash_code(self : ArrayList[E]) -> Int32 {
  let value = m_array_list__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_array_list__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"indexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayList::index_of(
  self : ArrayList[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_list__index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_array_list__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this list contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#isEmpty()>
pub fn[E] ArrayList::is_empty(self : ArrayList[E]) -> Bool {
  let value = m_array_list__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_array_list__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this list in proper sequence.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#iterator()>
pub fn[E] ArrayList::iterator(self : ArrayList[E]) -> Iterator[E] {
  let value = m_array_list__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_array_list__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#getLast()>
pub fn[E : @JniRuntime.JavaObject] ArrayList::last(
  self : ArrayList[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_array_list__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn ArrayList::last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_array_list__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"lastIndexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayList::last_index_of(
  self : ArrayList[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_list__last_index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_array_list__list_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"listIterator", b"()Ljava/util/ListIterator;", false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence).
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#listIterator()>
pub fn[E] ArrayList::list_iterator(self : ArrayList[E]) -> ListIterator[E] {
  let value = m_array_list__list_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_array_list__list_iterator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"listIterator", b"(I)Ljava/util/ListIterator;", false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#listIterator(int)>
pub fn[E] ArrayList::list_iterator_int(
  self : ArrayList[E],
  index : Int32,
) -> ListIterator[E] {
  let value = m_array_list__list_iterator_int.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_array_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"<init>", b"()V", false,
)

///|
/// Constructs an empty list with an initial capacity of ten.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#ArrayList()>
pub fn[E] ArrayList::new() -> ArrayList[E] {
  let made = m_array_list__new.invoke_new_0()
  match made {
    Some(obj) => ArrayList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_list__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a list containing the elements of the specified collection, in the order they are returned by the collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#ArrayList(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayList::new_collection(c : T) -> ArrayList[E] {
  let made = m_array_list__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => ArrayList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_list__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"<init>", b"(I)V", false,
)

///|
/// Constructs an empty list with the specified initial capacity.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#ArrayList(int)>
pub fn[E] ArrayList::new_int(initial_capacity : Int32) -> ArrayList[E] {
  let made = m_array_list__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => ArrayList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_list__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element from this list, if it is present.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArrayList::remove(
  self : ArrayList[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_list__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_list__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Removes from this list all of its elements that are contained in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayList::remove_all(
  self : ArrayList[E],
  c : T,
) -> Bool {
  let value = m_array_list__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_list__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] ArrayList::remove_first(
  self : ArrayList[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_array_list__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn ArrayList::remove_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_array_list__remove_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"removeIf", b"(Ljava/util/function/Predicate;)Z", false,
)

///|
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] ArrayList::remove_if(
  self : ArrayList[E],
  filter : T,
) -> Bool {
  let value = m_array_list__remove_if.invoke_bool_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  value
}

///|
let m_array_list__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// Removes the element at the specified position in this list.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#remove(int)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::remove_int(
  self : ArrayList[E],
  index : Int32,
) -> E? {
  let value = m_array_list__remove_int.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_list__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#removeLast()>
pub fn[E : @JniRuntime.JavaObject] ArrayList::remove_last(
  self : ArrayList[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_array_list__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn ArrayList::remove_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_array_list__remove_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"removeRange", b"(II)V", false,
)

///|
/// Removes from this list all of the elements whose index is between `fromIndex`, inclusive, and `toIndex`, exclusive.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#removeRange(int,%20int)>
pub fn[E] ArrayList::remove_range(
  self : ArrayList[E],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_array_list__remove_range.invoke_void_i32_i32(self.0, from_index, to_index)
}

///|
let m_array_list__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"replaceAll", b"(Ljava/util/function/UnaryOperator;)V",
  false,
)

///|
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] ArrayList::replace_all(
  self : ArrayList[E],
  operator : T,
) -> Unit {
  m_array_list__replace_all.invoke_void_obj(
    self.0,
    operator.as_unary_operator().as_jobject(),
  )
}

///|
let m_array_list__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Retains only the elements in this list that are contained in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayList::retain_all(
  self : ArrayList[E],
  c : T,
) -> Bool {
  let value = m_array_list__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_list__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"set", b"(ILjava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Replaces the element at the specified position in this list with the specified element.
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArrayList::set(
  self : ArrayList[E],
  index : Int32,
  element : E,
) -> E? {
  let value = m_array_list__set.invoke_obj_i32_obj(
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
let m_array_list__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this list.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#size()>
pub fn[E] ArrayList::size(self : ArrayList[E]) -> Int32 {
  let value = m_array_list__size.invoke_i32_0(self.0)
  value
}

///|
let m_array_list__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"sort", b"(Ljava/util/Comparator;)V", false,
)

///|
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] ArrayList::sort(
  self : ArrayList[E],
  c : T?,
) -> Unit {
  let held0 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  m_array_list__sort.invoke_void_obj(self.0, held0)
}

///|
let m_array_list__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this list.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#spliterator()>
pub fn[E] ArrayList::spliterator(self : ArrayList[E]) -> Spliterator[E] {
  let value = m_array_list__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_array_list__sub_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"subList", b"(II)Ljava/util/List;", false,
)

///|
/// Returns a view of the portion of this list between the specified `fromIndex`, inclusive, and `toIndex`, exclusive.
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#subList(int,%20int)>
pub fn[E] ArrayList::sub_list(
  self : ArrayList[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let value = m_array_list__sub_list.invoke_obj_i32_i32(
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
let m_array_list__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element).
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#toArray()>
pub fn[E] ArrayList::to_array(
  self : ArrayList[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_array_list__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_array_list__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#toArray(java.lang.Object[])>
pub fn[E] ArrayList::to_array_array_object(
  self : ArrayList[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_array_list__to_array_array_object.invoke_obj_obj(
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
let m_array_list__trim_to_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ArrayList", b"trimToSize", b"()V", false,
)

///|
/// Trims the capacity of this `ArrayList` instance to be the list's current size.
/// Docs: <https://developer.android.com/reference/java/util/ArrayList#trimToSize()>
pub fn[E] ArrayList::trim_to_size(self : ArrayList[E]) -> Unit {
  m_array_list__trim_to_size.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject, E] ArrayList::cast(obj : T) -> ArrayList[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this list contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] ArrayList::contains_all(
  self : ArrayList[E],
  c : T,
) -> Bool {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// signature: ()Ljava/util/List<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#reversed()>
pub fn[E] ArrayList::reversed(
  self : ArrayList[E],
) -> List[E] raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.reversed()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] ArrayList::to_array_int_function(
  self : ArrayList[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] ArrayList::stream(self : ArrayList[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] ArrayList::parallel_stream(
  self : ArrayList[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] ArrayList::to_string_(self : ArrayList[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] ArrayList::iter(
  self : ArrayList[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
