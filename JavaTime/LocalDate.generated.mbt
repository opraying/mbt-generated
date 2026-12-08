///|
/// java: java.time.LocalDate
/// shell: name only
pub struct LocalDate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalDate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalDate with fn from_jobject(obj) {
  LocalDate(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalDate with fn static_class_name() {
  Some(b"java/time/LocalDate")
}

///|
pub impl Eq for LocalDate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalDate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalDate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalDate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalDate with Eq::{equal, not_equal}

///|
pub extend LocalDate with Hash::{hash_combine, hash}

///|
pub extend LocalDate with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalDate with fn to_repr(self) {
  @debug.Repr::opaque_("LocalDate", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocalDate with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalDate {
  fn as_local_date(Self) -> LocalDate
}

///|
pub impl IsLocalDate for LocalDate with fn as_local_date(self) {
  self
}

///|
pub extend LocalDate with IsLocalDate::{as_local_date}
