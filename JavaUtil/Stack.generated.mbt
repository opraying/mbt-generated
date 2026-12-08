///|
/// The `Stack` class represents a last-in-first-out (LIFO) stack of objects.
/// signature: <E:Ljava/lang/Object;>Ljava/util/Vector<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Stack>
/// java: java.util.Stack
pub struct Stack[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Stack[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Stack[E] with fn from_jobject(obj) {
  Stack(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Stack[E] with fn static_class_name() {
  Some(b"java/util/Stack")
}

///|
pub impl[E] Eq for Stack[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Stack[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Stack[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Stack with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Stack with Eq::{equal, not_equal}

///|
pub extend Stack with Hash::{hash_combine, hash}

///|
pub extend Stack with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Stack[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Stack", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Stack with @debug.Debug::{to_repr}

///|
pub(open) trait IsStack {
  fn as_stack(Self) -> Stack[@JniRuntime.JObject]
}

///|
pub impl[E] IsStack for Stack[E] with fn as_stack(self) {
  Stack::from_jobject(self.0)
}

///|
pub extend Stack with IsStack::{as_stack}

///|
pub impl[E] @JavaIo.IsSerializable for Stack[E] with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Stack with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for Stack[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Stack with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for Stack[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Stack with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for Stack[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Stack with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for Stack[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend Stack with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractList for Stack[E] with fn as_abstract_list(self) {
  AbstractList::from_jobject(self.0)
}

///|
pub extend Stack with IsAbstractList::{as_abstract_list}

///|
pub impl[E] IsCollection for Stack[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend Stack with IsCollection::{as_collection}

///|
pub impl[E] IsList for Stack[E] with fn as_list(self) {
  List::from_jobject(self.0)
}

///|
pub extend Stack with IsList::{as_list}

///|
pub impl[E] IsRandomAccess for Stack[E] with fn as_random_access(self) {
  RandomAccess::from_jobject(self.0)
}

///|
pub extend Stack with IsRandomAccess::{as_random_access}

///|
pub impl[E] IsSequencedCollection for Stack[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend Stack with IsSequencedCollection::{as_sequenced_collection}

///|
pub impl[E] IsVector for Stack[E] with fn as_vector(self) {
  Vector::from_jobject(self.0)
}

///|
pub extend Stack with IsVector::{as_vector}

///|
let m_stack__empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Stack", b"empty", b"()Z", false,
)

///|
/// Tests if this stack is empty.
/// Docs: <https://developer.android.com/reference/java/util/Stack#empty()>
pub fn[E] Stack::empty(self : Stack[E]) -> Bool {
  let value = m_stack__empty.invoke_bool_0(self.0)
  value
}

///|
let m_stack__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Stack", b"<init>", b"()V", false,
)

///|
/// Creates an empty Stack.
/// Docs: <https://developer.android.com/reference/java/util/Stack#Stack()>
pub fn[E] Stack::new() -> Stack[E] {
  let made = m_stack__new.invoke_new_0()
  match made {
    Some(obj) => Stack::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Stack::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stack__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Stack", b"peek", b"()Ljava/lang/Object;", false,
)

///|
/// Looks at the object at the top of this stack without removing it from the stack.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Stack#peek()>
pub fn[E : @JniRuntime.JavaObject] Stack::peek(self : Stack[E]) -> E? {
  let value = m_stack__peek.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_stack__pop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Stack", b"pop", b"()Ljava/lang/Object;", false,
)

///|
/// Removes the object at the top of this stack and returns that object as the value of this function.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Stack#pop()>
pub fn[E : @JniRuntime.JavaObject] Stack::pop(self : Stack[E]) -> E? {
  let value = m_stack__pop.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_stack__push : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Stack", b"push", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Pushes an item onto the top of this stack.
/// signature: (TE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/Stack#push(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::push(self : Stack[E], item : E) -> E? {
  let value = m_stack__push.invoke_obj_obj(self.0, item.as_jobject())
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_stack__search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Stack", b"search", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the 1-based position where an object is on this stack.
/// Docs: <https://developer.android.com/reference/java/util/Stack#search(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::search(
  self : Stack[E],
  o : T,
) -> Int32 {
  let value = m_stack__search.invoke_i32_obj(self.0, o.as_object().as_jobject())
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Stack::cast(obj : T) -> Stack[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Copies the components of this vector into the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Vector#copyInto(java.lang.Object[])>
pub fn[E] Stack::copy_into(
  self : Stack[E],
  an_array : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.copy_into(an_array)
}

///|
/// Trims the capacity of this vector to be the vector's current size.
/// Docs: <https://developer.android.com/reference/java/util/Vector#trimToSize()>
pub fn[E] Stack::trim_to_size(self : Stack[E]) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.trim_to_size()
}

///|
/// Increases the capacity of this vector, if necessary, to ensure that it can hold at least the number of components specified by the minimum capacity argument.
/// Docs: <https://developer.android.com/reference/java/util/Vector#ensureCapacity(int)>
pub fn[E] Stack::ensure_capacity(self : Stack[E], min_capacity : Int32) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.ensure_capacity(min_capacity)
}

///|
/// Sets the size of this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#setSize(int)>
pub fn[E] Stack::set_size(self : Stack[E], new_size : Int32) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.set_size(new_size)
}

///|
/// Returns the current capacity of this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#capacity()>
pub fn[E] Stack::capacity(self : Stack[E]) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.capacity()
}

///|
/// Returns the number of components in this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#size()>
pub fn[E] Stack::size(self : Stack[E]) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.size()
}

///|
/// Tests if this vector has no components.
/// Docs: <https://developer.android.com/reference/java/util/Vector#isEmpty()>
pub fn[E] Stack::is_empty(self : Stack[E]) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns an enumeration of the components of this vector.
/// signature: ()Ljava/util/Enumeration<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#elements()>
pub fn[E] Stack::elements(self : Stack[E]) -> Enumeration[E] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.elements()
}

///|
/// Returns `true` if this vector contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::contains(
  self : Stack[E],
  o : T?,
) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns the index of the first occurrence of the specified element in this vector, or -1 if this vector does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::index_of(
  self : Stack[E],
  o : T?,
) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.index_of(o)
}

///|
/// Returns the index of the first occurrence of the specified element in this vector, searching forwards from `index`, or returns -1 if the element is not found.
/// Docs: <https://developer.android.com/reference/java/util/Vector#indexOf(java.lang.Object,%20int)>
pub fn[E, T : @JavaLang.IsObject] Stack::index_of_int(
  self : Stack[E],
  o : T?,
  index : Int32,
) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.index_of_int(o, index)
}

///|
/// Returns the index of the last occurrence of the specified element in this vector, or -1 if this vector does not contain the element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#lastIndexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::last_index_of(
  self : Stack[E],
  o : T?,
) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.last_index_of(o)
}

///|
/// Returns the index of the last occurrence of the specified element in this vector, searching backwards from `index`, or returns -1 if the element is not found.
/// Docs: <https://developer.android.com/reference/java/util/Vector#lastIndexOf(java.lang.Object,%20int)>
pub fn[E, T : @JavaLang.IsObject] Stack::last_index_of_int(
  self : Stack[E],
  o : T?,
  index : Int32,
) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.last_index_of_int(o, index)
}

///|
/// Returns the component at the specified index.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#elementAt(int)>
pub fn[E : @JniRuntime.JavaObject] Stack::element_at(
  self : Stack[E],
  index : Int32,
) -> E? {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.element_at(index)
}

///|
/// Returns the first component (the item at index `0`) of this vector.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#firstElement()>
pub fn[E : @JniRuntime.JavaObject] Stack::first_element(self : Stack[E]) -> E? {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.first_element()
}

///|
/// Returns the last component of the vector.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#lastElement()>
pub fn[E : @JniRuntime.JavaObject] Stack::last_element(self : Stack[E]) -> E? {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.last_element()
}

///|
/// Sets the component at the specified `index` of this vector to be the specified object.
/// signature: (TE;I)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#setElementAt(java.lang.Object,%20int)>
pub fn[E : @JniRuntime.JavaObject] Stack::set_element_at(
  self : Stack[E],
  obj : E,
  index : Int32,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.set_element_at(obj, index)
}

///|
/// Deletes the component at the specified index.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeElementAt(int)>
pub fn[E] Stack::remove_element_at(self : Stack[E], index : Int32) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_element_at(index)
}

///|
/// Inserts the specified object as a component in this vector at the specified `index`.
/// signature: (TE;I)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#insertElementAt(java.lang.Object,%20int)>
pub fn[E : @JniRuntime.JavaObject] Stack::insert_element_at(
  self : Stack[E],
  obj : E,
  index : Int32,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.insert_element_at(obj, index)
}

///|
/// Adds the specified component to the end of this vector, increasing its size by one.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#addElement(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::add_element(
  self : Stack[E],
  obj : E,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.add_element(obj)
}

///|
/// Removes the first (lowest-indexed) occurrence of the argument from this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeElement(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::remove_element(
  self : Stack[E],
  obj : T?,
) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_element(obj)
}

