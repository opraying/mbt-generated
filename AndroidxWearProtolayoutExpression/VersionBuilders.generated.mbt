///|
/// Builders for the schema version information of a layout (or an expression).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders>
/// java: androidx.wear.protolayout.expression.VersionBuilders
pub struct VersionBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionBuilders with fn from_jobject(obj) {
  VersionBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/VersionBuilders")
}

///|
pub impl Eq for VersionBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionBuilders with Eq::{equal, not_equal}

///|
pub extend VersionBuilders with Hash::{hash_combine, hash}

///|
pub extend VersionBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VersionBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VersionBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionBuilders {
  fn as_version_builders(Self) -> VersionBuilders
}

///|
pub impl IsVersionBuilders for VersionBuilders with fn as_version_builders(self) {
  self
}

///|
pub extend VersionBuilders with IsVersionBuilders::{as_version_builders}

///|
pub impl @JavaLang.IsObject for VersionBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VersionBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] VersionBuilders::cast(
  obj : T,
) -> VersionBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
