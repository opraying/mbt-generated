/// java: java.time.ZonedDateTime
/// shell: name only
pub struct ZonedDateTime(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ZonedDateTime with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ZonedDateTime with from_jobject(obj) {
  ZonedDateTime(obj)
}

pub impl @JniRuntime.JavaObject for ZonedDateTime with static_class_name() {
  Some(b"java/time/ZonedDateTime")
}

pub impl Eq for ZonedDateTime with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ZonedDateTime with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ZonedDateTime with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ZonedDateTime with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ZonedDateTime with Eq::{equal, not_equal}

pub extend ZonedDateTime with Hash::{hash_combine, hash}

pub extend ZonedDateTime with Show::{output, to_string}

pub impl @debug.Debug for ZonedDateTime with to_repr(self) {
  @debug.Repr::opaque_("ZonedDateTime", @debug.Repr::literal(self.0.to_string()))
}

pub extend ZonedDateTime with @debug.Debug::{to_repr}

pub(open) trait IsZonedDateTime {
  as_zoned_date_time(Self) -> ZonedDateTime
}

pub impl IsZonedDateTime for ZonedDateTime with as_zoned_date_time(self) {
  self
}

pub extend ZonedDateTime with IsZonedDateTime::{as_zoned_date_time}