///|
/// Removes all components from this vector and sets its size to zero.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeAllElements()>
pub fn[E] Stack::remove_all_elements(self : Stack[E]) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_all_elements()
}

///|
/// Returns a clone of this vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#clone()>
pub fn[E] Stack::clone(self : Stack[E]) -> @JavaLang.Object {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.clone()
}

///|
/// Returns an array containing all of the elements in this Vector in the correct order.
/// Docs: <https://developer.android.com/reference/java/util/Vector#toArray()>
pub fn[E] Stack::to_array(
  self : Stack[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this Vector in the correct order; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Vector#toArray(java.lang.Object[])>
pub fn[E] Stack::to_array_array_object(
  self : Stack[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Returns the element at the specified position in this Vector.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#get(int)>
pub fn[E : @JniRuntime.JavaObject] Stack::get(
  self : Stack[E],
  index : Int32,
) -> E? {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.get(index)
}

///|
/// Replaces the element at the specified position in this Vector with the specified element.
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::set(
  self : Stack[E],
  index : Int32,
  element : E,
) -> E? {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.set(index, element)
}

///|
/// Appends the specified element to the end of this Vector.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::add(self : Stack[E], e : E) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes the first occurrence of the specified element in this Vector If the Vector does not contain the element, it is unchanged.
/// Docs: <https://developer.android.com/reference/java/util/Vector#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::remove(
  self : Stack[E],
  o : T?,
) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Inserts the specified element at the specified position in this Vector.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#add(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::add_int_object(
  self : Stack[E],
  index : Int32,
  element : E,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.add_int_object(index, element)
}

///|
/// Removes the element at the specified position in this Vector.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/java/util/Vector#remove(int)>
pub fn[E : @JniRuntime.JavaObject] Stack::remove_int(
  self : Stack[E],
  index : Int32,
) -> E? {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_int(index)
}

///|
/// Removes all of the elements from this Vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#clear()>
pub fn[E] Stack::clear(self : Stack[E]) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.clear()
}

///|
/// Returns true if this Vector contains all of the elements in the specified Collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] Stack::contains_all(self : Stack[E], c : T) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Appends all of the elements in the specified Collection to the end of this Vector, in the order that they are returned by the specified Collection's Iterator.
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] Stack::add_all(self : Stack[E], c : T) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Removes from this Vector all of its elements that are contained in the specified Collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] Stack::remove_all(self : Stack[E], c : T) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Retains only the elements in this Vector that are contained in the specified Collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] Stack::retain_all(self : Stack[E], c : T) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] Stack::remove_if(
  self : Stack[E],
  filter : T,
) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Inserts all of the elements in the specified Collection into this Vector at the specified position.
/// signature: (ILjava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Vector#addAll(int,%20java.util.Collection)>
pub fn[E, T : IsCollection] Stack::add_all_int_collection(
  self : Stack[E],
  index : Int32,
  c : T,
) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.add_all_int_collection(index, c)
}

