///|
/// A string type.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.StringProp>
/// java: androidx.wear.tiles.TypeBuilders$StringProp
pub struct TypeBuilders_StringProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringProp with fn from_jobject(
  obj,
) {
  TypeBuilders_StringProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/TypeBuilders$StringProp")
}

///|
pub impl Eq for TypeBuilders_StringProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_StringProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_StringProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_StringProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_StringProp with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_StringProp with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_StringProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_StringProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_StringProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_StringProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_StringProp {
  fn as_type_builders_string_prop(Self) -> TypeBuilders_StringProp
}

///|
pub impl IsTypeBuilders_StringProp for TypeBuilders_StringProp with fn as_type_builders_string_prop(
  self,
) {
  self
}

///|
pub extend TypeBuilders_StringProp with IsTypeBuilders_StringProp::{
  as_type_builders_string_prop,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_StringProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_StringProp with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_string_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TypeBuilders$StringProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.StringProp#getFingerprint()>
pub fn TypeBuilders_StringProp::fingerprint(
  self : TypeBuilders_StringProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_string_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_string_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TypeBuilders$StringProp", b"getValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TypeBuilders.StringProp#getValue()>
pub fn TypeBuilders_StringProp::value(self : TypeBuilders_StringProp) -> String {
  let value = m_type_builders_string_prop__value.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_StringProp::cast(
  obj : T,
) -> TypeBuilders_StringProp? {
  @JniRuntime.cast(obj.as_jobject())
}
