///|
/// Allows formatting `DynamicInt32` into a `DynamicString`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicInt32$IntFormatter
pub struct DynamicBuilders_DynamicInt32_IntFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_IntFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_IntFormatter with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicInt32_IntFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_IntFormatter with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicInt32_IntFormatter with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicInt32_IntFormatter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicInt32_IntFormatter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicInt32_IntFormatter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicInt32_IntFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_DynamicInt32_IntFormatter {
  fn as_dynamic_builders_dynamic_int32_int_formatter(Self) -> DynamicBuilders_DynamicInt32_IntFormatter
}

///|
pub impl IsDynamicBuilders_DynamicInt32_IntFormatter for DynamicBuilders_DynamicInt32_IntFormatter with fn as_dynamic_builders_dynamic_int32_int_formatter(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with IsDynamicBuilders_DynamicInt32_IntFormatter::{
  as_dynamic_builders_dynamic_int32_int_formatter,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicInt32_IntFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_dynamic_int32_int_formatter__is_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter",
  b"isGroupingUsed", b"()Z", false,
)

///|
/// Returns whether digit grouping is used or not.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter#isGroupingUsed()>
pub fn DynamicBuilders_DynamicInt32_IntFormatter::is_grouping_used(
  self : DynamicBuilders_DynamicInt32_IntFormatter,
) -> Bool {
  let value = m_dynamic_builders_dynamic_int32_int_formatter__is_grouping_used.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_builders_dynamic_int32_int_formatter__min_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter",
  b"getMinIntegerDigits", b"()I", false,
)

///|
/// Returns the minimum number of digits allowed in the integer portion of a number.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter#getMinIntegerDigits()>
pub fn DynamicBuilders_DynamicInt32_IntFormatter::min_integer_digits(
  self : DynamicBuilders_DynamicInt32_IntFormatter,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_int32_int_formatter__min_integer_digits.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicInt32_IntFormatter::cast(
  obj : T,
) -> DynamicBuilders_DynamicInt32_IntFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
