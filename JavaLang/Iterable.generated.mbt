///|
/// Implementing this interface allows an object to be the target of the enhanced `for` statement (sometimes called the "for-each loop" statement).
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/lang/Iterable>
/// java: java.lang.Iterable
pub struct Iterable[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Iterable[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Iterable[T] with fn from_jobject(obj) {
  Iterable(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Iterable[T] with fn static_class_name() {
  Some(b"java/lang/Iterable")
}

///|
pub impl[T] Eq for Iterable[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Iterable[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Iterable[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Iterable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Iterable with Eq::{equal, not_equal}

///|
pub extend Iterable with Hash::{hash_combine, hash}

///|
pub extend Iterable with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Iterable[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Iterable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Iterable with @debug.Debug::{to_repr}

///|
pub(open) trait IsIterable {
  fn as_iterable(Self) -> Iterable[@JniRuntime.JObject]
}

///|
pub impl[T] IsIterable for Iterable[T] with fn as_iterable(self) {
  Iterable::from_jobject(self.0)
}

///|
pub extend Iterable with IsIterable::{as_iterable}

///|
pub impl[T] IsObject for Iterable[T] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Iterable with IsObject::{as_object}

///|
let m_iterable__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Iterable", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] Iterable::for_each(
  self : Iterable[T],
  action : W,
) -> Unit {
  m_iterable__for_each.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_iterable__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Iterable", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over elements of type `T`.
/// signature: ()Ljava/util/Iterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#iterator()>
pub fn[T] Iterable::iterator(self : Iterable[T]) -> @JniRuntime.JObject {
  let value = m_iterable__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_iterable__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Iterable", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a `Spliterator` over the elements described by this `Iterable`.
/// signature: ()Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#spliterator()>
pub fn[T] Iterable::spliterator(self : Iterable[T]) -> @JniRuntime.JObject {
  let value = m_iterable__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Iterable::cast(obj : W) -> Iterable[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `T?` (`None` for Java `null`).
pub fn[T : @JniRuntime.JavaObject] Iterable::iter(
  self : Iterable[T],
) -> Iter[T?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(T::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.lang.Iterable.iterator`.
pub fn[T] Iterable::implement(
  iterator : () -> @JniRuntime.JObject raise?,
) -> Iterable[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Iterable"], (
    __sig,
    _args,
  ) => {
    if __sig == "iterator()Ljava/util/Iterator;" {
      Some(iterator().as_jobject())
    } else {
      None
    }
  })
  Iterable::from_jobject(__proxy)
}
