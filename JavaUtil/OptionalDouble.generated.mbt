///|
/// A container object which may or may not contain a `double` value.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble>
/// java: java.util.OptionalDouble
pub struct OptionalDouble(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OptionalDouble with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OptionalDouble with fn from_jobject(obj) {
  OptionalDouble(obj)
}

///|
pub impl @JniRuntime.JavaObject for OptionalDouble with fn static_class_name() {
  Some(b"java/util/OptionalDouble")
}

///|
pub impl Eq for OptionalDouble with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OptionalDouble with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OptionalDouble with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OptionalDouble with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OptionalDouble with Eq::{equal, not_equal}

///|
pub extend OptionalDouble with Hash::{hash_combine, hash}

///|
pub extend OptionalDouble with Show::{output, to_string}

///|
pub impl @debug.Debug for OptionalDouble with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OptionalDouble",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OptionalDouble with @debug.Debug::{to_repr}

///|
pub(open) trait IsOptionalDouble {
  fn as_optional_double(Self) -> OptionalDouble
}

///|
pub impl IsOptionalDouble for OptionalDouble with fn as_optional_double(self) {
  self
}

///|
pub extend OptionalDouble with IsOptionalDouble::{as_optional_double}

///|
pub impl @JavaLang.IsObject for OptionalDouble with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OptionalDouble with @JavaLang.IsObject::{as_object}

///|
let m_optional_double__empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"empty", b"()Ljava/util/OptionalDouble;", true,
)

///|
/// Returns an empty `OptionalDouble` instance.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#empty()>
pub fn OptionalDouble::empty() -> OptionalDouble? {
  let value = m_optional_double__empty.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(OptionalDouble::from_jobject(obj))
  }
}

///|
let m_optional_double__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is "equal to" this `OptionalDouble`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] OptionalDouble::equals(
  self : OptionalDouble,
  obj : T,
) -> Bool {
  let value = m_optional_double__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_optional_double__get_as_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"getAsDouble", b"()D", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#getAsDouble()>
pub fn OptionalDouble::get_as_double(self : OptionalDouble) -> Double {
  let value = m_optional_double__get_as_double.invoke_f64_0(self.0)
  value
}

///|
let m_optional_double__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code of the value, if present, otherwise `0` (zero) if no value is present.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#hashCode()>
pub fn OptionalDouble::hash_code(self : OptionalDouble) -> Int32 {
  let value = m_optional_double__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_optional_double__if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"ifPresent", b"(Ljava/util/function/DoubleConsumer;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise does nothing.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#ifPresent(java.util.function.DoubleConsumer)>
pub fn[T : @JavaUtilFunction.IsDoubleConsumer] OptionalDouble::if_present(
  self : OptionalDouble,
  action : T,
) -> Unit {
  m_optional_double__if_present.invoke_void_obj(
    self.0,
    action.as_double_consumer().as_jobject(),
  )
}

///|
let m_optional_double__if_present_or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"ifPresentOrElse", b"(Ljava/util/function/DoubleConsumer;Ljava/lang/Runnable;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#ifPresentOrElse(java.util.function.DoubleConsumer,%20java.lang.Runnable)>
pub fn[T0 : @JavaUtilFunction.IsDoubleConsumer, T1 : @JavaLang.IsRunnable] OptionalDouble::if_present_or_else(
  self : OptionalDouble,
  action : T0,
  empty_action : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_optional_double__if_present_or_else.invoke_void_obj_obj(
    self.0,
    action.as_double_consumer().as_jobject(),
    empty_action.as_runnable().as_jobject(),
  )
}

///|
pub fn OptionalDouble::if_present_or_else_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_double__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"isEmpty", b"()Z", false,
)

///|
/// If a value is not present, returns `true`, otherwise `false`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#isEmpty()>
pub fn OptionalDouble::is_empty(
  self : OptionalDouble,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_double__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn OptionalDouble::is_empty_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_double__is_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"isPresent", b"()Z", false,
)

///|
/// If a value is present, returns `true`, otherwise `false`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#isPresent()>
pub fn OptionalDouble::is_present(self : OptionalDouble) -> Bool {
  let value = m_optional_double__is_present.invoke_bool_0(self.0)
  value
}

///|
let m_optional_double__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"of", b"(D)Ljava/util/OptionalDouble;", true,
)

