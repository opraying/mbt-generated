///|
/// java: java.util.zip.CRC32
/// shell: name only
pub struct CRC32(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CRC32 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CRC32 with fn from_jobject(obj) {
  CRC32(obj)
}

///|
pub impl @JniRuntime.JavaObject for CRC32 with fn static_class_name() {
  Some(b"java/util/zip/CRC32")
}

///|
pub impl Eq for CRC32 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CRC32 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CRC32 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CRC32 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CRC32 with Eq::{equal, not_equal}

///|
pub extend CRC32 with Hash::{hash_combine, hash}

///|
pub extend CRC32 with Show::{output, to_string}

///|
pub impl @debug.Debug for CRC32 with fn to_repr(self) {
  @debug.Repr::opaque_("CRC32", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CRC32 with @debug.Debug::{to_repr}

///|
pub(open) trait IsCRC32 {
  fn as_crc32(Self) -> CRC32
}

///|
pub impl IsCRC32 for CRC32 with fn as_crc32(self) {
  self
}

///|
pub extend CRC32 with IsCRC32::{as_crc32}

///|
pub impl IsChecksum for CRC32 with fn as_checksum(self) {
  Checksum::from_jobject(self.0)
}

///|
pub extend CRC32 with IsChecksum::{as_checksum}
