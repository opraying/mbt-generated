///|
/// Builder to create `DynamicZonedDateTime` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicZonedDateTime.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicZonedDateTime$Builder
pub struct DynamicBuilders_DynamicZonedDateTime_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicZonedDateTime_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicZonedDateTime_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicZonedDateTime_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicZonedDateTime_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicZonedDateTime$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicZonedDateTime_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicZonedDateTime_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicZonedDateTime_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicZonedDateTime_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicZonedDateTime_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_DynamicZonedDateTime_Builder {
  fn as_dynamic_builders_dynamic_zoned_date_time_builder(Self) -> DynamicBuilders_DynamicZonedDateTime_Builder
}

///|
pub impl IsDynamicBuilders_DynamicZonedDateTime_Builder for DynamicBuilders_DynamicZonedDateTime_Builder with fn as_dynamic_builders_dynamic_zoned_date_time_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with IsDynamicBuilders_DynamicZonedDateTime_Builder::{
  as_dynamic_builders_dynamic_zoned_date_time_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicZonedDateTime_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicZonedDateTime_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicZonedDateTime_Builder::cast(
  obj : T,
) -> DynamicBuilders_DynamicZonedDateTime_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