///|
/// Returns an `OptionalDouble` describing the given value.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#of(double)>
pub fn OptionalDouble::of(value : Double) -> OptionalDouble? {
  let args = m_optional_double__of.borrow_args(1)
  args.set_f64(0, value)
  let value = m_optional_double__of.invoke_static_obj(args)
  m_optional_double__of.release_args()
  match value {
    None => None
    Some(obj) => Some(OptionalDouble::from_jobject(obj))
  }
}

///|
let m_optional_double__or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"orElse", b"(D)D", false,
)

///|
/// If a value is present, returns the value, otherwise returns `other`.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#orElse(double)>
pub fn OptionalDouble::or_else(self : OptionalDouble, other : Double) -> Double {
  let args = m_optional_double__or_else.borrow_args(1)
  args.set_f64(0, other)
  let value = m_optional_double__or_else.invoke_f64(self.0, args)
  m_optional_double__or_else.release_args()
  value
}

///|
let m_optional_double__or_else_get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"orElseGet", b"(Ljava/util/function/DoubleSupplier;)D",
  false,
)

///|
/// If a value is present, returns the value, otherwise returns the result produced by the supplying function.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#orElseGet(java.util.function.DoubleSupplier)>
pub fn[T : @JavaUtilFunction.IsDoubleSupplier] OptionalDouble::or_else_get(
  self : OptionalDouble,
  supplier : T,
) -> Double {
  let args = m_optional_double__or_else_get.borrow_args(1)
  let held0 = supplier.as_double_supplier().as_jobject()
  args.set_obj(0, held0)
  let value = m_optional_double__or_else_get.invoke_f64(self.0, args)
  m_optional_double__or_else_get.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_optional_double__or_else_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"orElseThrow", b"(Ljava/util/function/Supplier;)D",
  false,
)

///|
/// If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
/// signature: <X:Ljava/lang/Throwable;>(Ljava/util/function/Supplier<+TX;>;)D^TX;
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#orElseThrow(java.util.function.Supplier)>
pub fn[T : @JavaUtilFunction.IsSupplier] OptionalDouble::or_else_throw(
  self : OptionalDouble,
  exception_supplier : T,
) -> Double raise @JniRuntime.JniError {
  let args = m_optional_double__or_else_throw.borrow_args(1)
  let held0 = exception_supplier.as_supplier().as_jobject()
  args.set_obj(0, held0)
  let value = m_optional_double__or_else_throw.invoke_f64(self.0, args)
  m_optional_double__or_else_throw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_optional_double__or_else_throw_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"orElseThrow", b"()D", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#orElseThrow()>
pub fn OptionalDouble::or_else_throw_noargs(
  self : OptionalDouble,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_double__or_else_throw_noargs.invoke_f64_0(self.0)
  value
}

///|
pub fn OptionalDouble::or_else_throw_noargs_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_double__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"stream", b"()Ljava/util/stream/DoubleStream;", false,
)

///|
/// If a value is present, returns a sequential `DoubleStream` containing only that value, otherwise returns an empty `DoubleStream`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#stream()>
pub fn OptionalDouble::stream(
  self : OptionalDouble,
) -> @JavaUtilStream.DoubleStream? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional_double__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
pub fn OptionalDouble::stream_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional_double__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/OptionalDouble", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this `OptionalDouble` suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/OptionalDouble#toString()>
pub fn OptionalDouble::to_string_(self : OptionalDouble) -> String? {
  let value = m_optional_double__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] OptionalDouble::cast(
  obj : T,
) -> OptionalDouble? {
  @JniRuntime.cast(obj.as_jobject())
}
