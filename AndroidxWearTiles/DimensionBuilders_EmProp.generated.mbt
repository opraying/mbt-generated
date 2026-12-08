///|
/// A type for font spacing, measured in em.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.EmProp>
/// java: androidx.wear.tiles.DimensionBuilders$EmProp
pub struct DimensionBuilders_EmProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_EmProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/DimensionBuilders$EmProp")
}

///|
pub impl Eq for DimensionBuilders_EmProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_EmProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_EmProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_EmProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_EmProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_EmProp with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_EmProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_EmProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_EmProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_EmProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_EmProp {
  fn as_dimension_builders_em_prop(Self) -> DimensionBuilders_EmProp
}

///|
pub impl IsDimensionBuilders_EmProp for DimensionBuilders_EmProp with fn as_dimension_builders_em_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_EmProp with IsDimensionBuilders_EmProp::{
  as_dimension_builders_em_prop,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_EmProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_EmProp with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_em_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$EmProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.EmProp#getFingerprint()>
pub fn DimensionBuilders_EmProp::fingerprint(
  self : DimensionBuilders_EmProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_em_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_em_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$EmProp", b"getValue", b"()F", false,
)

///|
/// Gets the value, in em.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.EmProp#getValue()>
pub fn DimensionBuilders_EmProp::value(
  self : DimensionBuilders_EmProp,
) -> Float {
  let value = m_dimension_builders_em_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_EmProp::cast(
  obj : T,
) -> DimensionBuilders_EmProp? {
  @JniRuntime.cast(obj.as_jobject())
}
