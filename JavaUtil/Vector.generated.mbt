///|
/// The `Vector` class implements a growable array of objects.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractList<TE;>;Ljava/util/List<TE;>;Ljava/util/RandomAccess;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/Vector>
/// java: java.util.Vector
pub struct Vector[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Vector[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Vector[E] with fn from_jobject(obj) {
  Vector(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Vector[E] with fn static_class_name() {
  Some(b"java/util/Vector")
}

///|
pub impl[E] Eq for Vector[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Vector[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Vector[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Vector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Vector with Eq::{equal, not_equal}

///|
pub extend Vector with Hash::{hash_combine, hash}

///|
pub extend Vector with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Vector[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Vector", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Vector with @debug.Debug::{to_repr}

///|
pub(open) trait IsVector {
  fn as_vector(Self) -> Vector[@JniRuntime.JObject]
}

///|
pub impl[E] IsVector for Vector[E] with fn as_vector(self) {
  Vector::from_jobject(self.0)
}

///|
pub extend Vector with IsVector::{as_vector}

///|
pub impl[E] @JavaIo.IsSerializable for Vector[E] with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Vector with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for Vector[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Vector with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for Vector[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Vector with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for Vector[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Vector with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for Vector[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend Vector with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractList for Vector[E] with fn as_abstract_list(self) {
  AbstractList::from_jobject(self.0)
}

///|
pub extend Vector with IsAbstractList::{as_abstract_list}

///|
pub impl[E] IsCollection for Vector[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend Vector with IsCollection::{as_collection}

///|
pub impl[E] IsList for Vector[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend Vector with IsList::{as_list}

///|
pub impl[E] IsRandomAccess for Vector[E] with fn as_random_access(self) {
  RandomAccess::from_jobject(self.0)
}

///|
pub extend Vector with IsRandomAccess::{as_random_access}

///|
pub impl[E] IsSequencedCollection for Vector[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend Vector with IsSequencedCollection::{as_sequenced_collection}

///|
let f_vector__capacity_increment : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Vector", b"capacityIncrement", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Vector#capacityIncrement>
pub fn[E] Vector::get_capacity_increment(self : Vector[E]) -> Int32 {
  f_vector__capacity_increment.get_i32(self.0)
}

///|
pub fn[E] Vector::set_capacity_increment(
  self : Vector[E],
  value : Int32,
) -> Unit {
  f_vector__capacity_increment.set_i32(self.0, value)
}

///|
let f_vector__element_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Vector", b"elementCount", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Vector#elementCount>
pub fn[E] Vector::get_element_count(self : Vector[E]) -> Int32 {
  f_vector__element_count.get_i32(self.0)
}

///|
pub fn[E] Vector::set_element_count(self : Vector[E], value : Int32) -> Unit {
  f_vector__element_count.set_i32(self.0, value)
}

///|
let f_vector__element_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Vector", b"elementData", b"[Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Vector#elementData>
pub fn[E] Vector::get_element_data(
  self : Vector[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  match f_vector__element_data.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn[E] Vector::set_element_data(
  self : Vector[E],
  value : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  f_vector__element_data.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_vector__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Appends the specified element to the end of this Vector.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Vector::add(self : Vector[E], e : E) -> Bool {
  let value = m_vector__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_vector__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Appends all of the elements in the specified Collection to the end of this Vector, in the order that they are returned by the specified Collection's Iterator.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] Vector::add_all(self : Vector[E], c : T) -> Bool {
  let value = m_vector__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_vector__add_all_int_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"addAll", b"(ILjava/util/Collection;)Z", false,
)

///|
/// Inserts all of the elements in the specified Collection into this Vector at the specified position.
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] Vector::add_all_int_collection(
  self : Vector[E],
  index : Int32,
  c : T,
) -> Bool {
  let args = m_vector__add_all_int_collection.borrow_args(2)
  args.set_i32(0, index)
  let held1 = c.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_vector__add_all_int_collection.invoke_bool(self.0, args)
  m_vector__add_all_int_collection.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_vector__add_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"addElement", b"(Ljava/lang/Object;)V", false,
)

///|
/// Adds the specified component to the end of this vector, increasing its size by one.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#addElement(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Vector::add_element(
  self : Vector[E],
  obj : E,
) -> Unit {
  m_vector__add_element.invoke_void_obj(self.0, obj.as_jobject())
}

///|
let m_vector__add_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"add", b"(ILjava/lang/Object;)V", false,
)

///|
/// Inserts the specified element at the specified position in this Vector.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Vector::add_int_object(
  self : Vector[E],
  index : Int32,
  element : E,
) -> Unit {
  m_vector__add_int_object.invoke_void_i32_obj(
    self.0,
    index,
    element.as_jobject(),
  )
}

///|
let m_vector__capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"capacity", b"()I", false,
)

///|
/// Returns the current capacity of this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#capacity()>
pub fn[E] Vector::capacity(self : Vector[E]) -> Int32 {
  let value = m_vector__capacity.invoke_i32_0(self.0)
  value
}

///|
let m_vector__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this Vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#clear()>
pub fn[E] Vector::clear(self : Vector[E]) -> Unit {
  m_vector__clear.invoke_void_0(self.0)
}

///|
let m_vector__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a clone of this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#clone()>
pub fn[E] Vector::clone(self : Vector[E]) -> @JavaLang.Object {
  let value = m_vector__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_vector__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this vector contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Vector::contains(
  self : Vector[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_vector__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"containsAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Returns true if this Vector contains all of the elements in the specified Collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] Vector::contains_all(
  self : Vector[E],
  c : T,
) -> Bool {
  let value = m_vector__contains_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_vector__copy_into : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"copyInto", b"([Ljava/lang/Object;)V", false,
)

///|
/// Copies the components of this vector into the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Vector#copyInto(java.lang.Object[])>
pub fn[E] Vector::copy_into(
  self : Vector[E],
  an_array : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_vector__copy_into.invoke_void_obj(self.0, an_array.as_jobject())
}

///|
let m_vector__element_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"elementAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the component at the specified index.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#elementAt(int)>
pub fn[E : @JniRuntime.JavaObject] Vector::element_at(
  self : Vector[E],
  index : Int32,
) -> E? {
  let value = m_vector__element_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_vector__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"elements", b"()Ljava/util/Enumeration;", false,
)

///|
/// Returns an enumeration of the components of this vector.
/// signature: ()Ljava/util/Enumeration<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#elements()>
pub fn[E] Vector::elements(self : Vector[E]) -> Enumeration[E] {
  let value = m_vector__elements.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Enumeration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Enumeration::from_jobject(obj)
  }
}

///|
let m_vector__ensure_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"ensureCapacity", b"(I)V", false,
)

///|
/// Increases the capacity of this vector, if necessary, to ensure that it can hold at least the number of components specified by the minimum capacity argument.
/// Docs: <https://developer.android.com/reference/java/util/Vector#ensureCapacity(int)>
pub fn[E] Vector::ensure_capacity(
  self : Vector[E],
  min_capacity : Int32,
) -> Unit {
  m_vector__ensure_capacity.invoke_void_i32(self.0, min_capacity)
}

///|
let m_vector__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified Object with this Vector for equality.
/// Docs: <https://developer.android.com/reference/java/util/Vector#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Vector::equals(
  self : Vector[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_vector__first_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"firstElement", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the first component (the item at index `0`) of this vector.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#firstElement()>
pub fn[E : @JniRuntime.JavaObject] Vector::first_element(
  self : Vector[E],
) -> E? {
  let value = m_vector__first_element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_vector__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Vector::for_each(
  self : Vector[E],
  action : T,
) -> Unit {
  m_vector__for_each.invoke_void_obj(self.0, action.as_consumer().as_jobject())
}

///|
let m_vector__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the element at the specified position in this Vector.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#get(int)>
pub fn[E : @JniRuntime.JavaObject] Vector::get(
  self : Vector[E],
  index : Int32,
) -> E? {
  let value = m_vector__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_vector__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this Vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#hashCode()>
pub fn[E] Vector::hash_code(self : Vector[E]) -> Int32 {
  let value = m_vector__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_vector__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"indexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the first occurrence of the specified element in this vector, or -1 if this vector does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Vector::index_of(
  self : Vector[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_vector__index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"indexOf", b"(Ljava/lang/Object;I)I", false,
)

///|
/// Returns the index of the first occurrence of the specified element in this vector, searching forwards from `index`, or returns -1 if the element is not found.
/// Docs: <https://developer.android.com/reference/java/util/Vector#indexOf(java.lang.Object,%20int)>
pub fn[E, T : @JavaLang.IsObject] Vector::index_of_int(
  self : Vector[E],
  o : T?,
  index : Int32,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__index_of_int.invoke_i32_obj_i32(self.0, held0, index)
  value
}

///|
let m_vector__insert_element_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"insertElementAt", b"(Ljava/lang/Object;I)V", false,
)

///|
/// Inserts the specified object as a component in this vector at the specified `index`.
/// signature: (TE;I)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#insertElementAt(java.lang.Object,%20int)>
pub fn[E : @JniRuntime.JavaObject] Vector::insert_element_at(
  self : Vector[E],
  obj : E,
  index : Int32,
) -> Unit {
  m_vector__insert_element_at.invoke_void_obj_i32(
    self.0,
    obj.as_jobject(),
    index,
  )
}

///|
let m_vector__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"isEmpty", b"()Z", false,
)

///|
/// Tests if this vector has no components.
/// Docs: <https://developer.android.com/reference/java/util/Vector#isEmpty()>
pub fn[E] Vector::is_empty(self : Vector[E]) -> Bool {
  let value = m_vector__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_vector__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this list in proper sequence.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#iterator()>
pub fn[E] Vector::iterator(self : Vector[E]) -> Iterator[E] {
  let value = m_vector__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_vector__last_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"lastElement", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the last component of the vector.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#lastElement()>
pub fn[E : @JniRuntime.JavaObject] Vector::last_element(self : Vector[E]) -> E? {
  let value = m_vector__last_element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_vector__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"lastIndexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of the last occurrence of the specified element in this vector, or -1 if this vector does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Vector::last_index_of(
  self : Vector[E],
  o : T?,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__last_index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_vector__last_index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"lastIndexOf", b"(Ljava/lang/Object;I)I", false,
)

///|
/// Returns the index of the last occurrence of the specified element in this vector, searching backwards from `index`, or returns -1 if the element is not found.
/// Docs: <https://developer.android.com/reference/java/util/Vector#lastIndexOf(java.lang.Object,%20int)>
pub fn[E, T : @JavaLang.IsObject] Vector::last_index_of_int(
  self : Vector[E],
  o : T?,
  index : Int32,
) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__last_index_of_int.invoke_i32_obj_i32(
    self.0,
    held0,
    index,
  )
  value
}

///|
let m_vector__list_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"listIterator", b"()Ljava/util/ListIterator;", false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence).
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#listIterator()>
pub fn[E] Vector::list_iterator(self : Vector[E]) -> ListIterator[E] {
  let value = m_vector__list_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_vector__list_iterator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"listIterator", b"(I)Ljava/util/ListIterator;", false,
)

///|
/// Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#listIterator(int)>
pub fn[E] Vector::list_iterator_int(
  self : Vector[E],
  index : Int32,
) -> ListIterator[E] {
  let value = m_vector__list_iterator_int.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListIterator::from_jobject(obj)
  }
}

///|
let m_vector__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"<init>", b"()V", false,
)

///|
/// Constructs an empty vector so that its internal data array has size `10` and its standard capacity increment is zero.
/// Docs: <https://developer.android.com/reference/java/util/Vector#Vector()>
pub fn[E] Vector::new() -> Vector[E] {
  let made = m_vector__new.invoke_new_0()
  match made {
    Some(obj) => Vector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Vector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vector__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a vector containing the elements of the specified collection, in the order they are returned by the collection's iterator.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#Vector(java.util.Collection)>
pub fn[E, T : IsCollection] Vector::new_collection(c : T) -> Vector[E] {
  let made = m_vector__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => Vector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Vector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vector__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"<init>", b"(I)V", false,
)

///|
/// Constructs an empty vector with the specified initial capacity and with its capacity increment equal to zero.
/// Docs: <https://developer.android.com/reference/java/util/Vector#Vector(int)>
pub fn[E] Vector::new_int(initial_capacity : Int32) -> Vector[E] {
  let made = m_vector__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => Vector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Vector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vector__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"<init>", b"(II)V", false,
)

///|
/// Constructs an empty vector with the specified initial capacity and capacity increment.
/// Docs: <https://developer.android.com/reference/java/util/Vector#Vector(int,%20int)>
pub fn[E] Vector::new_int_int(
  initial_capacity : Int32,
  capacity_increment : Int32,
) -> Vector[E] {
  let args = m_vector__new_int_int.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_i32(1, capacity_increment)
  let made = m_vector__new_int_int.invoke_new(args)
  m_vector__new_int_int.release_args()
  match made {
    Some(obj) => Vector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Vector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vector__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first occurrence of the specified element in this Vector If the Vector does not contain the element, it is unchanged.
/// Docs: <https://developer.android.com/reference/java/util/Vector#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Vector::remove(
  self : Vector[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_vector__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Removes from this Vector all of its elements that are contained in the specified Collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] Vector::remove_all(self : Vector[E], c : T) -> Bool {
  let value = m_vector__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_vector__remove_all_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"removeAllElements", b"()V", false,
)

///|
/// Removes all components from this vector and sets its size to zero.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeAllElements()>
pub fn[E] Vector::remove_all_elements(self : Vector[E]) -> Unit {
  m_vector__remove_all_elements.invoke_void_0(self.0)
}

///|
let m_vector__remove_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"removeElement", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the first (lowest-indexed) occurrence of the argument from this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeElement(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Vector::remove_element(
  self : Vector[E],
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vector__remove_element.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_vector__remove_element_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"removeElementAt", b"(I)V", false,
)

///|
/// Deletes the component at the specified index.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeElementAt(int)>
pub fn[E] Vector::remove_element_at(self : Vector[E], index : Int32) -> Unit {
  m_vector__remove_element_at.invoke_void_i32(self.0, index)
}

///|
let m_vector__remove_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"removeIf", b"(Ljava/util/function/Predicate;)Z", false,
)

///|
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] Vector::remove_if(
  self : Vector[E],
  filter : T,
) -> Bool {
  let value = m_vector__remove_if.invoke_bool_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  value
}

///|
let m_vector__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// Removes the element at the specified position in this Vector.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#remove(int)>
pub fn[E : @JniRuntime.JavaObject] Vector::remove_int(
  self : Vector[E],
  index : Int32,
) -> E? {
  let value = m_vector__remove_int.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_vector__remove_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"removeRange", b"(II)V", false,
)

///|
/// Removes from this list all of the elements whose index is between `fromIndex`, inclusive, and `toIndex`, exclusive.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeRange(int,%20int)>
pub fn[E] Vector::remove_range(
  self : Vector[E],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_vector__remove_range.invoke_void_i32_i32(self.0, from_index, to_index)
}

///|
let m_vector__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"replaceAll", b"(Ljava/util/function/UnaryOperator;)V", false,
)

///|
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] Vector::replace_all(
  self : Vector[E],
  operator : T,
) -> Unit {
  m_vector__replace_all.invoke_void_obj(
    self.0,
    operator.as_unary_operator().as_jobject(),
  )
}

///|
let m_vector__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Retains only the elements in this Vector that are contained in the specified Collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] Vector::retain_all(self : Vector[E], c : T) -> Bool {
  let value = m_vector__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_vector__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"set", b"(ILjava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Replaces the element at the specified position in this Vector with the specified element.
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Vector::set(
  self : Vector[E],
  index : Int32,
  element : E,
) -> E? {
  let value = m_vector__set.invoke_obj_i32_obj(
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
let m_vector__set_element_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"setElementAt", b"(Ljava/lang/Object;I)V", false,
)

///|
/// Sets the component at the specified `index` of this vector to be the specified object.
/// signature: (TE;I)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#setElementAt(java.lang.Object,%20int)>
pub fn[E : @JniRuntime.JavaObject] Vector::set_element_at(
  self : Vector[E],
  obj : E,
  index : Int32,
) -> Unit {
  m_vector__set_element_at.invoke_void_obj_i32(self.0, obj.as_jobject(), index)
}

///|
let m_vector__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"setSize", b"(I)V", false,
)

///|
/// Sets the size of this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#setSize(int)>
pub fn[E] Vector::set_size(self : Vector[E], new_size : Int32) -> Unit {
  m_vector__set_size.invoke_void_i32(self.0, new_size)
}

///|
let m_vector__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"size", b"()I", false,
)

///|
/// Returns the number of components in this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#size()>
pub fn[E] Vector::size(self : Vector[E]) -> Int32 {
  let value = m_vector__size.invoke_i32_0(self.0)
  value
}

///|
let m_vector__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"sort", b"(Ljava/util/Comparator;)V", false,
)

///|
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] Vector::sort(self : Vector[E], c : T?) -> Unit {
  let held0 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  m_vector__sort.invoke_void_obj(self.0, held0)
}

///|
let m_vector__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this list.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#spliterator()>
pub fn[E] Vector::spliterator(self : Vector[E]) -> Spliterator[E] {
  let value = m_vector__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_vector__sub_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"subList", b"(II)Ljava/util/List;", false,
)

///|
/// Returns a view of the portion of this List between fromIndex, inclusive, and toIndex, exclusive.
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#subList(int,%20int)>
pub fn[E] Vector::sub_list(
  self : Vector[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let value = m_vector__sub_list.invoke_obj_i32_i32(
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
let m_vector__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this Vector in the correct order.
/// Docs: <https://developer.android.com/reference/java/util/Vector#toArray()>
pub fn[E] Vector::to_array(
  self : Vector[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_vector__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_vector__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this Vector in the correct order; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Vector#toArray(java.lang.Object[])>
pub fn[E] Vector::to_array_array_object(
  self : Vector[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_vector__to_array_array_object.invoke_obj_obj(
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
let m_vector__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this Vector, containing the String representation of each element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#toString()>
pub fn[E] Vector::to_string_(self : Vector[E]) -> String {
  let value = m_vector__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_vector__trim_to_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Vector", b"trimToSize", b"()V", false,
)

///|
/// Trims the capacity of this vector to be the vector's current size.
/// Docs: <https://developer.android.com/reference/java/util/Vector#trimToSize()>
pub fn[E] Vector::trim_to_size(self : Vector[E]) -> Unit {
  m_vector__trim_to_size.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Vector::cast(obj : T) -> Vector[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Vector::add_first(
  self : Vector[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_first(e)
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Vector::add_last(
  self : Vector[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_last(e)
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getFirst()>
pub fn[E : @JniRuntime.JavaObject] Vector::first(
  self : Vector[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getLast()>
pub fn[E : @JniRuntime.JavaObject] Vector::last(
  self : Vector[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.last()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] Vector::remove_first(
  self : Vector[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeLast()>
pub fn[E : @JniRuntime.JavaObject] Vector::remove_last(
  self : Vector[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_last()
}

///|
/// signature: ()Ljava/util/List<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#reversed()>
pub fn[E] Vector::reversed(
  self : Vector[E],
) -> List[E] raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.reversed()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] Vector::to_array_int_function(
  self : Vector[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] Vector::stream(self : Vector[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] Vector::parallel_stream(
  self : Vector[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Vector::iter(self : Vector[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
