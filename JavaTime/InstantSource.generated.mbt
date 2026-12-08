///|
/// java: java.time.InstantSource
/// shell: name only
pub struct InstantSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InstantSource with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InstantSource with fn from_jobject(obj) {
  InstantSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for InstantSource with fn static_class_name() {
  Some(b"java/time/InstantSource")
}

///|
pub impl Eq for InstantSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InstantSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InstantSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InstantSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InstantSource with Eq::{equal, not_equal}

///|
pub extend InstantSource with Hash::{hash_combine, hash}

///|
pub extend InstantSource with Show::{output, to_string}

///|
pub impl @debug.Debug for InstantSource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InstantSource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InstantSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstantSource {
  fn as_instant_source(Self) -> InstantSource
}

///|
pub impl IsInstantSource for InstantSource with fn as_instant_source(self) {
  self
}

///|
pub extend InstantSource with IsInstantSource::{as_instant_source}
