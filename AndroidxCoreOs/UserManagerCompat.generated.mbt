///|
/// Helper for accessing features in `android.os.UserManager` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/os/UserManagerCompat>
/// java: androidx.core.os.UserManagerCompat
pub struct UserManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserManagerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserManagerCompat with fn from_jobject(obj) {
  UserManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserManagerCompat with fn static_class_name() {
  Some(b"androidx/core/os/UserManagerCompat")
}

///|
pub impl Eq for UserManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserManagerCompat with Eq::{equal, not_equal}

///|
pub extend UserManagerCompat with Hash::{hash_combine, hash}

///|
pub extend UserManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for UserManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserManagerCompat {
  fn as_user_manager_compat(Self) -> UserManagerCompat
}

///|
pub impl IsUserManagerCompat for UserManagerCompat with fn as_user_manager_compat(
  self,
) {
  self
}

///|
pub extend UserManagerCompat with IsUserManagerCompat::{as_user_manager_compat}

///|
pub impl @JavaLang.IsObject for UserManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserManagerCompat with @JavaLang.IsObject::{as_object}

///|
let m_user_manager_compat__is_user_unlocked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/UserManagerCompat", b"isUserUnlocked", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Return whether the calling user is running in an "unlocked" state.
/// Docs: <https://developer.android.com/reference/androidx/core/os/UserManagerCompat#isUserUnlocked(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] UserManagerCompat::is_user_unlocked(
  context : T,
) -> Bool {
  let value = m_user_manager_compat__is_user_unlocked.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UserManagerCompat::cast(
  obj : T,
) -> UserManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
