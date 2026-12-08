///|
/// Interface to be used as a base type for all other dynamic types.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicType>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicType
pub struct DynamicBuilders_DynamicType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicType with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicType(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicType with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicType")
}

///|
pub impl Eq for DynamicBuilders_DynamicType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicType with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicType with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicType with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicType with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicType {
  fn as_dynamic_builders_dynamic_type(Self) -> DynamicBuilders_DynamicType
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicType with fn as_dynamic_builders_dynamic_type(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicType with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicType with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicType::cast(
  obj : T,
) -> DynamicBuilders_DynamicType? {
  @JniRuntime.cast(obj.as_jobject())
}
