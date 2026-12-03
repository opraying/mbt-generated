/// A float type.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.FloatProp>
/// java: androidx.wear.tiles.TypeBuilders$FloatProp
pub struct TypeBuilders_FloatProp(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp with from_jobject(obj) {
  TypeBuilders_FloatProp(obj)
}

pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp with static_class_name() {
  Some(b"androidx/wear/tiles/TypeBuilders$FloatProp")
}

pub impl Eq for TypeBuilders_FloatProp with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TypeBuilders_FloatProp with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TypeBuilders_FloatProp with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TypeBuilders_FloatProp with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TypeBuilders_FloatProp with Eq::{equal, not_equal}

pub extend TypeBuilders_FloatProp with Hash::{hash_combine, hash}

pub extend TypeBuilders_FloatProp with Show::{output, to_string}

pub impl @debug.Debug for TypeBuilders_FloatProp with to_repr(self) {
  @debug.Repr::opaque_("TypeBuilders_FloatProp", @debug.Repr::literal(self.0.to_string()))
}

pub extend TypeBuilders_FloatProp with @debug.Debug::{to_repr}

pub(open) trait IsTypeBuilders_FloatProp {
  as_type_builders_float_prop(Self) -> TypeBuilders_FloatProp
}

pub impl IsTypeBuilders_FloatProp for TypeBuilders_FloatProp with as_type_builders_float_prop(self) {
  self
}

pub extend TypeBuilders_FloatProp with IsTypeBuilders_FloatProp::{as_type_builders_float_prop}

pub impl @JavaLang.IsObject for TypeBuilders_FloatProp with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TypeBuilders_FloatProp with @JavaLang.IsObject::{as_object}

let m_type_builders_float_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/wear/tiles/TypeBuilders$FloatProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;", false)
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.FloatProp#getFingerprint()>
pub fn TypeBuilders_FloatProp::fingerprint(self : TypeBuilders_FloatProp) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_float_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

let m_type_builders_float_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/wear/tiles/TypeBuilders$FloatProp", b"getValue", b"()F", false)
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.FloatProp#getValue()>
pub fn TypeBuilders_FloatProp::value(self : TypeBuilders_FloatProp) -> Float {
  let value = m_type_builders_float_prop__value.invoke_f32_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] TypeBuilders_FloatProp::cast(obj : T) -> TypeBuilders_FloatProp? {
  @JniRuntime.cast(obj.as_jobject())
}

