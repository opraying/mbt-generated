///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotsOption.Companion>
/// java: androidx.wear.watchface.style.UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotsOption$Companion
pub struct UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn from_jobject(
  obj,
) {
  UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion(
    obj,
  )
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotsOption$Companion",
  )
}

///|
pub impl Eq for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion {
  fn as_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion(
    Self,
  ) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion
}

///|
pub impl IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn as_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion::{
  as_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotsOption$Companion",
  b"inflate", b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;FF)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotsOption;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotsOption.Companion#inflate(android.content.res.Resources,%20android.content.res.XmlResourceParser,%20float,%20float)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion::inflate(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion,
  resources : T0,
  parser : T1,
  complication_scale_x : Float,
  complication_scale_y : Float,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption {
  let args = m_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion__inflate.borrow_args(
    4,
  )
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_resource_parser().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, complication_scale_x)
  args.set_f32(3, complication_scale_y)
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion__inflate.invoke_obj(
    self.0,
    args,
  )
  m_user_style_setting_complication_slots_user_style_setting_complication_slots_option_companion__inflate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion::cast(
  obj : T,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
