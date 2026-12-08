///|
/// The abstract class `Number` is the superclass of platform classes representing numeric values that are convertible to the primitive types `byte`, `double`, `float`, int}, `long`, and
/// Docs: <https://developer.android.com/reference/java/lang/Number>
/// java: java.lang.Number
pub struct Number(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Number with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Number with fn from_jobject(obj) {
  Number(obj)
}

///|
pub impl @JniRuntime.JavaObject for Number with fn static_class_name() {
  Some(b"java/lang/Number")
}

///|
pub impl Eq for Number with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Number with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Number with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Number with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Number with Eq::{equal, not_equal}

///|
pub extend Number with Hash::{hash_combine, hash}

///|
pub extend Number with Show::{output, to_string}

///|
pub impl @debug.Debug for Number with fn to_repr(self) {
  @debug.Repr::opaque_("Number", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Number with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumber {
  fn as_number(Self) -> Number
}

///|
pub impl IsNumber for Number with fn as_number(self) {
  self
}

///|
pub extend Number with IsNumber::{as_number}

///|
pub fn Number::as_serializable(self : Number) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsObject for Number with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Number with IsObject::{as_object}

///|
let m_number__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"byteValue", b"()B", false,
)

///|
/// Returns the value of the specified number as a `byte`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#byteValue()>
pub fn Number::byte_value(self : Number) -> Byte {
  let value = m_number__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_number__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of the specified number as a `double`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#doubleValue()>
pub fn Number::double_value(self : Number) -> Double {
  let value = m_number__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_number__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"floatValue", b"()F", false,
)

///|
/// Returns the value of the specified number as a `float`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#floatValue()>
pub fn Number::float_value(self : Number) -> Float {
  let value = m_number__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_number__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"intValue", b"()I", false,
)

///|
/// Returns the value of the specified number as an `int`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#intValue()>
pub fn Number::int_value(self : Number) -> Int32 {
  let value = m_number__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_number__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"longValue", b"()J", false,
)

///|
/// Returns the value of the specified number as a `long`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#longValue()>
pub fn Number::long_value(self : Number) -> Int64 {
  let value = m_number__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_number__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"<init>", b"()V", false,
)

///|
/// Constructor for subclasses to call.
/// Docs: <https://developer.android.com/reference/java/lang/Number#Number()>
pub fn Number::new() -> Number {
  let made = m_number__new.invoke_new_0()
  match made {
    Some(obj) => Number::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Number::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_number__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Number", b"shortValue", b"()S", false,
)

///|
/// Returns the value of the specified number as a `short`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#shortValue()>
pub fn Number::short_value(self : Number) -> Int16 {
  let value = m_number__short_value.invoke_i16_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Number::cast(obj : T) -> Number? {
  @JniRuntime.cast(obj.as_jobject())
}
