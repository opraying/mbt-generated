/// java: java.time.ZoneId
/// shell: name only
pub struct ZoneId(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ZoneId with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ZoneId with from_jobject(obj) {
  ZoneId(obj)
}

pub impl @JniRuntime.JavaObject for ZoneId with static_class_name() {
  Some(b"java/time/ZoneId")
}

pub impl Eq for ZoneId with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ZoneId with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ZoneId with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ZoneId with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ZoneId with Eq::{equal, not_equal}

pub extend ZoneId with Hash::{hash_combine, hash}

pub extend ZoneId with Show::{output, to_string}

pub impl @debug.Debug for ZoneId with to_repr(self) {
  @debug.Repr::opaque_("ZoneId", @debug.Repr::literal(self.0.to_string()))
}

pub extend ZoneId with @debug.Debug::{to_repr}

pub(open) trait IsZoneId {
  as_zone_id(Self) -> ZoneId
}

pub impl IsZoneId for ZoneId with as_zone_id(self) {
  self
}

pub extend ZoneId with IsZoneId::{as_zone_id}

