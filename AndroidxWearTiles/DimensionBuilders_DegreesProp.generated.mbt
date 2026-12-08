///|
/// A type for angular dimensions, measured in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DegreesProp>
/// java: androidx.wear.tiles.DimensionBuilders$DegreesProp
pub struct DimensionBuilders_DegreesProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_DegreesProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/DimensionBuilders$DegreesProp")
}

///|
pub impl Eq for DimensionBuilders_DegreesProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_DegreesProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_DegreesProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_DegreesProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_DegreesProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_DegreesProp with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_DegreesProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_DegreesProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_DegreesProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_DegreesProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_DegreesProp {
  fn as_dimension_builders_degrees_prop(Self) -> DimensionBuilders_DegreesProp
}

///|
pub impl IsDimensionBuilders_DegreesProp for DimensionBuilders_DegreesProp with fn as_dimension_builders_degrees_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_DegreesProp with IsDimensionBuilders_DegreesProp::{
  as_dimension_builders_degrees_prop,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_DegreesProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DegreesProp with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_degrees_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DegreesProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DegreesProp#getFingerprint()>
pub fn DimensionBuilders_DegreesProp::fingerprint(
  self : DimensionBuilders_DegreesProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_degrees_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_degrees_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DegreesProp", b"getValue", b"()F", false,
)

///|
/// Gets the value, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DegreesProp#getValue()>
pub fn DimensionBuilders_DegreesProp::value(
  self : DimensionBuilders_DegreesProp,
) -> Float {
  let value = m_dimension_builders_degrees_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_DegreesProp::cast(
  obj : T,
) -> DimensionBuilders_DegreesProp? {
  @JniRuntime.cast(obj.as_jobject())
}
