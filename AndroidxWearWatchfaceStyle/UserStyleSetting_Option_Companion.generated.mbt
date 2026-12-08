///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option.Companion>
/// java: androidx.wear.watchface.style.UserStyleSetting$Option$Companion
pub struct UserStyleSetting_Option_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option_Companion with fn from_jobject(
  obj,
) {
  UserStyleSetting_Option_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$Option$Companion")
}

///|
pub impl Eq for UserStyleSetting_Option_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_Option_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_Option_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_Option_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_Option_Companion with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_Option_Companion with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_Option_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_Option_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_Option_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_Option_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_Option_Companion {
  fn as_user_style_setting_option_companion(Self) -> UserStyleSetting_Option_Companion
}

///|
pub impl IsUserStyleSetting_Option_Companion for UserStyleSetting_Option_Companion with fn as_user_style_setting_option_companion(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_Option_Companion with IsUserStyleSetting_Option_Companion::{
  as_user_style_setting_option_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_Option_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_Option_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_option_companion__create_from_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option$Companion", b"createFromWireFormat",
  b"(Landroidx/wear/watchface/style/data/OptionWireFormat;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option.Companion#createFromWireFormat(androidx.wear.watchface.style.data.OptionWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsOptionWireFormat] UserStyleSetting_Option_Companion::create_from_wire_format(
  self : UserStyleSetting_Option_Companion,
  wire_format : T,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting_option_companion__create_from_wire_format.invoke_obj_obj(
    self.0,
    wire_format.as_option_wire_format().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Option::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Option::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_Option_Companion::cast(
  obj : T,
) -> UserStyleSetting_Option_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
