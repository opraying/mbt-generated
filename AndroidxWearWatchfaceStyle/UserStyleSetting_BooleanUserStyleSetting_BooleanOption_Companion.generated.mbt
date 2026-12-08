///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption.Companion>
/// java: androidx.wear.watchface.style.UserStyleSetting$BooleanUserStyleSetting$BooleanOption$Companion
pub struct UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn from_jobject(
  obj,
) {
  UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption$Companion",
  )
}

///|
pub impl Eq for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion {
  fn as_user_style_setting_boolean_user_style_setting_boolean_option_companion(
    Self,
  ) -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion
}

///|
pub impl IsUserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn as_user_style_setting_boolean_user_style_setting_boolean_option_companion(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with IsUserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion::{
  as_user_style_setting_boolean_user_style_setting_boolean_option_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_boolean_user_style_setting_boolean_option_companion__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption$Companion",
  b"from", b"(Z)Landroidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption.Companion#from(boolean)>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion::from(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion,
  value : Bool,
) -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption {
  let args = m_user_style_setting_boolean_user_style_setting_boolean_option_companion__from.borrow_args(
    1,
  )
  args.set_bool(0, value)
  let value = m_user_style_setting_boolean_user_style_setting_boolean_option_companion__from.invoke_obj(
    self.0,
    args,
  )
  m_user_style_setting_boolean_user_style_setting_boolean_option_companion__from.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion::cast(
  obj : T,
) -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
