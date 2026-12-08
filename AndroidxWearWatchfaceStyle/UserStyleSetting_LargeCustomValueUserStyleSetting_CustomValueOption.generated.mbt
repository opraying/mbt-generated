///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption>
/// java: androidx.wear.watchface.style.UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption
pub struct UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn from_jobject(
  obj,
) {
  UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption",
  )
}

///|
pub impl Eq for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption {
  fn as_user_style_setting_large_custom_value_user_style_setting_custom_value_option(
    Self,
  ) -> UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption
}

///|
pub impl IsUserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn as_user_style_setting_large_custom_value_user_style_setting_custom_value_option(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with IsUserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::{
  as_user_style_setting_large_custom_value_user_style_setting_custom_value_option,
}

///|
pub impl IsUserStyleSetting_Option for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn as_user_style_setting_option(
  self,
) {
  UserStyleSetting_Option::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with IsUserStyleSetting_Option::{
  as_user_style_setting_option,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_large_custom_value_user_style_setting_custom_value_option__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption#Companion>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::get_companion() -> UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption_Companion {
  match
    f_user_style_setting_large_custom_value_user_style_setting_custom_value_option__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption_Companion::from_jobject(
        obj,
      )
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption#MAX_SIZE>
pub const UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption_MAX_SIZE : Int32 = 125000

///|
let m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__custom_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption",
  b"getCustomValue", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption#getCustomValue()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::custom_value(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
) -> @JniRuntime.JByteArray {
  let value = m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__custom_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption",
  b"<init>", b"(Landroidx/wear/watchface/style/data/CustomValueOption2WireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption#CustomValueOption(androidx.wear.watchface.style.data.CustomValueOption2WireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsCustomValueOption2WireFormat] UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::new(
  wire_format : T,
) -> UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption {
  let made = m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__new.invoke_new_obj(
    wire_format.as_custom_value_option2wire_format().as_jobject(),
  )
  match made {
    Some(obj) =>
      UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption",
  b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption#CustomValueOption(byte[])>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::new_array_byte(
  custom_value : @JniRuntime.JByteArray,
) -> UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption {
  let made = m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__new_array_byte.invoke_new_obj(
    custom_value.as_jobject(),
  )
  match made {
    Some(obj) =>
      UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$CustomValueOption",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/CustomValueOption2WireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting.CustomValueOption#toWireFormat()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::to_wire_format(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
) -> @AndroidxWearWatchfaceStyleData.CustomValueOption2WireFormat {
  let value = m_user_style_setting_large_custom_value_user_style_setting_custom_value_option__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.CustomValueOption2WireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.CustomValueOption2WireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::cast(
  obj : T,
) -> UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getId()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::id(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
) -> UserStyleSetting_Option_Id {
  self.as_user_style_setting_option().id()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getChildSettings()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::child_settings(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
) -> @JavaUtil.Collection[UserStyleSetting] {
  self.as_user_style_setting_option().child_settings()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::equals(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
  other : T?,
) -> Bool {
  self.as_user_style_setting_option().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#hashCode()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::hash_code(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
) -> Int32 {
  self.as_user_style_setting_option().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#toString()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption::to_string_(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting_CustomValueOption,
) -> String {
  self.as_user_style_setting_option().to_string_()
}
