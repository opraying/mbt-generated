///|
/// A provider of user defined words for input methods to use for predictive text input.
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary>
/// java: android.provider.UserDictionary
pub struct UserDictionary(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserDictionary with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserDictionary with fn from_jobject(obj) {
  UserDictionary(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserDictionary with fn static_class_name() {
  Some(b"android/provider/UserDictionary")
}

///|
pub impl Eq for UserDictionary with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserDictionary with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserDictionary with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserDictionary with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserDictionary with Eq::{equal, not_equal}

///|
pub extend UserDictionary with Hash::{hash_combine, hash}

///|
pub extend UserDictionary with Show::{output, to_string}

///|
pub impl @debug.Debug for UserDictionary with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserDictionary",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserDictionary with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserDictionary {
  fn as_user_dictionary(Self) -> UserDictionary
}

///|
pub impl IsUserDictionary for UserDictionary with fn as_user_dictionary(self) {
  self
}

///|
pub extend UserDictionary with IsUserDictionary::{as_user_dictionary}

///|
pub impl @JavaLang.IsObject for UserDictionary with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserDictionary with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary#AUTHORITY>
pub const UserDictionary_AUTHORITY : String = "user_dictionary"

///|
let f_user_dictionary__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/UserDictionary", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary#CONTENT_URI>
pub fn UserDictionary::get_content_uri() -> @AndroidNet.Uri? {
  match f_user_dictionary__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_user_dictionary__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/UserDictionary", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary#UserDictionary()>
pub fn UserDictionary::new() -> UserDictionary {
  let made = m_user_dictionary__new.invoke_new_0()
  match made {
    Some(obj) => UserDictionary::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserDictionary::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserDictionary::cast(
  obj : T,
) -> UserDictionary? {
  @JniRuntime.cast(obj.as_jobject())
}
