///|
/// java: java.time.Instant
/// shell: name only
pub struct Instant(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Instant with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Instant with fn from_jobject(obj) {
  Instant(obj)
}

///|
pub impl @JniRuntime.JavaObject for Instant with fn static_class_name() {
  Some(b"java/time/Instant")
}

///|
pub impl Eq for Instant with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Instant with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Instant with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Instant with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Instant with Eq::{equal, not_equal}

///|
pub extend Instant with Hash::{hash_combine, hash}

///|
pub extend Instant with Show::{output, to_string}

///|
pub impl @debug.Debug for Instant with fn to_repr(self) {
  @debug.Repr::opaque_("Instant", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Instant with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstant {
  fn as_instant(Self) -> Instant
}

///|
pub impl IsInstant for Instant with fn as_instant(self) {
  self
}

///|
pub extend Instant with IsInstant::{as_instant}
