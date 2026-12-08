///|
/// This class provides a skeletal implementation of the `Set` interface to minimize the effort required to implement this interface.
/// signature: <E:Ljava/lang/Object;>Ljava/util/AbstractCollection<TE;>;Ljava/util/Set<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet>
/// java: java.util.AbstractSet
pub struct AbstractSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for AbstractSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractSet[E] with fn from_jobject(obj) {
  AbstractSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractSet[E] with fn static_class_name() {
  Some(b"java/util/AbstractSet")
}

///|
pub impl[E] Eq for AbstractSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for AbstractSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for AbstractSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractSet with Eq::{equal, not_equal}

///|
pub extend AbstractSet with Hash::{hash_combine, hash}

///|
pub extend AbstractSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for AbstractSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("AbstractSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AbstractSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractSet {
  fn as_abstract_set(Self) -> AbstractSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsAbstractSet for AbstractSet[E] with fn as_abstract_set(self) {
  AbstractSet::from_jobject(self.0)
}

///|
pub extend AbstractSet with IsAbstractSet::{as_abstract_set}

///|
pub impl[E] @JavaLang.IsIterable for AbstractSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AbstractSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for AbstractSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for AbstractSet[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend AbstractSet with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsCollection for AbstractSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend AbstractSet with IsCollection::{as_collection}

///|
pub impl[E] IsSet for AbstractSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend AbstractSet with IsSet::{as_set}

///|
let m_abstract_set__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSet", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSet::equals(
  self : AbstractSet[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_set__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_set__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSet", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#hashCode()>
pub fn[E] AbstractSet::hash_code(self : AbstractSet[E]) -> Int32 {
  let value = m_abstract_set__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSet", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#AbstractSet()>
pub fn[E] AbstractSet::new() -> AbstractSet[E] {
  let made = m_abstract_set__new.invoke_new_0()
  match made {
    Some(obj) => AbstractSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_set__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractSet", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSet::remove_all(
  self : AbstractSet[E],
  c : T,
) -> Bool {
  let value = m_abstract_set__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, E] AbstractSet::cast(
  obj : T,
) -> AbstractSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an iterator over the elements contained in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#iterator()>
pub fn[E] AbstractSet::iterator(self : AbstractSet[E]) -> Iterator[E] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.iterator()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#size()>
pub fn[E] AbstractSet::size(self : AbstractSet[E]) -> Int32 {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.size()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#isEmpty()>
pub fn[E] AbstractSet::is_empty(self : AbstractSet[E]) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSet::contains(
  self : AbstractSet[E],
  o : T?,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray()>
pub fn[E] AbstractSet::to_array(
  self : AbstractSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_array()
}

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray(java.lang.Object[])>
pub fn[E] AbstractSet::to_array_array_object(
  self : AbstractSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractSet::add(
  self : AbstractSet[E],
  e : E,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.add(e)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractSet::remove(
  self : AbstractSet[E],
  o : T?,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.remove(o)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSet::contains_all(
  self : AbstractSet[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSet::add_all(
  self : AbstractSet[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractSet::retain_all(
  self : AbstractSet[E],
  c : T,
) -> Bool {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#clear()>
pub fn[E] AbstractSet::clear(self : AbstractSet[E]) -> Unit {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.clear()
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] AbstractSet::to_string_(self : AbstractSet[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] AbstractSet::to_array_int_function(
  self : AbstractSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] AbstractSet::remove_if(
  self : AbstractSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] AbstractSet::spliterator(self : AbstractSet[E]) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] AbstractSet::stream(
  self : AbstractSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] AbstractSet::parallel_stream(
  self : AbstractSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] AbstractSet::for_each(
  self : AbstractSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] AbstractSet::iter(
  self : AbstractSet[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
