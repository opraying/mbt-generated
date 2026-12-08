///|
/// java: java.nio.file.attribute.UserPrincipalLookupService
/// shell: name only
pub struct UserPrincipalLookupService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserPrincipalLookupService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserPrincipalLookupService with fn from_jobject(
  obj,
) {
  UserPrincipalLookupService(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserPrincipalLookupService with fn static_class_name() {
  Some(b"java/nio/file/attribute/UserPrincipalLookupService")
}

///|
pub impl Eq for UserPrincipalLookupService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserPrincipalLookupService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserPrincipalLookupService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserPrincipalLookupService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserPrincipalLookupService with Eq::{equal, not_equal}

///|
pub extend UserPrincipalLookupService with Hash::{hash_combine, hash}

///|
pub extend UserPrincipalLookupService with Show::{output, to_string}

///|
pub impl @debug.Debug for UserPrincipalLookupService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserPrincipalLookupService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserPrincipalLookupService with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserPrincipalLookupService {
  fn as_user_principal_lookup_service(Self) -> UserPrincipalLookupService
}

///|
pub impl IsUserPrincipalLookupService for UserPrincipalLookupService with fn as_user_principal_lookup_service(
  self,
) {
  self
}

///|
pub extend UserPrincipalLookupService with IsUserPrincipalLookupService::{
  as_user_principal_lookup_service,
}
