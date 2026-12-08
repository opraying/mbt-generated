///|
/// java: javax.security.auth.Subject
/// shell: name only
pub struct Subject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Subject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Subject with fn from_jobject(obj) {
  Subject(obj)
}

///|
pub impl @JniRuntime.JavaObject for Subject with fn static_class_name() {
  Some(b"javax/security/auth/Subject")
}

///|
pub impl Eq for Subject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Subject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Subject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Subject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Subject with Eq::{equal, not_equal}

///|
pub extend Subject with Hash::{hash_combine, hash}

///|
pub extend Subject with Show::{output, to_string}

///|
pub impl @debug.Debug for Subject with fn to_repr(self) {
  @debug.Repr::opaque_("Subject", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Subject with @debug.Debug::{to_repr}

///|
pub(open) trait IsSubject {
  fn as_subject(Self) -> Subject
}

///|
pub impl IsSubject for Subject with fn as_subject(self) {
  self
}

///|
pub extend Subject with IsSubject::{as_subject}
