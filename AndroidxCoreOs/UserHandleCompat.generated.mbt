///|
/// Helper for accessing features in `android.os.UserHandle` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/os/UserHandleCompat>
/// java: androidx.core.os.UserHandleCompat
pub struct UserHandleCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserHandleCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserHandleCompat with fn from_jobject(obj) {
  UserHandleCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserHandleCompat with fn static_class_name() {
  Some(b"androidx/core/os/UserHandleCompat")
}

///|
pub impl Eq for UserHandleCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserHandleCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserHandleCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserHandleCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserHandleCompat with Eq::{equal, not_equal}

///|
pub extend UserHandleCompat with Hash::{hash_combine, hash}

///|
pub extend UserHandleCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for UserHandleCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserHandleCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserHandleCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserHandleCompat {
  fn as_user_handle_compat(Self) -> UserHandleCompat
}

///|
pub impl IsUserHandleCompat for UserHandleCompat with fn as_user_handle_compat(
  self,
) {
  self
}

///|
pub extend UserHandleCompat with IsUserHandleCompat::{as_user_handle_compat}

///|
pub impl @JavaLang.IsObject for UserHandleCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserHandleCompat with @JavaLang.IsObject::{as_object}

///|
let m_user_handle_compat__get_user_handle_for_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/UserHandleCompat", b"getUserHandleForUid", b"(I)Landroid/os/UserHandle;",
  true,
)

///|
/// Returns the user handle for a given uid.
/// Docs: <https://developer.android.com/reference/androidx/core/os/UserHandleCompat#getUserHandleForUid(int)>
pub fn UserHandleCompat::get_user_handle_for_uid(
  uid : Int32,
) -> @AndroidOs.UserHandle {
  let value = m_user_handle_compat__get_user_handle_for_uid.invoke_static_obj_i32(
    uid,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.UserHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.UserHandle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserHandleCompat::cast(
  obj : T,
) -> UserHandleCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
