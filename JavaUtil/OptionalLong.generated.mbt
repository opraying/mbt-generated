///|
/// A container object which may or may not contain a `long` value.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong>
/// java: java.util.OptionalLong
pub struct OptionalLong(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OptionalLong with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OptionalLong with fn from_jobject(obj) {
  OptionalLong(obj)
}

///|
pub impl @JniRuntime.JavaObject for OptionalLong with fn static_class_name() {
  Some(b"java/util/OptionalLong")
}

///|
pub impl Eq for OptionalLong with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OptionalLong with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OptionalLong with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OptionalLong with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OptionalLong with Eq::{equal, not_equal}

///|
pub extend OptionalLong with Hash::{hash_combine, hash}

///|
pub extend OptionalLong with Show::{output, to_string}

///|
pub impl @debug.Debug for OptionalLong with fn to_repr(self) {
  @debug.Repr::opaque_("OptionalLong", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OptionalLong with @debug.Debug::{to_repr}

///|
pub(open) trait IsOptionalLong {
  fn as_optional_long(Self) -> OptionalLong
}

///|
pub impl IsOptionalLong for OptionalLong with fn as_optional_long(self) {
  self
}

///|
pub extend OptionalLong with IsOptionalLong::{as_optional_long}

///|
pub impl @JavaLang.IsObject for OptionalLong with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OptionalLong with @JavaLang.IsObject::{as_object}

///|
let m_optional_long__empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"empty", b"()Ljava/util/OptionalLong;", true,
)

///|
/// Returns an empty `OptionalLong` instance.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#empty()>
pub fn OptionalLong::empty() -> OptionalLong? {
  let value = m_optional_long__empty.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(OptionalLong::from_jobject(obj))
  }
}

///|
let m_optional_long__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is "equal to" this `OptionalLong`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] OptionalLong::equals(
  self : OptionalLong,
  obj : T,
) -> Bool {
  let value = m_optional_long__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_optional_long__get_as_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"getAsLong", b"()J", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#getAsLong()>
pub fn OptionalLong::get_as_long(self : OptionalLong) -> Int64 {
  let value = m_optional_long__get_as_long.invoke_i64_0(self.0)
  value
}

///|
let m_optional_long__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code of the value, if present, otherwise `0` (zero) if no value is present.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#hashCode()>
pub fn OptionalLong::hash_code(self : OptionalLong) -> Int32 {
  let value = m_optional_long__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_optional_long__if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"ifPresent", b"(Ljava/util/function/LongConsumer;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise does nothing.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#ifPresent(java.util.function.LongConsumer)>
pub fn[T : @JavaUtilFunction.IsLongConsumer] OptionalLong::if_present(
  self : OptionalLong,
  action : T,
) -> Unit {
  m_optional_long__if_present.invoke_void_obj(
    self.0,
    action.as_long_consumer().as_jobject(),
  )
}

///|
let m_optional_long__if_present_or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"ifPresentOrElse", b"(Ljava/util/function/LongConsumer;Ljava/lang/Runnable;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#ifPresentOrElse(java.util.function.LongConsumer,%20java.lang.Runnable)>
pub fn[T0 : @JavaUtilFunction.IsLongConsumer, T1 : @JavaLang.IsRunnable] OptionalLong::if_present_or_else(
  self : OptionalLong,
  action : T0,
  empty_action : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_optional_long__if_present_or_else.invoke_void_obj_obj(
    self.0,
    action.as_long_consumer().as_jobject(),
    empty_action.as_runnable().as_jobject(),
  )
}

///|
pub fn OptionalLong::if_present_or_else_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_long__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"isEmpty", b"()Z", false,
)

///|
/// If a value is not present, returns `true`, otherwise `false`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#isEmpty()>
pub fn OptionalLong::is_empty(
  self : OptionalLong,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_long__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn OptionalLong::is_empty_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_long__is_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"isPresent", b"()Z", false,
)

///|
/// If a value is present, returns `true`, otherwise `false`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#isPresent()>
pub fn OptionalLong::is_present(self : OptionalLong) -> Bool {
  let value = m_optional_long__is_present.invoke_bool_0(self.0)
  value
}

///|
let m_optional_long__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"of", b"(J)Ljava/util/OptionalLong;", true,
)

///|
/// Returns an `OptionalLong` describing the given value.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#of(long)>
pub fn OptionalLong::of(value : Int64) -> OptionalLong? {
  let args = m_optional_long__of.borrow_args(1)
  args.set_i64(0, value)
  let value = m_optional_long__of.invoke_static_obj(args)
  m_optional_long__of.release_args()
  match value {
    None => None
    Some(obj) => Some(OptionalLong::from_jobject(obj))
  }
}

///|
let m_optional_long__or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"orElse", b"(J)J", false,
)

///|
/// If a value is present, returns the value, otherwise returns `other`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#orElse(long)>
pub fn OptionalLong::or_else(self : OptionalLong, other : Int64) -> Int64 {
  let args = m_optional_long__or_else.borrow_args(1)
  args.set_i64(0, other)
  let value = m_optional_long__or_else.invoke_i64(self.0, args)
  m_optional_long__or_else.release_args()
  value
}

///|
let m_optional_long__or_else_get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"orElseGet", b"(Ljava/util/function/LongSupplier;)J",
  false,
)

///|
/// If a value is present, returns the value, otherwise returns the result produced by the supplying function.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#orElseGet(java.util.function.LongSupplier)>
pub fn[T : @JavaUtilFunction.IsLongSupplier] OptionalLong::or_else_get(
  self : OptionalLong,
  supplier : T,
) -> Int64 {
  let value = m_optional_long__or_else_get.invoke_i64_obj(
    self.0,
    supplier.as_long_supplier().as_jobject(),
  )
  value
}

///|
let m_optional_long__or_else_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"orElseThrow", b"(Ljava/util/function/Supplier;)J",
  false,
)

///|
/// If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
/// signature: <X:Ljava/lang/Throwable;>(Ljava/util/function/Supplier<+TX;>;)J^TX;
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#orElseThrow(java.util.function.Supplier)>
pub fn[T : @JavaUtilFunction.IsSupplier] OptionalLong::or_else_throw(
  self : OptionalLong,
  exception_supplier : T,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_optional_long__or_else_throw.invoke_i64_obj(
    self.0,
    exception_supplier.as_supplier().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_optional_long__or_else_throw_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"orElseThrow", b"()J", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#orElseThrow()>
pub fn OptionalLong::or_else_throw_noargs(
  self : OptionalLong,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_long__or_else_throw_noargs.invoke_i64_0(self.0)
  value
}

///|
pub fn OptionalLong::or_else_throw_noargs_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_long__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"stream", b"()Ljava/util/stream/LongStream;", false,
)

///|
/// If a value is present, returns a sequential `LongStream` containing only that value, otherwise returns an empty `LongStream`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#stream()>
pub fn OptionalLong::stream(
  self : OptionalLong,
) -> @JavaUtilStream.LongStream? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_long__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
pub fn OptionalLong::stream_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_long__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalLong", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this `OptionalLong` suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/OptionalLong#toString()>
pub fn OptionalLong::to_string_(self : OptionalLong) -> String? {
  let value = m_optional_long__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] OptionalLong::cast(obj : T) -> OptionalLong? {
  @JniRuntime.cast(obj.as_jobject())
}
