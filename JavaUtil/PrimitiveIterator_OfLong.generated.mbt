///|
/// An Iterator specialized for `long` values.
/// signature: Ljava/lang/Object;Ljava/util/PrimitiveIterator<Ljava/lang/Long;Ljava/util/function/LongConsumer;>;
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfLong>
/// java: java.util.PrimitiveIterator$OfLong
pub struct PrimitiveIterator_OfLong(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfLong with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfLong with fn from_jobject(
  obj,
) {
  PrimitiveIterator_OfLong(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrimitiveIterator_OfLong with fn static_class_name() {
  Some(b"java/util/PrimitiveIterator$OfLong")
}

///|
pub impl Eq for PrimitiveIterator_OfLong with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrimitiveIterator_OfLong with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrimitiveIterator_OfLong with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrimitiveIterator_OfLong with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrimitiveIterator_OfLong with Eq::{equal, not_equal}

///|
pub extend PrimitiveIterator_OfLong with Hash::{hash_combine, hash}

///|
pub extend PrimitiveIterator_OfLong with Show::{output, to_string}

///|
pub impl @debug.Debug for PrimitiveIterator_OfLong with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrimitiveIterator_OfLong",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrimitiveIterator_OfLong with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrimitiveIterator_OfLong {
  fn as_primitive_iterator_of_long(Self) -> PrimitiveIterator_OfLong
}

///|
pub impl IsPrimitiveIterator_OfLong for PrimitiveIterator_OfLong with fn as_primitive_iterator_of_long(
  self,
) {
  self
}

///|
pub extend PrimitiveIterator_OfLong with IsPrimitiveIterator_OfLong::{
  as_primitive_iterator_of_long,
}

///|
pub impl @JavaLang.IsObject for PrimitiveIterator_OfLong with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfLong with @JavaLang.IsObject::{as_object}

///|
pub impl IsIterator for PrimitiveIterator_OfLong with fn as_iterator(self) {
  Iterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfLong with IsIterator::{as_iterator}

///|
pub impl IsPrimitiveIterator for PrimitiveIterator_OfLong with fn as_primitive_iterator(
  self,
) {
  PrimitiveIterator::from_jobject(self.0)
}

///|
pub extend PrimitiveIterator_OfLong with IsPrimitiveIterator::{
  as_primitive_iterator,
}

///|
let m_primitive_iterator_of_long__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfLong", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Long;>;)V
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfLong#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] PrimitiveIterator_OfLong::for_each_remaining(
  self : PrimitiveIterator_OfLong,
  action : T,
) -> Unit {
  m_primitive_iterator_of_long__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_primitive_iterator_of_long__for_each_remaining_long_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfLong", b"forEachRemaining", b"(Ljava/util/function/LongConsumer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfLong#forEachRemaining(java.util.function.LongConsumer)>
pub fn[T : @JavaUtilFunction.IsLongConsumer] PrimitiveIterator_OfLong::for_each_remaining_long_consumer(
  self : PrimitiveIterator_OfLong,
  action : T,
) -> Unit {
  m_primitive_iterator_of_long__for_each_remaining_long_consumer.invoke_void_obj(
    self.0,
    action.as_long_consumer().as_jobject(),
  )
}

///|
let m_primitive_iterator_of_long__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfLong", b"next", b"()Ljava/lang/Long;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfLong#next()>
pub fn PrimitiveIterator_OfLong::next(
  self : PrimitiveIterator_OfLong,
) -> @JavaLang.Long? {
  let value = m_primitive_iterator_of_long__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_primitive_iterator_of_long__next_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PrimitiveIterator$OfLong", b"nextLong", b"()J", false,
)

///|
/// Returns the next `long` element in the iteration.
/// Docs: <https://developer.android.com/reference/java/util/PrimitiveIterator.OfLong#nextLong()>
pub fn PrimitiveIterator_OfLong::next_long(
  self : PrimitiveIterator_OfLong,
) -> Int64 {
  let value = m_primitive_iterator_of_long__next_long.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PrimitiveIterator_OfLong::cast(
  obj : T,
) -> PrimitiveIterator_OfLong? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if the iteration has more elements.
/// Docs: <https://developer.android.com/reference/java/util/Iterator#hasNext()>
pub fn PrimitiveIterator_OfLong::has_next(
  self : PrimitiveIterator_OfLong,
) -> Bool {
  let super_ : Iterator[@JavaLang.Long] = Iterator::from_jobject(self.0)
  super_.has_next()
}

///|
/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn PrimitiveIterator_OfLong::remove(
  self : PrimitiveIterator_OfLong,
) -> Unit {
  let super_ : Iterator[@JavaLang.Long] = Iterator::from_jobject(self.0)
  super_.remove()
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.Long?` (`None` for Java `null`).
pub fn PrimitiveIterator_OfLong::iter(
  self : PrimitiveIterator_OfLong,
) -> Iter[@JavaLang.Long?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.Long::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.PrimitiveIterator$OfLong`.
pub fn PrimitiveIterator_OfLong::implement(
  next_long? : () -> Int64 raise?,
  has_next? : () -> Bool raise?,
) -> PrimitiveIterator_OfLong raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/util/PrimitiveIterator$OfLong"],
    (__sig, _args) => {
      if __sig == "nextLong()J" {
        match next_long {
          None => Some(@JniRuntime.box_long(0L))
          Some(__cb) => Some(@JniRuntime.box_long(__cb()))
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
  PrimitiveIterator_OfLong::from_jobject(__proxy)
}
