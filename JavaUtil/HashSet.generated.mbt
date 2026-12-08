///|
/// This class implements the `Set` interface, backed by a hash table (actually a `HashMap` instance).
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractSet<TE;>;Ljava/util/Set<TE;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/HashSet>
/// java: java.util.HashSet
pub struct HashSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for HashSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for HashSet[E] with fn from_jobject(obj) {
  HashSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for HashSet[E] with fn static_class_name() {
  Some(b"java/util/HashSet")
}

///|
pub impl[E] Eq for HashSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for HashSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for HashSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HashSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HashSet with Eq::{equal, not_equal}

///|
pub extend HashSet with Hash::{hash_combine, hash}

///|
pub extend HashSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for HashSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("HashSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend HashSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsHashSet {
  fn as_hash_set(Self) -> HashSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsHashSet for HashSet[E] with fn as_hash_set(self) {
  HashSet::from_jobject(self.0)
}

///|
pub extend HashSet with IsHashSet::{as_hash_set}

///|
pub impl[E] @JavaIo.IsSerializable for HashSet[E] with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend HashSet with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for HashSet[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend HashSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for HashSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend HashSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for HashSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HashSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for HashSet[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend HashSet with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractSet for HashSet[E] with fn as_abstract_set(self) {
  AbstractSet::from_jobject(self.0)
}

///|
pub extend HashSet with IsAbstractSet::{as_abstract_set}

///|
pub impl[E] IsCollection for HashSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend HashSet with IsCollection::{as_collection}

///|
pub impl[E] IsSet for HashSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend HashSet with IsSet::{as_set}

///|
let m_hash_set__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Adds the specified element to this set if it is not already present.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/HashSet#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] HashSet::add(
  self : HashSet[E],
  e : E,
) -> Bool {
  let value = m_hash_set__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_hash_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this set.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#clear()>
pub fn[E] HashSet::clear(self : HashSet[E]) -> Unit {
  m_hash_set__clear.invoke_void_0(self.0)
}

///|
let m_hash_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a shallow copy of this `HashSet` instance: the elements themselves are not cloned.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#clone()>
pub fn[E] HashSet::clone(self : HashSet[E]) -> @JavaLang.Object {
  let value = m_hash_set__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_hash_set__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] HashSet::contains(
  self : HashSet[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_hash_set__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_hash_set__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#isEmpty()>
pub fn[E] HashSet::is_empty(self : HashSet[E]) -> Bool {
  let value = m_hash_set__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_hash_set__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this set.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/HashSet#iterator()>
pub fn[E] HashSet::iterator(self : HashSet[E]) -> Iterator[E] {
  let value = m_hash_set__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_hash_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty set; the backing `HashMap` instance has default initial capacity (16) and load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/HashSet#HashSet()>
pub fn[E] HashSet::new() -> HashSet[E] {
  let made = m_hash_set__new.invoke_new_0()
  match made {
    Some(obj) => HashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_hash_set__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Constructs a new set containing the elements in the specified collection.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/HashSet#HashSet(java.util.Collection)>
pub fn[E, T : IsCollection] HashSet::new_collection(c : T) -> HashSet[E] {
  let made = m_hash_set__new_collection.invoke_new_obj(
    c.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => HashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_hash_set__new_hash_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"newHashSet", b"(I)Ljava/util/HashSet;", true,
)

///|
/// Creates a new, empty HashSet suitable for the expected number of elements.
/// signature: <T:Ljava/lang/Object;>(I)Ljava/util/HashSet<TT;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HashSet#newHashSet(int)>
pub fn[T] HashSet::new_hash_set(
  num_elements : Int32,
) -> HashSet[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_hash_set__new_hash_set.invoke_static_obj_i32(num_elements)
  match value {
    None => {
      @JniRuntime.abort_null()
      HashSet::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HashSet::from_jobject(obj)
  }
}

///|
pub fn HashSet::new_hash_set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_hash_set__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new, empty set; the backing `HashMap` instance has the specified initial capacity and default load factor (0.75).
/// Docs: <https://developer.android.com/reference/java/util/HashSet#HashSet(int)>
pub fn[E] HashSet::new_int(initial_capacity : Int32) -> HashSet[E] {
  let made = m_hash_set__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => HashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_hash_set__new_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"<init>", b"(IF)V", false,
)

///|
/// Constructs a new, empty set; the backing `HashMap` instance has the specified initial capacity and the specified load factor.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#HashSet(int,%20float)>
pub fn[E] HashSet::new_int_float(
  initial_capacity : Int32,
  load_factor : Float,
) -> HashSet[E] {
  let args = m_hash_set__new_int_float.borrow_args(2)
  args.set_i32(0, initial_capacity)
  args.set_f32(1, load_factor)
  let made = m_hash_set__new_int_float.invoke_new(args)
  m_hash_set__new_int_float.release_args()
  match made {
    Some(obj) => HashSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HashSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_hash_set__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the specified element from this set if it is present.
/// Docs: <https://developer.android.com/reference/java/util/HashSet#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] HashSet::remove(
  self : HashSet[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_hash_set__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_hash_set__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/HashSet#size()>
pub fn[E] HashSet::size(self : HashSet[E]) -> Int32 {
  let value = m_hash_set__size.invoke_i32_0(self.0)
  value
}

///|
let m_hash_set__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a late-binding and fail-fast `Spliterator` over the elements in this set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/HashSet#spliterator()>
pub fn[E] HashSet::spliterator(self : HashSet[E]) -> Spliterator[E] {
  let value = m_hash_set__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_hash_set__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/HashSet#toArray()>
pub fn[E] HashSet::to_array(
  self : HashSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_hash_set__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_hash_set__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HashSet", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/HashSet#toArray(java.lang.Object[])>
pub fn[E] HashSet::to_array_array_object(
  self : HashSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_hash_set__to_array_array_object.invoke_obj_obj(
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
pub fn[T : @JniRuntime.JavaObject, E] HashSet::cast(obj : T) -> HashSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] HashSet::equals(
  self : HashSet[E],
  o : T?,
) -> Bool {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#hashCode()>
pub fn[E] HashSet::hash_code(self : HashSet[E]) -> Int32 {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] HashSet::remove_all(
  self : HashSet[E],
  c : T,
) -> Bool {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] HashSet::contains_all(
  self : HashSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] HashSet::add_all(self : HashSet[E], c : T) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] HashSet::retain_all(
  self : HashSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] HashSet::to_array_int_function(
  self : HashSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] HashSet::remove_if(
  self : HashSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] HashSet::stream(self : HashSet[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] HashSet::parallel_stream(
  self : HashSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] HashSet::for_each(
  self : HashSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] HashSet::to_string_(self : HashSet[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] HashSet::iter(self : HashSet[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
