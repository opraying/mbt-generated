/// java: androidx.versionedparcelable.VersionedParcel
/// shell: name only
pub struct VersionedParcel(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for VersionedParcel with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for VersionedParcel with from_jobject(obj) {
  VersionedParcel(obj)
}

pub impl @JniRuntime.JavaObject for VersionedParcel with static_class_name() {
  Some(b"androidx/versionedparcelable/VersionedParcel")
}

pub impl Eq for VersionedParcel with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for VersionedParcel with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for VersionedParcel with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend VersionedParcel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend VersionedParcel with Eq::{equal, not_equal}

pub extend VersionedParcel with Hash::{hash_combine, hash}

pub extend VersionedParcel with Show::{output, to_string}

pub impl @debug.Debug for VersionedParcel with to_repr(self) {
  @debug.Repr::opaque_("VersionedParcel", @debug.Repr::literal(self.0.to_string()))
}

pub extend VersionedParcel with @debug.Debug::{to_repr}

pub(open) trait IsVersionedParcel {
  as_versioned_parcel(Self) -> VersionedParcel
}

pub impl IsVersionedParcel for VersionedParcel with as_versioned_parcel(self) {
  self
}

pub extend VersionedParcel with IsVersionedParcel::{as_versioned_parcel}

