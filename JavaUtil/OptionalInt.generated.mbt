///|
/// A container object which may or may not contain an `int` value.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt>
/// java: java.util.OptionalInt
pub struct OptionalInt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OptionalInt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OptionalInt with fn from_jobject(obj) {
  OptionalInt(obj)
}

///|
pub impl @JniRuntime.JavaObject for OptionalInt with fn static_class_name() {
  Some(b"java/util/OptionalInt")
}

///|
pub impl Eq for OptionalInt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OptionalInt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OptionalInt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OptionalInt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OptionalInt with Eq::{equal, not_equal}

///|
pub extend OptionalInt with Hash::{hash_combine, hash}

///|
pub extend OptionalInt with Show::{output, to_string}

///|
pub impl @debug.Debug for OptionalInt with fn to_repr(self) {
  @debug.Repr::opaque_("OptionalInt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OptionalInt with @debug.Debug::{to_repr}

///|
pub(open) trait IsOptionalInt {
  fn as_optional_int(Self) -> OptionalInt
}

///|
pub impl IsOptionalInt for OptionalInt with fn as_optional_int(self) {
  self
}

///|
pub extend OptionalInt with IsOptionalInt::{as_optional_int}

///|
pub impl @JavaLang.IsObject for OptionalInt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OptionalInt with @JavaLang.IsObject::{as_object}

///|
let m_optional_int__empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"empty", b"()Ljava/util/OptionalInt;", true,
)

///|
/// Returns an empty `OptionalInt` instance.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#empty()>
pub fn OptionalInt::empty() -> OptionalInt? {
  let value = m_optional_int__empty.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(OptionalInt::from_jobject(obj))
  }
}

///|
let m_optional_int__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is "equal to" this `OptionalInt`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] OptionalInt::equals(
  self : OptionalInt,
  obj : T,
) -> Bool {
  let value = m_optional_int__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_optional_int__get_as_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"getAsInt", b"()I", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#getAsInt()>
pub fn OptionalInt::get_as_int(self : OptionalInt) -> Int32 {
  let value = m_optional_int__get_as_int.invoke_i32_0(self.0)
  value
}

///|
let m_optional_int__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code of the value, if present, otherwise `0` (zero) if no value is present.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#hashCode()>
pub fn OptionalInt::hash_code(self : OptionalInt) -> Int32 {
  let value = m_optional_int__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_optional_int__if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"ifPresent", b"(Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise does nothing.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#ifPresent(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] OptionalInt::if_present(
  self : OptionalInt,
  action : T,
) -> Unit {
  m_optional_int__if_present.invoke_void_obj(
    self.0,
    action.as_int_consumer().as_jobject(),
  )
}

///|
let m_optional_int__if_present_or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"ifPresentOrElse", b"(Ljava/util/function/IntConsumer;Ljava/lang/Runnable;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#ifPresentOrElse(java.util.function.IntConsumer,%20java.lang.Runnable)>
pub fn[T0 : @JavaUtilFunction.IsIntConsumer, T1 : @JavaLang.IsRunnable] OptionalInt::if_present_or_else(
  self : OptionalInt,
  action : T0,
  empty_action : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_optional_int__if_present_or_else.invoke_void_obj_obj(
    self.0,
    action.as_int_consumer().as_jobject(),
    empty_action.as_runnable().as_jobject(),
  )
}

///|
pub fn OptionalInt::if_present_or_else_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_int__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"isEmpty", b"()Z", false,
)

///|
/// If a value is not present, returns `true`, otherwise `false`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#isEmpty()>
pub fn OptionalInt::is_empty(
  self : OptionalInt,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_int__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn OptionalInt::is_empty_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_int__is_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"isPresent", b"()Z", false,
)

///|
/// If a value is present, returns `true`, otherwise `false`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#isPresent()>
pub fn OptionalInt::is_present(self : OptionalInt) -> Bool {
  let value = m_optional_int__is_present.invoke_bool_0(self.0)
  value
}

///|
let m_optional_int__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"of", b"(I)Ljava/util/OptionalInt;", true,
)

///|
/// Returns an `OptionalInt` describing the given value.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#of(int)>
pub fn OptionalInt::of(value : Int32) -> OptionalInt? {
  let value = m_optional_int__of.invoke_static_obj_i32(value)
  match value {
    None => None
    Some(obj) => Some(OptionalInt::from_jobject(obj))
  }
}

///|
let m_optional_int__or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"orElse", b"(I)I", false,
)

///|
/// If a value is present, returns the value, otherwise returns `other`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#orElse(int)>
pub fn OptionalInt::or_else(self : OptionalInt, other : Int32) -> Int32 {
  let value = m_optional_int__or_else.invoke_i32_i32(self.0, other)
  value
}

///|
let m_optional_int__or_else_get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"orElseGet", b"(Ljava/util/function/IntSupplier;)I",
  false,
)

///|
/// If a value is present, returns the value, otherwise returns the result produced by the supplying function.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#orElseGet(java.util.function.IntSupplier)>
pub fn[T : @JavaUtilFunction.IsIntSupplier] OptionalInt::or_else_get(
  self : OptionalInt,
  supplier : T,
) -> Int32 {
  let value = m_optional_int__or_else_get.invoke_i32_obj(
    self.0,
    supplier.as_int_supplier().as_jobject(),
  )
  value
}

///|
let m_optional_int__or_else_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"orElseThrow", b"(Ljava/util/function/Supplier;)I",
  false,
)

///|
/// If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
/// signature: <X:Ljava/lang/Throwable;>(Ljava/util/function/Supplier<+TX;>;)I^TX;
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#orElseThrow(java.util.function.Supplier)>
pub fn[T : @JavaUtilFunction.IsSupplier] OptionalInt::or_else_throw(
  self : OptionalInt,
  exception_supplier : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_optional_int__or_else_throw.invoke_i32_obj(
    self.0,
    exception_supplier.as_supplier().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_optional_int__or_else_throw_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"orElseThrow", b"()I", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#orElseThrow()>
pub fn OptionalInt::or_else_throw_noargs(
  self : OptionalInt,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_int__or_else_throw_noargs.invoke_i32_0(self.0)
  value
}

///|
pub fn OptionalInt::or_else_throw_noargs_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_int__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"stream", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// If a value is present, returns a sequential `IntStream` containing only that value, otherwise returns an empty `IntStream`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#stream()>
pub fn OptionalInt::stream(
  self : OptionalInt,
) -> @JavaUtilStream.IntStream? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_int__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
pub fn OptionalInt::stream_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_int__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalInt", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this `OptionalInt` suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/OptionalInt#toString()>
pub fn OptionalInt::to_string_(self : OptionalInt) -> String? {
  let value = m_optional_int__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] OptionalInt::cast(obj : T) -> OptionalInt? {
  @JniRuntime.cast(obj.as_jobject())
}
