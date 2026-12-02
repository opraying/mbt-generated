/// java: androidx.versionedparcelable.VersionedParcelable
/// shell: name only
pub struct VersionedParcelable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for VersionedParcelable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for VersionedParcelable with from_jobject(obj) {
  VersionedParcelable(obj)
}

pub impl @JniRuntime.JavaObject for VersionedParcelable with static_class_name() {
  Some(b"androidx/versionedparcelable/VersionedParcelable")
}

pub impl Eq for VersionedParcelable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for VersionedParcelable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for VersionedParcelable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend VersionedParcelable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend VersionedParcelable with Eq::{equal, not_equal}

pub extend VersionedParcelable with Hash::{hash_combine, hash}

pub extend VersionedParcelable with Show::{output, to_string}

pub impl @debug.Debug for VersionedParcelable with to_repr(self) {
  @debug.Repr::opaque_("VersionedParcelable", @debug.Repr::literal(self.0.to_string()))
}

pub extend VersionedParcelable with @debug.Debug::{to_repr}

pub(open) trait IsVersionedParcelable {
  as_versioned_parcelable(Self) -> VersionedParcelable
}

pub impl IsVersionedParcelable for VersionedParcelable with as_versioned_parcelable(self) {
  self
}

pub extend VersionedParcelable with IsVersionedParcelable::{as_versioned_parcelable}

