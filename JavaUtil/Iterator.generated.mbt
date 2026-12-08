///|
/// An iterator over a collection.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Iterator>
/// java: java.util.Iterator
pub struct Iterator[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Iterator[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Iterator[E] with fn from_jobject(obj) {
  Iterator(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Iterator[E] with fn static_class_name() {
  Some(b"java/util/Iterator")
}

///|
pub impl[E] Eq for Iterator[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Iterator[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Iterator[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Iterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Iterator with Eq::{equal, not_equal}

///|
pub extend Iterator with Hash::{hash_combine, hash}

///|
pub extend Iterator with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Iterator[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Iterator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Iterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsIterator {
  fn as_iterator(Self) -> Iterator[@JniRuntime.JObject]
}

///|
pub impl[E] IsIterator for Iterator[E] with fn as_iterator(self) {
  Iterator::from_jobject(self.0)
}

///|
pub extend Iterator with IsIterator::{as_iterator}

///|
pub impl[E] @JavaLang.IsObject for Iterator[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Iterator with @JavaLang.IsObject::{as_object}

///|
let m_iterator__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Iterator", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Iterator::for_each_remaining(
  self : Iterator[E],
  action : T,
) -> Unit {
  m_iterator__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_iterator__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Iterator", b"hasNext", b"()Z", false,
)

///|
/// Returns `true` if the iteration has more elements.
/// Docs: <https://developer.android.com/reference/java/util/Iterator#hasNext()>
pub fn[E] Iterator::has_next(self : Iterator[E]) -> Bool {
  let value = m_iterator__has_next.invoke_bool_0(self.0)
  value
}

///|
let m_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Iterator", b"next", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the next element in the iteration.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Iterator#next()>
pub fn[E : @JniRuntime.JavaObject] Iterator::next(self : Iterator[E]) -> E? {
  let value = m_iterator__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_iterator__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Iterator", b"remove", b"()V", false,
)

///|
/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn[E] Iterator::remove(self : Iterator[E]) -> Unit {
  m_iterator__remove.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Iterator::cast(obj : T) -> Iterator[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Iterator::iter(
  self : Iterator[E],
) -> Iter[E?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.Iterator`.
pub fn[E : @JniRuntime.JavaObject] Iterator::implement(
  has_next? : () -> Bool raise?,
  next? : () -> E? raise?,
) -> Iterator[E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Iterator"], (
    __sig,
    _args,
  ) => {
    if __sig == "hasNext()Z" {
      match has_next {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "next()Ljava/lang/Object;" {
      match next {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else {
      None
    }
  })
  Iterator::from_jobject(__proxy)
}
