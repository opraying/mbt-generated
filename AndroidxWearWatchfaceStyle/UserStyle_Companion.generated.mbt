///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle.Companion>
/// java: androidx.wear.watchface.style.UserStyle$Companion
pub struct UserStyle_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyle_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyle_Companion with fn from_jobject(
  obj,
) {
  UserStyle_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyle_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyle$Companion")
}

///|
pub impl Eq for UserStyle_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyle_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyle_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyle_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyle_Companion with Eq::{equal, not_equal}

///|
pub extend UserStyle_Companion with Hash::{hash_combine, hash}

///|
pub extend UserStyle_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyle_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyle_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyle_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyle_Companion {
  fn as_user_style_companion(Self) -> UserStyle_Companion
}

///|
pub impl IsUserStyle_Companion for UserStyle_Companion with fn as_user_style_companion(
  self,
) {
  self
}

///|
pub extend UserStyle_Companion with IsUserStyle_Companion::{
  as_user_style_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyle_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyle_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyle_Companion::cast(
  obj : T,
) -> UserStyle_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
