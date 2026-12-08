///|
/// A type for font sizes, measured in sp.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.SpProp>
/// java: androidx.wear.tiles.DimensionBuilders$SpProp
pub struct DimensionBuilders_SpProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_SpProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_SpProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_SpProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_SpProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/DimensionBuilders$SpProp")
}

///|
pub impl Eq for DimensionBuilders_SpProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_SpProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_SpProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_SpProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_SpProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_SpProp with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_SpProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_SpProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_SpProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_SpProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_SpProp {
  fn as_dimension_builders_sp_prop(Self) -> DimensionBuilders_SpProp
}

///|
pub impl IsDimensionBuilders_SpProp for DimensionBuilders_SpProp with fn as_dimension_builders_sp_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_SpProp with IsDimensionBuilders_SpProp::{
  as_dimension_builders_sp_prop,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_SpProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_SpProp with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_sp_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$SpProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.SpProp#getFingerprint()>
pub fn DimensionBuilders_SpProp::fingerprint(
  self : DimensionBuilders_SpProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_sp_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_sp_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$SpProp", b"getValue", b"()F", false,
)

///|
/// Gets the value, in sp.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.SpProp#getValue()>
pub fn DimensionBuilders_SpProp::value(
  self : DimensionBuilders_SpProp,
) -> Float {
  let value = m_dimension_builders_sp_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_SpProp::cast(
  obj : T,
) -> DimensionBuilders_SpProp? {
  @JniRuntime.cast(obj.as_jobject())
}
