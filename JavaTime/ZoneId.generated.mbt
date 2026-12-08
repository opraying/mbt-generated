///|
/// java: java.time.ZoneId
/// shell: name only
pub struct ZoneId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ZoneId with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ZoneId with fn from_jobject(obj) {
  ZoneId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ZoneId with fn static_class_name() {
  Some(b"java/time/ZoneId")
}

///|
pub impl Eq for ZoneId with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ZoneId with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ZoneId with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ZoneId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ZoneId with Eq::{equal, not_equal}

///|
pub extend ZoneId with Hash::{hash_combine, hash}

///|
pub extend ZoneId with Show::{output, to_string}

///|
pub impl @debug.Debug for ZoneId with fn to_repr(self) {
  @debug.Repr::opaque_("ZoneId", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ZoneId with @debug.Debug::{to_repr}

///|
pub(open) trait IsZoneId {
  fn as_zone_id(Self) -> ZoneId
}

///|
pub impl IsZoneId for ZoneId with fn as_zone_id(self) {
  self
}

///|
pub extend ZoneId with IsZoneId::{as_zone_id}
