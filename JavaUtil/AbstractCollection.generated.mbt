///|
/// This class provides a skeletal implementation of the `Collection` interface, to minimize the effort required to implement this interface.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Collection<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection>
/// java: java.util.AbstractCollection
pub struct AbstractCollection[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for AbstractCollection[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractCollection[E] with fn from_jobject(
  obj,
) {
  AbstractCollection(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for AbstractCollection[E] with fn static_class_name() {
  Some(b"java/util/AbstractCollection")
}

///|
pub impl[E] Eq for AbstractCollection[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for AbstractCollection[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for AbstractCollection[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractCollection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractCollection with Eq::{equal, not_equal}

///|
pub extend AbstractCollection with Hash::{hash_combine, hash}

///|
pub extend AbstractCollection with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for AbstractCollection[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractCollection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractCollection with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractCollection {
  fn as_abstract_collection(Self) -> AbstractCollection[@JniRuntime.JObject]
}

///|
pub impl[E] IsAbstractCollection for AbstractCollection[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend AbstractCollection with IsAbstractCollection::{
  as_abstract_collection,
}

///|
pub impl[E] @JavaLang.IsIterable for AbstractCollection[E] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AbstractCollection with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for AbstractCollection[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractCollection with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for AbstractCollection[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend AbstractCollection with IsCollection::{as_collection}

///|
let m_abstract_collection__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] AbstractCollection::add(
  self : AbstractCollection[E],
  e : E,
) -> Bool {
  let value = m_abstract_collection__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_abstract_collection__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractCollection::add_all(
  self : AbstractCollection[E],
  c : T,
) -> Bool {
  let value = m_abstract_collection__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_abstract_collection__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#clear()>
pub fn[E] AbstractCollection::clear(self : AbstractCollection[E]) -> Unit {
  m_abstract_collection__clear.invoke_void_0(self.0)
}

///|
let m_abstract_collection__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractCollection::contains(
  self : AbstractCollection[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_collection__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_collection__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"containsAll", b"(Ljava/util/Collection;)Z",
  false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractCollection::contains_all(
  self : AbstractCollection[E],
  c : T,
) -> Bool {
  let value = m_abstract_collection__contains_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_abstract_collection__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#isEmpty()>
pub fn[E] AbstractCollection::is_empty(self : AbstractCollection[E]) -> Bool {
  let value = m_abstract_collection__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_collection__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements contained in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#iterator()>
pub fn[E] AbstractCollection::iterator(
  self : AbstractCollection[E],
) -> Iterator[E] {
  let value = m_abstract_collection__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_abstract_collection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#AbstractCollection()>
pub fn[E] AbstractCollection::new() -> AbstractCollection[E] {
  let made = m_abstract_collection__new.invoke_new_0()
  match made {
    Some(obj) => AbstractCollection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractCollection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_collection__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractCollection::remove(
  self : AbstractCollection[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_collection__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_collection__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractCollection::remove_all(
  self : AbstractCollection[E],
  c : T,
) -> Bool {
  let value = m_abstract_collection__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_abstract_collection__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] AbstractCollection::retain_all(
  self : AbstractCollection[E],
  c : T,
) -> Bool {
  let value = m_abstract_collection__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_abstract_collection__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#size()>
pub fn[E] AbstractCollection::size(self : AbstractCollection[E]) -> Int32 {
  let value = m_abstract_collection__size.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_collection__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray()>
pub fn[E] AbstractCollection::to_array(
  self : AbstractCollection[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_abstract_collection__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_abstract_collection__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toArray(java.lang.Object[])>
pub fn[E] AbstractCollection::to_array_array_object(
  self : AbstractCollection[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_abstract_collection__to_array_array_object.invoke_obj_obj(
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
let m_abstract_collection__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractCollection", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] AbstractCollection::to_string_(
  self : AbstractCollection[E],
) -> String {
  let value = m_abstract_collection__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] AbstractCollection::cast(
  obj : T,
) -> AbstractCollection[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] AbstractCollection::to_array_int_function(
  self : AbstractCollection[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] AbstractCollection::remove_if(
  self : AbstractCollection[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] AbstractCollection::equals(
  self : AbstractCollection[E],
  o : T?,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] AbstractCollection::hash_code(self : AbstractCollection[E]) -> Int32 {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] AbstractCollection::spliterator(
  self : AbstractCollection[E],
) -> Spliterator[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] AbstractCollection::stream(
  self : AbstractCollection[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] AbstractCollection::parallel_stream(
  self : AbstractCollection[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] AbstractCollection::for_each(
  self : AbstractCollection[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] AbstractCollection::iter(
  self : AbstractCollection[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
