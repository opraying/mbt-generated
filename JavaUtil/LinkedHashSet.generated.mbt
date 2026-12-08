///|
/// Hash table and linked list implementation of the `Set` interface, with well-defined encounter order.
/// signature: <E:Ljava/lang/Object;>Ljava/util/HashSet<TE;>;Ljava/util/SequencedSet<TE;>;Ljava/util/Set<TE;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet>
/// java: java.util.LinkedHashSet
pub struct LinkedHashSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for LinkedHashSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for LinkedHashSet[E] with fn from_jobject(
  obj,
) {
  LinkedHashSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for LinkedHashSet[E] with fn static_class_name() {
  Some(b"java/util/LinkedHashSet")
}

///|
pub impl[E] Eq for LinkedHashSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for LinkedHashSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for LinkedHashSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkedHashSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkedHashSet with Eq::{equal, not_equal}

///|
pub extend LinkedHashSet with Hash::{hash_combine, hash}

///|
pub extend LinkedHashSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for LinkedHashSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinkedHashSet",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinkedHashSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkedHashSet {
  fn as_linked_hash_set(Self) -> LinkedHashSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsLinkedHashSet for LinkedHashSet[E] with fn as_linked_hash_set(
  self,
) {
  LinkedHashSet::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsLinkedHashSet::{as_linked_hash_set}

///|
pub impl[E] @JavaIo.IsSerializable for LinkedHashSet[E] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for LinkedHashSet[E] with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for LinkedHashSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for LinkedHashSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for LinkedHashSet[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractSet for LinkedHashSet[E] with fn as_abstract_set(self) {
  AbstractSet::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsAbstractSet::{as_abstract_set}

///|
pub impl[E] IsCollection for LinkedHashSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsCollection::{as_collection}

///|
pub impl[E] IsHashSet for LinkedHashSet[E] with fn as_hash_set(self) {
  HashSet::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsHashSet::{as_hash_set}

///|
pub impl[E] IsSequencedCollection for LinkedHashSet[E] with fn as_sequenced_collection(
  self,
) {
  SequencedCollection::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsSequencedCollection::{as_sequenced_collection}

///|
pub impl[E] IsSequencedSet for LinkedHashSet[E] with fn as_sequenced_set(self) {
  SequencedSet::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsSequencedSet::{as_sequenced_set}

///|
pub impl[E] IsSet for LinkedHashSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend LinkedHashSet with IsSet::{as_set}

///|
let m_linked_hash_set__add_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"addFirst", b"(Ljava/lang/Object;)V", false,
)

///|
/// If this set already contains the element, it is relocated if necessary so that it is first in encounter order.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#addFirst(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::add_first(
  self : LinkedHashSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_linked_hash_set__add_first.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn LinkedHashSet::add_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__add_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"addLast", b"(Ljava/lang/Object;)V", false,
)

///|
/// If this set already contains the element, it is relocated if necessary so that it is last in encounter order.
/// signature: (TE;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#addLast(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::add_last(
  self : LinkedHashSet[E],
  e : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_linked_hash_set__add_last.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn LinkedHashSet::add_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"getFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#getFirst()>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::first(
  self : LinkedHashSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_set__first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn LinkedHashSet::first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"getLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#getLast()>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::last(
  self : LinkedHashSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_set__last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn LinkedHashSet::last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty linked hash set with the default initial capacity (16) and load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#LinkedHashSet()>
pub fn[E] LinkedHashSet::new() -> LinkedHashSet[E] {
  let made = m_linked_hash_set__new.invoke_new_0()
  match made {
    Some(obj) => LinkedHashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_set__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a new linked hash set with the same elements as the specified collection.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#LinkedHashSet(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedHashSet::new_collection(
  c : T,
) -> LinkedHashSet[E] {
  let made = m_linked_hash_set__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => LinkedHashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_set__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new, empty linked hash set with the specified initial capacity and the default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#LinkedHashSet(int)>
pub fn[E] LinkedHashSet::new_int(initial_capacity : Int32) -> LinkedHashSet[E] {
  let made = m_linked_hash_set__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => LinkedHashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_set__new_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"<init>", b"(IF)V", false,
)

///|
/// Constructs a new, empty linked hash set with the specified initial capacity and load factor.
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#LinkedHashSet(int,%20float)>
pub fn[E] LinkedHashSet::new_int_float(
  initial_capacity : Int32,
  load_factor : Float,
) -> LinkedHashSet[E] {
  let args = m_linked_hash_set__new_int_float.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  let made = m_linked_hash_set__new_int_float.invoke_new(args)
  m_linked_hash_set__new_int_float.release_args()
  match made {
    Some(obj) => LinkedHashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkedHashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linked_hash_set__new_linked_hash_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"newLinkedHashSet", b"(I)Ljava/util/LinkedHashSet;",
  true,
)

///|
/// Creates a new, empty LinkedHashSet suitable for the expected number of elements.
/// signature: <T:Ljava/lang/Object;>(I)Ljava/util/LinkedHashSet<TT;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#newLinkedHashSet(int)>
pub fn[T] LinkedHashSet::new_linked_hash_set(
  num_elements : Int32,
) -> LinkedHashSet[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_set__new_linked_hash_set.invoke_static_obj_i32(
    num_elements,
  )
  match value {
    None => None
    Some(obj) => Some(LinkedHashSet::from_jobject(obj))
  }
}

///|
pub fn LinkedHashSet::new_linked_hash_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__remove_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"removeFirst", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#removeFirst()>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::remove_first(
  self : LinkedHashSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_set__remove_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn LinkedHashSet::remove_first_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__remove_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"removeLast", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TE;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#removeLast()>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::remove_last(
  self : LinkedHashSet[E],
) -> E? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_set__remove_last.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn LinkedHashSet::remove_last_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"reversed", b"()Ljava/util/SequencedSet;", false,
)

///|
/// Modifications to the reversed view are permitted and will be propagated to this set.
/// signature: ()Ljava/util/SequencedSet<TE;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#reversed()>
pub fn[E] LinkedHashSet::reversed(
  self : LinkedHashSet[E],
) -> SequencedSet[E]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_linked_hash_set__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SequencedSet::from_jobject(obj))
  }
}

///|
pub fn LinkedHashSet::reversed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_linked_hash_set__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LinkedHashSet", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/LinkedHashSet#spliterator()>
pub fn[E] LinkedHashSet::spliterator(
  self : LinkedHashSet[E],
) -> Spliterator[E]? {
  let value = m_linked_hash_set__spliterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] LinkedHashSet::cast(
  obj : T,
) -> LinkedHashSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an iterator over the elements in this set.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/HashSet#iterator()>
pub fn[E] LinkedHashSet::iterator(self : LinkedHashSet[E]) -> Iterator[E] {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.iterator()
}

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/HashSet#size()>
pub fn[E] LinkedHashSet::size(self : LinkedHashSet[E]) -> Int32 {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#isEmpty()>
pub fn[E] LinkedHashSet::is_empty(self : LinkedHashSet[E]) -> Bool {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedHashSet::contains(
  self : LinkedHashSet[E],
  o : T?,
) -> Bool {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Adds the specified element to this set if it is not already present.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/HashSet#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::add(
  self : LinkedHashSet[E],
  e : E,
) -> Bool {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes the specified element from this set if it is present.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedHashSet::remove(
  self : LinkedHashSet[E],
  o : T?,
) -> Bool {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Removes all of the elements from this set.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#clear()>
pub fn[E] LinkedHashSet::clear(self : LinkedHashSet[E]) -> Unit {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.clear()
}

///|
/// Returns a shallow copy of this `HashSet` instance: the elements themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#clone()>
pub fn[E] LinkedHashSet::clone(self : LinkedHashSet[E]) -> @JavaLang.Object {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.clone()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/HashSet#toArray()>
pub fn[E] LinkedHashSet::to_array(
  self : LinkedHashSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.to_array()
}

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/HashSet#toArray(java.lang.Object[])>
pub fn[E] LinkedHashSet::to_array_array_object(
  self : LinkedHashSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : HashSet[E] = HashSet::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedHashSet::contains_all(
  self : LinkedHashSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedHashSet::add_all(
  self : LinkedHashSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedHashSet::retain_all(
  self : LinkedHashSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] LinkedHashSet::remove_all(
  self : LinkedHashSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/Set#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] LinkedHashSet::equals(
  self : LinkedHashSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#hashCode()>
pub fn[E] LinkedHashSet::hash_code(self : LinkedHashSet[E]) -> Int32 {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] LinkedHashSet::to_array_int_function(
  self : LinkedHashSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] LinkedHashSet::remove_if(
  self : LinkedHashSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] LinkedHashSet::stream(
  self : LinkedHashSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] LinkedHashSet::parallel_stream(
  self : LinkedHashSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] LinkedHashSet::for_each(
  self : LinkedHashSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] LinkedHashSet::to_string_(self : LinkedHashSet[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] LinkedHashSet::iter(
  self : LinkedHashSet[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