///|
/// Compares the specified Object with this Vector for equality.
/// Docs: <https://developer.android.com/reference/java/util/Vector#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Stack::equals(
  self : Stack[E],
  o : T?,
) -> Bool {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this Vector.
/// Docs: <https://developer.android.com/reference/java/util/Vector#hashCode()>
pub fn[E] Stack::hash_code(self : Stack[E]) -> Int32 {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns a string representation of this Vector, containing the String representation of each element.
/// Docs: <https://developer.android.com/reference/java/util/Vector#toString()>
pub fn[E] Stack::to_string_(self : Stack[E]) -> String {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns a view of the portion of this List between fromIndex, inclusive, and toIndex, exclusive.
/// signature: (II)Ljava/util/List<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#subList(int,%20int)>
pub fn[E] Stack::sub_list(
  self : Stack[E],
  from_index : Int32,
  to_index : Int32,
) -> List[E] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.sub_list(from_index, to_index)
}

///|
/// Removes from this list all of the elements whose index is between `fromIndex`, inclusive, and `toIndex`, exclusive.
/// Docs: <https://developer.android.com/reference/java/util/Vector#removeRange(int,%20int)>
pub fn[E] Stack::remove_range(
  self : Stack[E],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.remove_range(from_index, to_index)
}

///|
/// Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
/// signature: (I)Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#listIterator(int)>
pub fn[E] Stack::list_iterator_int(
  self : Stack[E],
  index : Int32,
) -> ListIterator[E] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.list_iterator_int(index)
}

///|
/// Returns a list iterator over the elements in this list (in proper sequence).
/// signature: ()Ljava/util/ListIterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#listIterator()>
pub fn[E] Stack::list_iterator(self : Stack[E]) -> ListIterator[E] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.list_iterator()
}

