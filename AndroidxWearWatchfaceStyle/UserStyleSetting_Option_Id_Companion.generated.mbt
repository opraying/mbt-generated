///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option.Id.Companion>
/// java: androidx.wear.watchface.style.UserStyleSetting$Option$Id$Companion
pub struct UserStyleSetting_Option_Id_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option_Id_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option_Id_Companion with fn from_jobject(
  obj,
) {
  UserStyleSetting_Option_Id_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option_Id_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$Option$Id$Companion")
}

///|
pub impl Eq for UserStyleSetting_Option_Id_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_Option_Id_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_Option_Id_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_Option_Id_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_Option_Id_Companion with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_Option_Id_Companion with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_Option_Id_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_Option_Id_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_Option_Id_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_Option_Id_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_Option_Id_Companion {
  fn as_user_style_setting_option_id_companion(Self) -> UserStyleSetting_Option_Id_Companion
}

///|
pub impl IsUserStyleSetting_Option_Id_Companion for UserStyleSetting_Option_Id_Companion with fn as_user_style_setting_option_id_companion(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_Option_Id_Companion with IsUserStyleSetting_Option_Id_Companion::{
  as_user_style_setting_option_id_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_Option_Id_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_Option_Id_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_Option_Id_Companion::cast(
  obj : T,
) -> UserStyleSetting_Option_Id_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
