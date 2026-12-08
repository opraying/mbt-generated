///|
/// The root interface in the collection hierarchy.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Iterable<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection>
/// java: java.util.Collection
pub struct Collection[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Collection[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Collection[E] with fn from_jobject(obj) {
  Collection(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Collection[E] with fn static_class_name() {
  Some(b"java/util/Collection")
}

///|
pub impl[E] Eq for Collection[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Collection[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Collection[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Collection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Collection with Eq::{equal, not_equal}

///|
pub extend Collection with Hash::{hash_combine, hash}

///|
pub extend Collection with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Collection[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Collection", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Collection with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollection {
  fn as_collection(Self) -> Collection[@JniRuntime.JObject]
}

///|
pub impl[E] IsCollection for Collection[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend Collection with IsCollection::{as_collection}

///|
pub impl[E] @JavaLang.IsIterable for Collection[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Collection with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for Collection[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Collection with @JavaLang.IsObject::{as_object}

///|
let m_collection__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Ensures that this collection contains the specified element (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Collection::add(
  self : Collection[E],
  e : E,
) -> Bool {
  let value = m_collection__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_collection__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Adds all of the elements in the specified collection to this collection (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] Collection::add_all(
  self : Collection[E],
  c : T,
) -> Bool {
  let value = m_collection__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_collection__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this collection (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#clear()>
pub fn[E] Collection::clear(self : Collection[E]) -> Unit {
  m_collection__clear.invoke_void_0(self.0)
}

///|
let m_collection__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this collection contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Collection#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Collection::contains(
  self : Collection[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_collection__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_collection__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"containsAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Returns `true` if this collection contains all of the elements in the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] Collection::contains_all(
  self : Collection[E],
  c : T,
) -> Bool {
  let value = m_collection__contains_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_collection__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this collection for equality.
/// Docs: <https://developer.android.com/reference/java/util/Collection#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Collection::equals(
  self : Collection[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_collection__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_collection__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#hashCode()>
pub fn[E] Collection::hash_code(self : Collection[E]) -> Int32 {
  let value = m_collection__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_collection__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this collection contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Collection#isEmpty()>
pub fn[E] Collection::is_empty(self : Collection[E]) -> Bool {
  let value = m_collection__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_collection__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this collection.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#iterator()>
pub fn[E] Collection::iterator(self : Collection[E]) -> Iterator[E] {
  let value = m_collection__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_collection__parallel_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"parallelStream", b"()Ljava/util/stream/Stream;", false,
)

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] Collection::parallel_stream(
  self : Collection[E],
) -> @JavaUtilStream.Stream[E] {
  let value = m_collection__parallel_stream.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.Stream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.Stream::from_jobject(obj)
  }
}

///|
let m_collection__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes a single instance of the specified element from this collection, if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Collection#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Collection::remove(
  self : Collection[E],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_collection__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_collection__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Removes all of this collection's elements that are also contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] Collection::remove_all(
  self : Collection[E],
  c : T,
) -> Bool {
  let value = m_collection__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_collection__remove_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"removeIf", b"(Ljava/util/function/Predicate;)Z", false,
)

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] Collection::remove_if(
  self : Collection[E],
  filter : T,
) -> Bool {
  let value = m_collection__remove_if.invoke_bool_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  value
}

///|
let m_collection__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Retains only the elements in this collection that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] Collection::retain_all(
  self : Collection[E],
  c : T,
) -> Bool {
  let value = m_collection__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_collection__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#size()>
pub fn[E] Collection::size(self : Collection[E]) -> Int32 {
  let value = m_collection__size.invoke_i32_0(self.0)
  value
}

///|
let m_collection__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] Collection::spliterator(self : Collection[E]) -> Spliterator[E] {
  let value = m_collection__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_collection__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"stream", b"()Ljava/util/stream/Stream;", false,
)

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] Collection::stream(self : Collection[E]) -> @JavaUtilStream.Stream[E] {
  let value = m_collection__stream.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.Stream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.Stream::from_jobject(obj)
  }
}

///|
let m_collection__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this collection.
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray()>
pub fn[E] Collection::to_array(
  self : Collection[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_collection__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_collection__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.lang.Object[])>
pub fn[E] Collection::to_array_array_object(
  self : Collection[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_collection__to_array_array_object.invoke_obj_obj(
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
let m_collection__to_array_int_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Collection", b"toArray", b"(Ljava/util/function/IntFunction;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] Collection::to_array_int_function(
  self : Collection[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_collection__to_array_int_function.invoke_obj_obj(
    self.0,
    generator.as_jobject(),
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
pub fn Collection::to_array_int_function_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Collection::cast(
  obj : T,
) -> Collection[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Collection::for_each(
  self : Collection[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Collection::iter(
  self : Collection[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
