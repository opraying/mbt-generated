///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/RequiresSchemaVersion>
/// java: androidx.wear.protolayout.expression.RequiresSchemaVersion
pub struct RequiresSchemaVersion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequiresSchemaVersion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequiresSchemaVersion with fn from_jobject(
  obj,
) {
  RequiresSchemaVersion(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequiresSchemaVersion with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/RequiresSchemaVersion")
}

///|
pub impl Eq for RequiresSchemaVersion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequiresSchemaVersion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequiresSchemaVersion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequiresSchemaVersion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequiresSchemaVersion with Eq::{equal, not_equal}

///|
pub extend RequiresSchemaVersion with Hash::{hash_combine, hash}

///|
pub extend RequiresSchemaVersion with Show::{output, to_string}

///|
pub impl @debug.Debug for RequiresSchemaVersion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RequiresSchemaVersion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequiresSchemaVersion with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequiresSchemaVersion {
  fn as_requires_schema_version(Self) -> RequiresSchemaVersion
}

///|
pub impl IsRequiresSchemaVersion for RequiresSchemaVersion with fn as_requires_schema_version(
  self,
) {
  self
}

///|
pub extend RequiresSchemaVersion with IsRequiresSchemaVersion::{
  as_requires_schema_version,
}

///|
pub impl @JavaLang.IsObject for RequiresSchemaVersion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RequiresSchemaVersion with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RequiresSchemaVersion with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RequiresSchemaVersion with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
let m_requires_schema_version__major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/RequiresSchemaVersion", b"major", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/RequiresSchemaVersion#major()>
pub fn RequiresSchemaVersion::major(self : RequiresSchemaVersion) -> Int32 {
  let value = m_requires_schema_version__major.invoke_i32_0(self.0)
  value
}

///|
let m_requires_schema_version__minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/RequiresSchemaVersion", b"minor", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/RequiresSchemaVersion#minor()>
pub fn RequiresSchemaVersion::minor(self : RequiresSchemaVersion) -> Int32 {
  let value = m_requires_schema_version__minor.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RequiresSchemaVersion::cast(
  obj : T,
) -> RequiresSchemaVersion? {
  @JniRuntime.cast(obj.as_jobject())
}