///|
/// Returns an iterator over the elements in this list in proper sequence.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#iterator()>
pub fn[E] Stack::iterator(self : Stack[E]) -> Iterator[E] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.iterator()
}

///|
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Stack::for_each(
  self : Stack[E],
  action : T,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// signature: (Ljava/util/function/UnaryOperator<TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#replaceAll(java.util.function.UnaryOperator)>
pub fn[E, T : @JavaUtilFunction.IsUnaryOperator] Stack::replace_all(
  self : Stack[E],
  operator : T,
) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.replace_all(operator)
}

///|
/// signature: (Ljava/util/Comparator<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Vector#sort(java.util.Comparator)>
pub fn[E, T : IsComparator] Stack::sort(self : Stack[E], c : T?) -> Unit {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.sort(c)
}

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this list.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Vector#spliterator()>
pub fn[E] Stack::spliterator(self : Stack[E]) -> Spliterator[E] {
  let super_ : Vector[E] = Vector::from_jobject(self.0)
  super_.spliterator()
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::add_first(
  self : Stack[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_first(e)
}

///|
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Stack::add_last(
  self : Stack[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.add_last(e)
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getFirst()>
pub fn[E : @JniRuntime.JavaObject] Stack::first(
  self : Stack[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#getLast()>
pub fn[E : @JniRuntime.JavaObject] Stack::last(
  self : Stack[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.last()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] Stack::remove_first(
  self : Stack[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_first()
}

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#removeLast()>
pub fn[E : @JniRuntime.JavaObject] Stack::remove_last(
  self : Stack[E],
) -> E? raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.remove_last()
}

///|
/// signature: ()Ljava/util/List<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/List#reversed()>
pub fn[E] Stack::reversed(
  self : Stack[E],
) -> List[E] raise @JniRuntime.JniError {
  let super_ : List[E] = List::from_jobject(self.0)
  super_.reversed()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] Stack::to_array_int_function(
  self : Stack[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] Stack::stream(self : Stack[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] Stack::parallel_stream(self : Stack[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Stack::iter(self : Stack[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
