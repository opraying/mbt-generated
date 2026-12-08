///|
/// java: android.icu.util.VersionInfo
/// shell: name only
pub struct VersionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionInfo with fn from_jobject(obj) {
  VersionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionInfo with fn static_class_name() {
  Some(b"android/icu/util/VersionInfo")
}

///|
pub impl Eq for VersionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionInfo with Eq::{equal, not_equal}

///|
pub extend VersionInfo with Hash::{hash_combine, hash}

///|
pub extend VersionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionInfo with fn to_repr(self) {
  @debug.Repr::opaque_("VersionInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend VersionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionInfo {
  fn as_version_info(Self) -> VersionInfo
}

///|
pub impl IsVersionInfo for VersionInfo with fn as_version_info(self) {
  self
}

///|
pub extend VersionInfo with IsVersionInfo::{as_version_info}
