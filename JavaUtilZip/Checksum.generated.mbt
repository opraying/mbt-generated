/// java: java.util.zip.Checksum
/// shell: name only
pub struct Checksum(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Checksum with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Checksum with from_jobject(obj) {
  Checksum(obj)
}

pub impl @JniRuntime.JavaObject for Checksum with static_class_name() {
  Some(b"java/util/zip/Checksum")
}

pub impl Eq for Checksum with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Checksum with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Checksum with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Checksum with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Checksum with Eq::{equal, not_equal}

pub extend Checksum with Hash::{hash_combine, hash}

pub extend Checksum with Show::{output, to_string}

pub impl @debug.Debug for Checksum with to_repr(self) {
  @debug.Repr::opaque_("Checksum", @debug.Repr::literal(self.0.to_string()))
}

pub extend Checksum with @debug.Debug::{to_repr}

pub(open) trait IsChecksum {
  as_checksum(Self) -> Checksum
}

pub impl IsChecksum for Checksum with as_checksum(self) {
  self
}

pub extend Checksum with IsChecksum::{as_checksum}

