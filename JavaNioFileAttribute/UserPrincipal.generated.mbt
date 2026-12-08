///|
/// java: java.nio.file.attribute.UserPrincipal
/// shell: name only
pub struct UserPrincipal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserPrincipal with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserPrincipal with fn from_jobject(obj) {
  UserPrincipal(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserPrincipal with fn static_class_name() {
  Some(b"java/nio/file/attribute/UserPrincipal")
}

///|
pub impl Eq for UserPrincipal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserPrincipal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserPrincipal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserPrincipal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserPrincipal with Eq::{equal, not_equal}

///|
pub extend UserPrincipal with Hash::{hash_combine, hash}

///|
pub extend UserPrincipal with Show::{output, to_string}

///|
pub impl @debug.Debug for UserPrincipal with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserPrincipal",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserPrincipal with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserPrincipal {
  fn as_user_principal(Self) -> UserPrincipal
}

///|
pub impl IsUserPrincipal for UserPrincipal with fn as_user_principal(self) {
  self
}

///|
pub extend UserPrincipal with IsUserPrincipal::{as_user_principal}
