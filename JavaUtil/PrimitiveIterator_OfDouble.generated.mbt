///|
/// An Iterator specialized for `double` values.
/// signature: Ljava/lang/Object;Ljava/util/PrimitiveIterator<Ljava/lang/Double;Ljava/util/function/DoubleConsumer;>;
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfDouble>
/// java: java.util.PrimitiveIterator$OfDouble
pub struct PrimitiveIterator_OfDouble(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfDouble with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfDouble with fn from_jobject(
  obj,
) {
  PrimitiveIterator_OfDouble(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfDouble with fn static_class_name() {
  Some(b"java/util/PrimitiveIterator$OfDouble")
}

///|
pub impl Eq for PrimitiveIterator_OfDouble with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrimitiveIterator_OfDouble with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrimitiveIterator_OfDouble with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrimitiveIterator_OfDouble with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrimitiveIterator_OfDouble with Eq::{equal, not_equal}

///|
pub extend PrimitiveIterator_OfDouble with Hash::{hash_combine, hash}

///|
pub extend PrimitiveIterator_OfDouble with Show::{output, to_string}

///|
pub impl @debug.Debug for PrimitiveIterator_OfDouble with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrimitiveIterator_OfDouble",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrimitiveIterator_OfDouble with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrimitiveIterator_OfDouble {
  fn as_primitive_iterator_of_double(Self) -> PrimitiveIterator_OfDouble
}

///|
pub impl IsPrimitiveIterator_OfDouble for PrimitiveIterator_OfDouble with fn as_primitive_iterator_of_double(
  self,
) {
  self
}

///|
pub extend PrimitiveIterator_OfDouble with IsPrimitiveIterator_OfDouble::{
  as_primitive_iterator_of_double,
}

///|
pub impl @JavaLang.IsObject for PrimitiveIterator_OfDouble with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfDouble with @JavaLang.IsObject::{as_object}

///|
pub impl IsIterator for PrimitiveIterator_OfDouble with fn as_iterator(self) {
  Iterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfDouble with IsIterator::{as_iterator}

///|
pub impl IsPrimitiveIterator for PrimitiveIterator_OfDouble with fn as_primitive_iterator(
  self,
) {
  PrimitiveIterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfDouble with IsPrimitiveIterator::{
  as_primitive_iterator,
}

///|
let m_primitive_iterator_of_double__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfDouble", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Double;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfDouble#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] PrimitiveIterator_OfDouble::for_each_remaining(
  self : PrimitiveIterator_OfDouble,
  action : T,
) -> Unit {
  m_primitive_iterator_of_double__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_primitive_iterator_of_double__for_each_remaining_double_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfDouble", b"forEachRemaining", b"(Ljava/util/function/DoubleConsumer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfDouble#forEachRemaining(java.util.function.DoubleConsumer)>
pub fn[T : @JavaUtilFunction.IsDoubleConsumer] PrimitiveIterator_OfDouble::for_each_remaining_double_consumer(
  self : PrimitiveIterator_OfDouble,
  action : T,
) -> Unit {
  m_primitive_iterator_of_double__for_each_remaining_double_consumer.invoke_void_obj(
    self.0,
    action.as_double_consumer().as_jobject(),
  )
}

///|
let m_primitive_iterator_of_double__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfDouble", b"next", b"()Ljava/lang/Double;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfDouble#next()>
pub fn PrimitiveIterator_OfDouble::next(
  self : PrimitiveIterator_OfDouble,
) -> @JavaLang.JDouble? {
  let value = m_primitive_iterator_of_double__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JDouble::from_jobject(obj))
  }
}

///|
let m_primitive_iterator_of_double__next_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfDouble", b"nextDouble", b"()D", false,
)

///|
/// Returns the next `double` element in the iteration.
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfDouble#nextDouble()>
pub fn PrimitiveIterator_OfDouble::next_double(
  self : PrimitiveIterator_OfDouble,
) -> Double {
  let value = m_primitive_iterator_of_double__next_double.invoke_f64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PrimitiveIterator_OfDouble::cast(
  obj : T,
) -> PrimitiveIterator_OfDouble? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if the iteration has more elements.
/// Docs: <https://developer.android.com/reference/java/util/Iterator#hasNext()>
pub fn PrimitiveIterator_OfDouble::has_next(
  self : PrimitiveIterator_OfDouble,
) -> Bool {
  let super_ : Iterator[@JavaLang.JDouble] = Iterator::from_jobject(self.0)
  super_.has_next()
}

///|
/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn PrimitiveIterator_OfDouble::remove(
  self : PrimitiveIterator_OfDouble,
) -> Unit {
  let super_ : Iterator[@JavaLang.JDouble] = Iterator::from_jobject(self.0)
  super_.remove()
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.JDouble?` (`None` for Java `null`).
pub fn PrimitiveIterator_OfDouble::iter(
  self : PrimitiveIterator_OfDouble,
) -> Iter[@JavaLang.JDouble?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.JDouble::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.PrimitiveIterator$OfDouble`.
pub fn PrimitiveIterator_OfDouble::implement(
  next_double? : () -> Double raise?,
  has_next? : () -> Bool raise?,
) -> PrimitiveIterator_OfDouble raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/util/PrimitiveIterator$OfDouble"],
    (__sig, _args) => {
      if __sig == "nextDouble()D" {
        match next_double {
          None => Some(@JniRuntime.box_double(0.0))
          Some(__cb) => Some(@JniRuntime.box_double(__cb()))
        }
      } else if __sig == "hasNext()Z" {
        match has_next {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  PrimitiveIterator_OfDouble::from_jobject(__proxy)
}
