///|
/// A boolean type.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.BoolProp>
/// java: androidx.wear.tiles.TypeBuilders$BoolProp
pub struct TypeBuilders_BoolProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_BoolProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_BoolProp with fn from_jobject(
  obj,
) {
  TypeBuilders_BoolProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_BoolProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/TypeBuilders$BoolProp")
}

///|
pub impl Eq for TypeBuilders_BoolProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_BoolProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_BoolProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_BoolProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_BoolProp with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_BoolProp with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_BoolProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_BoolProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_BoolProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_BoolProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_BoolProp {
  fn as_type_builders_bool_prop(Self) -> TypeBuilders_BoolProp
}

///|
pub impl IsTypeBuilders_BoolProp for TypeBuilders_BoolProp with fn as_type_builders_bool_prop(
  self,
) {
  self
}

///|
pub extend TypeBuilders_BoolProp with IsTypeBuilders_BoolProp::{
  as_type_builders_bool_prop,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_BoolProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_BoolProp with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_bool_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TypeBuilders$BoolProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.BoolProp#getFingerprint()>
pub fn TypeBuilders_BoolProp::fingerprint(
  self : TypeBuilders_BoolProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_bool_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_bool_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TypeBuilders$BoolProp", b"getValue", b"()Z", false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.BoolProp#getValue()>
pub fn TypeBuilders_BoolProp::value(self : TypeBuilders_BoolProp) -> Bool {
  let value = m_type_builders_bool_prop__value.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_BoolProp::cast(
  obj : T,
) -> TypeBuilders_BoolProp? {
  @JniRuntime.cast(obj.as_jobject())
}
