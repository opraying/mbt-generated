///|
/// An Iterator specialized for `int` values.
/// signature: Ljava/lang/Object;Ljava/util/PrimitiveIterator<Ljava/lang/Integer;Ljava/util/function/IntConsumer;>;
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfInt>
/// java: java.util.PrimitiveIterator$OfInt
pub struct PrimitiveIterator_OfInt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfInt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfInt with fn from_jobject(
  obj,
) {
  PrimitiveIterator_OfInt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfInt with fn static_class_name() {
  Some(b"java/util/PrimitiveIterator$OfInt")
}

///|
pub impl Eq for PrimitiveIterator_OfInt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrimitiveIterator_OfInt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrimitiveIterator_OfInt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrimitiveIterator_OfInt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrimitiveIterator_OfInt with Eq::{equal, not_equal}

///|
pub extend PrimitiveIterator_OfInt with Hash::{hash_combine, hash}

///|
pub extend PrimitiveIterator_OfInt with Show::{output, to_string}

///|
pub impl @debug.Debug for PrimitiveIterator_OfInt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrimitiveIterator_OfInt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrimitiveIterator_OfInt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrimitiveIterator_OfInt {
  fn as_primitive_iterator_of_int(Self) -> PrimitiveIterator_OfInt
}

///|
pub impl IsPrimitiveIterator_OfInt for PrimitiveIterator_OfInt with fn as_primitive_iterator_of_int(
  self,
) {
  self
}

///|
pub extend PrimitiveIterator_OfInt with IsPrimitiveIterator_OfInt::{
  as_primitive_iterator_of_int,
}

///|
pub impl @JavaLang.IsObject for PrimitiveIterator_OfInt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfInt with @JavaLang.IsObject::{as_object}

///|
pub impl IsIterator for PrimitiveIterator_OfInt with fn as_iterator(self) {
  Iterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfInt with IsIterator::{as_iterator}

///|
pub impl IsPrimitiveIterator for PrimitiveIterator_OfInt with fn as_primitive_iterator(
  self,
) {
  PrimitiveIterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfInt with IsPrimitiveIterator::{
  as_primitive_iterator,
}

///|
let m_primitive_iterator_of_int__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfInt", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfInt#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] PrimitiveIterator_OfInt::for_each_remaining(
  self : PrimitiveIterator_OfInt,
  action : T,
) -> Unit {
  m_primitive_iterator_of_int__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_primitive_iterator_of_int__for_each_remaining_int_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfInt", b"forEachRemaining", b"(Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfInt#forEachRemaining(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] PrimitiveIterator_OfInt::for_each_remaining_int_consumer(
  self : PrimitiveIterator_OfInt,
  action : T,
) -> Unit {
  m_primitive_iterator_of_int__for_each_remaining_int_consumer.invoke_void_obj(
    self.0,
    action.as_int_consumer().as_jobject(),
  )
}

///|
let m_primitive_iterator_of_int__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfInt", b"next", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfInt#next()>
pub fn PrimitiveIterator_OfInt::next(
  self : PrimitiveIterator_OfInt,
) -> @JavaLang.Integer? {
  let value = m_primitive_iterator_of_int__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_primitive_iterator_of_int__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfInt", b"nextInt", b"()I", false,
)

///|
/// Returns the next `int` element in the iteration.
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfInt#nextInt()>
pub fn PrimitiveIterator_OfInt::next_int(
  self : PrimitiveIterator_OfInt,
) -> Int32 {
  let value = m_primitive_iterator_of_int__next_int.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PrimitiveIterator_OfInt::cast(
  obj : T,
) -> PrimitiveIterator_OfInt? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if the iteration has more elements.
/// Docs: <https://developer.android.com/reference/java/util/Iterator#hasNext()>
pub fn PrimitiveIterator_OfInt::has_next(
  self : PrimitiveIterator_OfInt,
) -> Bool {
  let super_ : Iterator[@JavaLang.Integer] = Iterator::from_jobject(self.0)
  super_.has_next()
}

///|
/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn PrimitiveIterator_OfInt::remove(self : PrimitiveIterator_OfInt) -> Unit {
  let super_ : Iterator[@JavaLang.Integer] = Iterator::from_jobject(self.0)
  super_.remove()
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.Integer?` (`None` for Java `null`).
pub fn PrimitiveIterator_OfInt::iter(
  self : PrimitiveIterator_OfInt,
) -> Iter[@JavaLang.Integer?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.Integer::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.PrimitiveIterator$OfInt`.
pub fn PrimitiveIterator_OfInt::implement(
  next_int? : () -> Int32 raise?,
  has_next? : () -> Bool raise?,
) -> PrimitiveIterator_OfInt raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/util/PrimitiveIterator$OfInt"],
    (__sig, _args) => {
      if __sig == "nextInt()I" {
        match next_int {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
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
  PrimitiveIterator_OfInt::from_jobject(__proxy)
}
