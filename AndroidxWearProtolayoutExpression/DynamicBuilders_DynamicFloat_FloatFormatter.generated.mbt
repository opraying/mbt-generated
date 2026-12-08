///|
/// Allows formatting `DynamicFloat` into a `DynamicString`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicFloat$FloatFormatter
pub struct DynamicBuilders_DynamicFloat_FloatFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat_FloatFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat_FloatFormatter with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicFloat_FloatFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat_FloatFormatter with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicFloat_FloatFormatter with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicFloat_FloatFormatter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicFloat_FloatFormatter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicFloat_FloatFormatter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicFloat_FloatFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_DynamicFloat_FloatFormatter {
  fn as_dynamic_builders_dynamic_float_float_formatter(Self) -> DynamicBuilders_DynamicFloat_FloatFormatter
}

///|
pub impl IsDynamicBuilders_DynamicFloat_FloatFormatter for DynamicBuilders_DynamicFloat_FloatFormatter with fn as_dynamic_builders_dynamic_float_float_formatter(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with IsDynamicBuilders_DynamicFloat_FloatFormatter::{
  as_dynamic_builders_dynamic_float_float_formatter,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicFloat_FloatFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicFloat_FloatFormatter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_dynamic_float_float_formatter__is_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter",
  b"isGroupingUsed", b"()Z", false,
)

///|
/// Returns whether digit grouping is used or not.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter#isGroupingUsed()>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter::is_grouping_used(
  self : DynamicBuilders_DynamicFloat_FloatFormatter,
) -> Bool {
  let value = m_dynamic_builders_dynamic_float_float_formatter__is_grouping_used.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_builders_dynamic_float_float_formatter__max_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter",
  b"getMaxFractionDigits", b"()I", false,
)

///|
/// Returns the maximum number of digits allowed in the fraction portion of a number.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter#getMaxFractionDigits()>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter::max_fraction_digits(
  self : DynamicBuilders_DynamicFloat_FloatFormatter,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_float_float_formatter__max_fraction_digits.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dynamic_builders_dynamic_float_float_formatter__min_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter",
  b"getMinFractionDigits", b"()I", false,
)

///|
/// Returns the minimum number of digits allowed in the fraction portion of a number.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter#getMinFractionDigits()>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter::min_fraction_digits(
  self : DynamicBuilders_DynamicFloat_FloatFormatter,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_float_float_formatter__min_fraction_digits.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dynamic_builders_dynamic_float_float_formatter__min_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter",
  b"getMinIntegerDigits", b"()I", false,
)

///|
/// Returns the minimum number of digits allowed in the integer portion of a number.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat.FloatFormatter#getMinIntegerDigits()>
pub fn DynamicBuilders_DynamicFloat_FloatFormatter::min_integer_digits(
  self : DynamicBuilders_DynamicFloat_FloatFormatter,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_float_float_formatter__min_integer_digits.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicFloat_FloatFormatter::cast(
  obj : T,
) -> DynamicBuilders_DynamicFloat_FloatFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
