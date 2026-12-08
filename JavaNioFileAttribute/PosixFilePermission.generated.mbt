///|
/// java: java.nio.file.attribute.PosixFilePermission
/// shell: name only
pub struct PosixFilePermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PosixFilePermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PosixFilePermission with fn from_jobject(
  obj,
) {
  PosixFilePermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for PosixFilePermission with fn static_class_name() {
  Some(b"java/nio/file/attribute/PosixFilePermission")
}

///|
pub impl Eq for PosixFilePermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PosixFilePermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PosixFilePermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PosixFilePermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PosixFilePermission with Eq::{equal, not_equal}

///|
pub extend PosixFilePermission with Hash::{hash_combine, hash}

///|
pub extend PosixFilePermission with Show::{output, to_string}

///|
pub impl @debug.Debug for PosixFilePermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PosixFilePermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PosixFilePermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsPosixFilePermission {
  fn as_posix_file_permission(Self) -> PosixFilePermission
}

///|
pub impl IsPosixFilePermission for PosixFilePermission with fn as_posix_file_permission(
  self,
) {
  self
}

///|
pub extend PosixFilePermission with IsPosixFilePermission::{
  as_posix_file_permission,
}
