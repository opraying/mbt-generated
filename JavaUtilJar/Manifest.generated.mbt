/// java: java.util.jar.Manifest
/// shell: name only
pub struct Manifest(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Manifest with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Manifest with from_jobject(obj) {
  Manifest(obj)
}

pub impl @JniRuntime.JavaObject for Manifest with static_class_name() {
  Some(b"java/util/jar/Manifest")
}

pub impl Eq for Manifest with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Manifest with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Manifest with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Manifest with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Manifest with Eq::{equal, not_equal}

pub extend Manifest with Hash::{hash_combine, hash}

pub extend Manifest with Show::{output, to_string}

pub impl @debug.Debug for Manifest with to_repr(self) {
  @debug.Repr::opaque_("Manifest", @debug.Repr::literal(self.0.to_string()))
}

pub extend Manifest with @debug.Debug::{to_repr}

pub(open) trait IsManifest {
  as_manifest(Self) -> Manifest
}

pub impl IsManifest for Manifest with as_manifest(self) {
  self
}

pub extend Manifest with IsManifest::{as_manifest}

