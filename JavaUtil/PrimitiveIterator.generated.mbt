///|
/// A base type for primitive specializations of `Iterator`.
/// signature: <T:Ljava/lang/Object;T_CONS:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Iterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator>
/// java: java.util.PrimitiveIterator
pub struct PrimitiveIterator[T, TCons](@JniRuntime.JObject)

///|
pub impl[T, TCons] @JniRuntime.JavaObject for PrimitiveIterator[T, TCons] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, TCons] @JniRuntime.JavaObject for PrimitiveIterator[T, TCons] with fn from_jobject(
  obj,
) {
  PrimitiveIterator(obj)
}

///|
pub impl[T, TCons] @JniRuntime.JavaObject for PrimitiveIterator[T, TCons] with fn static_class_name() {
  Some(b"java/util/PrimitiveIterator")
}

///|
pub impl[T, TCons] Eq for PrimitiveIterator[T, TCons] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, TCons] Hash for PrimitiveIterator[T, TCons] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, TCons] Show for PrimitiveIterator[T, TCons] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrimitiveIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrimitiveIterator with Eq::{equal, not_equal}

///|
pub extend PrimitiveIterator with Hash::{hash_combine, hash}

///|
pub extend PrimitiveIterator with Show::{output, to_string}

///|
pub impl[T, TCons] @debug.Debug for PrimitiveIterator[T, TCons] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PrimitiveIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrimitiveIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrimitiveIterator {
  fn as_primitive_iterator(Self) -> PrimitiveIterator[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, TCons] IsPrimitiveIterator for PrimitiveIterator[T, TCons] with fn as_primitive_iterator(
  self,
) {
  PrimitiveIterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator with IsPrimitiveIterator::{as_primitive_iterator}

///|
pub impl[T, TCons] @JavaLang.IsObject for PrimitiveIterator[T, TCons] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator with @JavaLang.IsObject::{as_object}

///|
pub impl[T, TCons] IsIterator for PrimitiveIterator[T, TCons] with fn as_iterator(
  self,
) {
  Iterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator with IsIterator::{as_iterator}

///|
let m_primitive_iterator__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator", b"forEachRemaining", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (TT_CONS;)V
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator#forEachRemaining(java.lang.Object)>
pub fn[T, TCons : @JniRuntime.JavaObject] PrimitiveIterator::for_each_remaining(
  self : PrimitiveIterator[T, TCons],
  action : TCons,
) -> Unit {
  m_primitive_iterator__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T, TCons] PrimitiveIterator::cast(
  obj : W,
) -> PrimitiveIterator[T, TCons]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if the iteration has more elements.
/// Docs: <https://developer.android.com/reference/java/util/Iterator#hasNext()>
pub fn[T, TCons] PrimitiveIterator::has_next(
  self : PrimitiveIterator[T, TCons],
) -> Bool {
  let super_ : Iterator[T] = Iterator::from_jobject(self.0)
  super_.has_next()
}

///|
/// Returns the next element in the iteration.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Iterator#next()>
pub fn[T : @JniRuntime.JavaObject, TCons] PrimitiveIterator::next(
  self : PrimitiveIterator[T, TCons],
) -> T? {
  let super_ : Iterator[T] = Iterator::from_jobject(self.0)
  super_.next()
}

///|
/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn[T, TCons] PrimitiveIterator::remove(
  self : PrimitiveIterator[T, TCons],
) -> Unit {
  let super_ : Iterator[T] = Iterator::from_jobject(self.0)
  super_.remove()
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `T?` (`None` for Java `null`).
pub fn[T : @JniRuntime.JavaObject, TCons] PrimitiveIterator::iter(
  self : PrimitiveIterator[T, TCons],
) -> Iter[T?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(T::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.PrimitiveIterator`.
pub fn[T : @JniRuntime.JavaObject, TCons : @JniRuntime.JavaObject] PrimitiveIterator::implement(
  for_each_remaining? : (TCons?) -> Unit raise?,
  has_next? : () -> Bool raise?,
  next? : () -> T? raise?,
) -> PrimitiveIterator[T, TCons] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/PrimitiveIterator"], (
    __sig,
    __args,
  ) => {
    if __sig == "forEachRemaining(Ljava/lang/Object;)V" && __args.length() >= 1 {
      match for_each_remaining {
        None => None
        Some(__cb) => {
          let __a0 : TCons? = match __args[0] {
            None => None
            Some(obj) => Some(TCons::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "hasNext()Z" {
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
  PrimitiveIterator::from_jobject(__proxy)
}
