/// java: android.location.Location
/// shell: name only
pub struct Location(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Location with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Location with from_jobject(obj) {
  Location(obj)
}

pub impl @JniRuntime.JavaObject for Location with static_class_name() {
  Some(b"android/location/Location")
}

pub impl Eq for Location with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Location with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Location with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Location with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Location with Eq::{equal, not_equal}

pub extend Location with Hash::{hash_combine, hash}

pub extend Location with Show::{output, to_string}

pub impl @debug.Debug for Location with to_repr(self) {
  @debug.Repr::opaque_("Location", @debug.Repr::literal(self.0.to_string()))
}

pub extend Location with @debug.Debug::{to_repr}

pub(open) trait IsLocation {
  as_location(Self) -> Location
}

pub impl IsLocation for Location with as_location(self) {
  self
}

pub extend Location with IsLocation::{as_location}

