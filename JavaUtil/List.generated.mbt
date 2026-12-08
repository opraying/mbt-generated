///|
/// An ordered collection, where the user has precise control over where in the list each element is inserted.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/SequencedCollection<TE;>;Ljava/util/Collection<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List>
/// java: java.util.List
pub struct List[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for List[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for List[E] with fn from_jobject(obj) {
  List(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for List[E] with fn static_class_name() {
  Some(b"java/util/List")
}

///|
pub impl[E] Eq for List[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for List[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for List[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend List with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend List with Eq::{equal, not_equal}

///|
pub extend List with Hash::{hash_combine, hash}

///|
pub extend List with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for List[E] with fn to_repr(self) {
  @debug.Repr::opaque_("List", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend List with @debug.Debug::{to_repr}

///|
pub(open) trait IsList {
  fn as_list(Self) -> List[@JniRuntime.JObject]
}

///|
pub impl[E] IsList for List[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend List with IsList::{as_list}

///|
pub impl[E] @JavaLang.IsIterable for List[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend List with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for List[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend List with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for List[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend List with IsCollection::{as_collection}

///|
pub impl[E] IsSequencedCollection for List[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend List with IsSequencedCollection::{as_sequenced_collection}

///|
let m_list__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Appends the specified element to the end of this list (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::add(self : List[E], e : E) -> Bool {
  let value = m_list__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_list__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] List::add_all(self : List[E], c : T) -> Bool {
  let value = m_list__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_list__add_all_int_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"addAll", b"(ILjava/util/Collection;)Z", false,
)

///|
/// Inserts all of the elements in the specified collection into this list at the specified position (optional operation).
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] List::add_all_int_collection(
  self : List[E],
  index : Int32,
  c : T,
) -> Bool {
  let args = m_list__add_all_int_collection.borrow_args(2)
  args.set_i32(0, index)
  let held1 = c.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_list__add_all_int_collection.invoke_bool(self.0, args)
  m_list__add_all_int_collection.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_list__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::add_first(
  self : List[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_list__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn List::add_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__add_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"add", b"(ILjava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the specified position in this list (optional operation).
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/List#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::add_int_object(
  self : List[E],
  index : Int32,
  element : E,
) -> Unit {
  m_list__add_int_object.invoke_void_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
}

///|
let m_list__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::add_last(
  self : List[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_list__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn List::add_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this list (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/List#clear()>
pub fn[E] List::clear(self : List[E]) -> Unit {
  m_list__clear.invoke_void_0(self.0)
}

///|
let m_list__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this list contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/List#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] List::contains(
  self : List[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_list__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_list__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"containsAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Returns `true` if this list contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] List::contains_all(self : List[E], c : T) -> Bool {
  let value = m_list__contains_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_list__copy_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"copyOf", b"(Ljava/util/Collection;)Ljava/util/List;", true,
)

///|
/// Returns an unmodifiable List containing the elements of the given Collection, in its iteration order.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/Collection<+TE;>;)Ljava/util/List<TE;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#copyOf(java.util.Collection)>
pub fn[T : IsCollection] List::copy_of(
  coll : T,
) -> List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_list__copy_of.invoke_static_obj_obj(
    coll.as_collection().as_jobject(),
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
pub fn List::copy_of_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_list__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this list for equality.
/// Docs: <https://developer.android.com/reference/java/util/List#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] List::equals(self : List[E], o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_list__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_list__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getFirst()>
pub fn[E : @JniRuntime.JavaObject] List::first(
  self : List[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_list__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn List::first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the element at the specified position in this list.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/List#get(int)>
pub fn[E : @JniRuntime.JavaObject] List::get(
  self : List[E],
  index : Int32,
) -> E? {
  let value = m_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_list__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this list.
/// Docs: <https://developer.android.com/reference/java/util/List#hashCode()>
pub fn[E] List::hash_code(self : List[E]) -> Int32 {
  let value = m_list__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_list__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"indexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/List#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] List::index_of(
  self : List[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_list__index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_list__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this list contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/List#isEmpty()>
pub fn[E] List::is_empty(self : List[E]) -> Bool {
  let value = m_list__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_list__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this list in proper sequence.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List#iterator()>
pub fn[E] List::iterator(self : List[E]) -> Iterator[E] {
  let value = m_list__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_list__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getLast()>
pub fn[E : @JniRuntime.JavaObject] List::last(
  self : List[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_list__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn List::last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"lastIndexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/List#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] List::last_index_of(
  self : List[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_list__last_index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_list__list_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"listIterator", b"()Ljava/util/ListIterator;", false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence).
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List#listIterator()>
pub fn[E] List::list_iterator(self : List[E]) -> ListIterator[E] {
  let value = m_list__list_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_list__list_iterator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"listIterator", b"(I)Ljava/util/ListIterator;", false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List#listIterator(int)>
pub fn[E] List::list_iterator_int(
  self : List[E],
  index : Int32,
) -> ListIterator[E] {
  let value = m_list__list_iterator_int.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_list__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"()Ljava/util/List;", true,
)

///|
/// Returns an unmodifiable list containing zero elements.
/// signature: <E:Ljava/lang/Object;>()Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of()>
pub fn[E] List::of() -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_list__of.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"([Ljava/lang/Object;)Ljava/util/List;", true,
)

///|
/// Returns an unmodifiable list containing an arbitrary number of elements.
/// signature: <E:Ljava/lang/Object;>([TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object[])>
pub fn List::of_array_object(
  elements : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_list__of_array_object.invoke_static_obj_obj(
    elements.as_jobject(),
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
pub fn List::of_array_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;)Ljava/util/List;", true,
)

///|
/// Returns an unmodifiable list containing one element.
/// signature: <E:Ljava/lang/Object;>(TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object(
  e1 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_list__of_object.invoke_static_obj_obj(e1.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing two elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object(
  e1 : E,
  e2 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object.borrow_args(2)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let value = m_list__of_object_object.invoke_static_obj(args)
  m_list__of_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing three elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object.borrow_args(3)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let value = m_list__of_object_object_object.invoke_static_obj(args)
  m_list__of_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing four elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object.borrow_args(4)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let value = m_list__of_object_object_object_object.invoke_static_obj(args)
  m_list__of_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing five elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object_object.borrow_args(5)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let value = m_list__of_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_list__of_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing six elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object_object_object.borrow_args(6)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let value = m_list__of_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_list__of_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing seven elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object_object_object_object.borrow_args(
    7,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let value = m_list__of_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_list__of_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing eight elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
  e8 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object_object_object_object_object.borrow_args(
    8,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let held7 = e8.as_jobject()
  args.set_obj(7, held7)
  let value = m_list__of_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_list__of_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing nine elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
  e8 : E,
  e9 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object_object_object_object_object_object.borrow_args(
    9,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let held7 = e8.as_jobject()
  args.set_obj(7, held7)
  let held8 = e9.as_jobject()
  args.set_obj(8, held8)
  let value = m_list__of_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_list__of_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__of_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;",
  true,
)

///|
/// Returns an unmodifiable list containing ten elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;TE;TE;TE;)Ljava/util/List<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::of_object_object_object_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
  e8 : E,
  e9 : E,
  e10 : E,
) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_list__of_object_object_object_object_object_object_object_object_object_object.borrow_args(
    10,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let held7 = e8.as_jobject()
  args.set_obj(7, held7)
  let held8 = e9.as_jobject()
  args.set_obj(8, held8)
  let held9 = e10.as_jobject()
  args.set_obj(9, held9)
  let value = m_list__of_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_list__of_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::of_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_list__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element from this list, if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/List#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] List::remove(self : List[E], o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_list__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_list__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Removes from this list all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] List::remove_all(self : List[E], c : T) -> Bool {
  let value = m_list__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_list__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] List::remove_first(
  self : List[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_list__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn List::remove_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// Removes the element at the specified position in this list (optional operation).
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/List#remove(int)>
pub fn[E : @JniRuntime.JavaObject] List::remove_int(
  self : List[E],
  index : Int32,
) -> E? {
  let value = m_list__remove_int.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_list__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeLast()>
pub fn[E : @JniRuntime.JavaObject] List::remove_last(
  self : List[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_list__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn List::remove_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"replaceAll", b"(Ljava/util/function/UnaryOperator;)V", false,
)

///|
/// Replaces each element of this list with the result of applying the operator to that element.
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] List::replace_all(
  self : List[E],
  operator : T,
) -> Unit {
  m_list__replace_all.invoke_void_obj(
    self.0,
    operator.as_unary_operator().as_jobject(),
  )
}

///|
let m_list__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Retains only the elements in this list that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/List#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] List::retain_all(self : List[E], c : T) -> Bool {
  let value = m_list__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_list__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"reversed", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#reversed()>
pub fn[E] List::reversed(self : List[E]) -> List[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_list__reversed.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
pub fn List::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_list__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"set", b"(ILjava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Replaces the element at the specified position in this list with the specified element (optional operation).
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/List#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] List::set(
  self : List[E],
  index : Int32,
  element : E,
) -> E? {
  let value = m_list__set.invoke_obj_i32_obj(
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
let m_list__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this list.
/// Docs: <https://developer.android.com/reference/java/util/List#size()>
pub fn[E] List::size(self : List[E]) -> Int32 {
  let value = m_list__size.invoke_i32_0(self.0)
  value
}

///|
let m_list__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"sort", b"(Ljava/util/Comparator;)V", false,
)

///|
/// Sorts this list according to the order induced by the specified `Comparator`.
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/List#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] List::sort(self : List[E], c : T?) -> Unit {
  let held0 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  m_list__sort.invoke_void_obj(self.0, held0)
}

///|
let m_list__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a `Spliterator` over the elements in this list.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List#spliterator()>
pub fn[E] List::spliterator(self : List[E]) -> Spliterator[E] {
  let value = m_list__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_list__sub_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"subList", b"(II)Ljava/util/List;", false,
)

///|
/// Returns a view of the portion of this list between the specified `fromIndex`, inclusive, and `toIndex`, exclusive.
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/List#subList(int,%20int)>
pub fn[E] List::sub_list(
  self : List[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let value = m_list__sub_list.invoke_obj_i32_i32(self.0, from_index, to_index)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_list__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element).
/// Docs: <https://developer.android.com/reference/java/util/List#toArray()>
pub fn[E] List::to_array(
  self : List[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_list__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_list__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/List", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/List#toArray(java.lang.Object[])>
pub fn[E] List::to_array_array_object(
  self : List[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_list__to_array_array_object.invoke_obj_obj(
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
pub fn[T : @JniRuntime.JavaObject, E] List::cast(obj : T) -> List[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] List::to_array_int_function(
  self : List[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] List::remove_if(
  self : List[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] List::stream(self : List[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] List::parallel_stream(self : List[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] List::for_each(
  self : List[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] List::iter(self : List[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
