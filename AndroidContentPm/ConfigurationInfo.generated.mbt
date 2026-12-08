///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo>
/// java: android.content.pm.ConfigurationInfo
pub struct ConfigurationInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConfigurationInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConfigurationInfo with fn from_jobject(obj) {
  ConfigurationInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConfigurationInfo with fn static_class_name() {
  Some(b"android/content/pm/ConfigurationInfo")
}

///|
pub impl Eq for ConfigurationInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConfigurationInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConfigurationInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConfigurationInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConfigurationInfo with Eq::{equal, not_equal}

///|
pub extend ConfigurationInfo with Hash::{hash_combine, hash}

///|
pub extend ConfigurationInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ConfigurationInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConfigurationInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConfigurationInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfigurationInfo {
  fn as_configuration_info(Self) -> ConfigurationInfo
}

///|
pub impl IsConfigurationInfo for ConfigurationInfo with fn as_configuration_info(
  self,
) {
  self
}

///|
pub extend ConfigurationInfo with IsConfigurationInfo::{as_configuration_info}

///|
pub impl @AndroidOs.IsParcelable for ConfigurationInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ConfigurationInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ConfigurationInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConfigurationInfo with @JavaLang.IsObject::{as_object}

///|
let f_configuration_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ConfigurationInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ConfigurationInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#CREATOR>
pub fn ConfigurationInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_configuration_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#GL_ES_VERSION_UNDEFINED>
pub const ConfigurationInfo_GL_ES_VERSION_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#INPUT_FEATURE_FIVE_WAY_NAV>
pub const ConfigurationInfo_INPUT_FEATURE_FIVE_WAY_NAV : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#INPUT_FEATURE_HARD_KEYBOARD>
pub const ConfigurationInfo_INPUT_FEATURE_HARD_KEYBOARD : Int32 = 1

///|
let f_configuration_info__req_gl_es_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ConfigurationInfo", b"reqGlEsVersion", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#reqGlEsVersion>
pub fn ConfigurationInfo::get_req_gl_es_version(
  self : ConfigurationInfo,
) -> Int32 {
  f_configuration_info__req_gl_es_version.get_i32(self.0)
}

///|
pub fn ConfigurationInfo::set_req_gl_es_version(
  self : ConfigurationInfo,
  value : Int32,
) -> Unit {
  f_configuration_info__req_gl_es_version.set_i32(self.0, value)
}

///|
let f_configuration_info__req_input_features : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ConfigurationInfo", b"reqInputFeatures", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#reqInputFeatures>
pub fn ConfigurationInfo::get_req_input_features(
  self : ConfigurationInfo,
) -> Int32 {
  f_configuration_info__req_input_features.get_i32(self.0)
}

///|
pub fn ConfigurationInfo::set_req_input_features(
  self : ConfigurationInfo,
  value : Int32,
) -> Unit {
  f_configuration_info__req_input_features.set_i32(self.0, value)
}

///|
let f_configuration_info__req_keyboard_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ConfigurationInfo", b"reqKeyboardType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#reqKeyboardType>
pub fn ConfigurationInfo::get_req_keyboard_type(
  self : ConfigurationInfo,
) -> Int32 {
  f_configuration_info__req_keyboard_type.get_i32(self.0)
}

///|
pub fn ConfigurationInfo::set_req_keyboard_type(
  self : ConfigurationInfo,
  value : Int32,
) -> Unit {
  f_configuration_info__req_keyboard_type.set_i32(self.0, value)
}

///|
let f_configuration_info__req_navigation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ConfigurationInfo", b"reqNavigation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#reqNavigation>
pub fn ConfigurationInfo::get_req_navigation(self : ConfigurationInfo) -> Int32 {
  f_configuration_info__req_navigation.get_i32(self.0)
}

///|
pub fn ConfigurationInfo::set_req_navigation(
  self : ConfigurationInfo,
  value : Int32,
) -> Unit {
  f_configuration_info__req_navigation.set_i32(self.0, value)
}

///|
let f_configuration_info__req_touch_screen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ConfigurationInfo", b"reqTouchScreen", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#reqTouchScreen>
pub fn ConfigurationInfo::get_req_touch_screen(
  self : ConfigurationInfo,
) -> Int32 {
  f_configuration_info__req_touch_screen.get_i32(self.0)
}

///|
pub fn ConfigurationInfo::set_req_touch_screen(
  self : ConfigurationInfo,
  value : Int32,
) -> Unit {
  f_configuration_info__req_touch_screen.set_i32(self.0, value)
}

///|
let m_configuration_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ConfigurationInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#describeContents()>
pub fn ConfigurationInfo::describe_contents(self : ConfigurationInfo) -> Int32 {
  let value = m_configuration_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_configuration_info__gl_es_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ConfigurationInfo", b"getGlEsVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#getGlEsVersion()>
pub fn ConfigurationInfo::gl_es_version(self : ConfigurationInfo) -> String? {
  let value = m_configuration_info__gl_es_version.invoke_string_0(self.0)
  value
}

///|
let m_configuration_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ConfigurationInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#ConfigurationInfo()>
pub fn ConfigurationInfo::new() -> ConfigurationInfo {
  let made = m_configuration_info__new.invoke_new_0()
  match made {
    Some(obj) => ConfigurationInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConfigurationInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration_info__new_configuration_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ConfigurationInfo", b"<init>", b"(Landroid/content/pm/ConfigurationInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#ConfigurationInfo(android.content.pm.ConfigurationInfo)>
pub fn[T : IsConfigurationInfo] ConfigurationInfo::new_configuration_info(
  orig : T,
) -> ConfigurationInfo {
  let made = m_configuration_info__new_configuration_info.invoke_new_obj(
    orig.as_configuration_info().as_jobject(),
  )
  match made {
    Some(obj) => ConfigurationInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConfigurationInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ConfigurationInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#toString()>
pub fn ConfigurationInfo::to_string_(self : ConfigurationInfo) -> String? {
  let value = m_configuration_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_configuration_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ConfigurationInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ConfigurationInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ConfigurationInfo::write_to_parcel(
  self : ConfigurationInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_configuration_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ConfigurationInfo::cast(
  obj : T,
) -> ConfigurationInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
