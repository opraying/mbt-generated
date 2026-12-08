///|
/// java: java.lang.reflect.Member
/// shell: name only
pub struct Member(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Member with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Member with fn from_jobject(obj) {
  Member(obj)
}

///|
pub impl @JniRuntime.JavaObject for Member with fn static_class_name() {
  Some(b"java/lang/reflect/Member")
}

///|
pub impl Eq for Member with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Member with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Member with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Member with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Member with Eq::{equal, not_equal}

///|
pub extend Member with Hash::{hash_combine, hash}

///|
pub extend Member with Show::{output, to_string}

///|
pub impl @debug.Debug for Member with fn to_repr(self) {
  @debug.Repr::opaque_("Member", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Member with @debug.Debug::{to_repr}

///|
pub(open) trait IsMember {
  fn as_member(Self) -> Member
}

///|
pub impl IsMember for Member with fn as_member(self) {
  self
}

///|
pub extend Member with IsMember::{as_member}
