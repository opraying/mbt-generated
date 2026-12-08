///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.Companion>
/// java: androidx.wear.watchface.style.UserStyleSetting$LongRangeUserStyleSetting$Companion
pub struct UserStyleSetting_LongRangeUserStyleSetting_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn from_jobject(
  obj,
) {
  UserStyleSetting_LongRangeUserStyleSetting_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$Companion",
  )
}

///|
pub impl Eq for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_LongRangeUserStyleSetting_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_LongRangeUserStyleSetting_Companion {
  fn as_user_style_setting_long_range_user_style_setting_companion(Self) -> UserStyleSetting_LongRangeUserStyleSetting_Companion
}

///|
pub impl IsUserStyleSetting_LongRangeUserStyleSetting_Companion for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn as_user_style_setting_long_range_user_style_setting_companion(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with IsUserStyleSetting_LongRangeUserStyleSetting_Companion::{
  as_user_style_setting_long_range_user_style_setting_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_LongRangeUserStyleSetting_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_long_range_user_style_setting_companion__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$Companion",
  b"inflate", b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.Companion#inflate(android.content.res.Resources,%20android.content.res.XmlResourceParser)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
] UserStyleSetting_LongRangeUserStyleSetting_Companion::inflate(
  self : UserStyleSetting_LongRangeUserStyleSetting_Companion,
  resources : T0,
  parser : T1,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let value = m_user_style_setting_long_range_user_style_setting_companion__inflate.invoke_obj_obj_obj(
    self.0,
    resources.as_resources().as_jobject(),
    parser.as_xml_resource_parser().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_LongRangeUserStyleSetting_Companion::cast(
  obj : T,
) -> UserStyleSetting_LongRangeUserStyleSetting_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
