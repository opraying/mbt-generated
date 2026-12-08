///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting$CustomValueUserStyleSetting
pub struct UserStyleSetting_CustomValueUserStyleSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_CustomValueUserStyleSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_CustomValueUserStyleSetting with fn from_jobject(
  obj,
) {
  UserStyleSetting_CustomValueUserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_CustomValueUserStyleSetting with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting",
  )
}

///|
pub impl Eq for UserStyleSetting_CustomValueUserStyleSetting with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_CustomValueUserStyleSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_CustomValueUserStyleSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_CustomValueUserStyleSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_CustomValueUserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_CustomValueUserStyleSetting {
  fn as_user_style_setting_custom_value_user_style_setting(Self) -> UserStyleSetting_CustomValueUserStyleSetting
}

///|
pub impl IsUserStyleSetting_CustomValueUserStyleSetting for UserStyleSetting_CustomValueUserStyleSetting with fn as_user_style_setting_custom_value_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with IsUserStyleSetting_CustomValueUserStyleSetting::{
  as_user_style_setting_custom_value_user_style_setting,
}

///|
pub impl IsUserStyleSetting for UserStyleSetting_CustomValueUserStyleSetting with fn as_user_style_setting(
  self,
) {
  UserStyleSetting::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with IsUserStyleSetting::{
  as_user_style_setting,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_CustomValueUserStyleSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_CustomValueUserStyleSetting with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting#CUSTOM_VALUE_USER_STYLE_SETTING_ID>
pub const UserStyleSetting_CustomValueUserStyleSetting_CUSTOM_VALUE_USER_STYLE_SETTING_ID : String = "CustomValue"

///|
let f_user_style_setting_custom_value_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting#Companion>
pub fn UserStyleSetting_CustomValueUserStyleSetting::get_companion() -> UserStyleSetting_CustomValueUserStyleSetting_Companion {
  match
    f_user_style_setting_custom_value_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_CustomValueUserStyleSetting_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_CustomValueUserStyleSetting_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting_custom_value_user_style_setting__get_option_for_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting",
  b"getOptionForId", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_CustomValueUserStyleSetting::get_option_for_id(
  self : UserStyleSetting_CustomValueUserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting_custom_value_user_style_setting__get_option_for_id.invoke_obj_obj(
    self.0,
    option_id.as_user_style_setting_option_id().as_jobject(),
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
let m_user_style_setting_custom_value_user_style_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/data/CustomValueUserStyleSettingWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting#CustomValueUserStyleSetting(androidx.wear.watchface.style.data.CustomValueUserStyleSettingWireFormat)>
pub fn[
  T : @AndroidxWearWatchfaceStyleData.IsCustomValueUserStyleSettingWireFormat,
] UserStyleSetting_CustomValueUserStyleSetting::new(
  wire_format : T,
) -> UserStyleSetting_CustomValueUserStyleSetting {
  let made = m_user_style_setting_custom_value_user_style_setting__new.invoke_new_obj(
    wire_format.as_custom_value_user_style_setting_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_CustomValueUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_CustomValueUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_custom_value_user_style_setting__new_collection_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting",
  b"<init>", b"(Ljava/util/Collection;[B)V", false,
)

///|
/// signature: (Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;[B)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting#CustomValueUserStyleSetting(java.util.Collection,%20byte[])>
pub fn[T : @JavaUtil.IsCollection] UserStyleSetting_CustomValueUserStyleSetting::new_collection_array_byte(
  affects_watch_face_layers : T,
  default_value : @JniRuntime.JByteArray,
) -> UserStyleSetting_CustomValueUserStyleSetting {
  let args = m_user_style_setting_custom_value_user_style_setting__new_collection_array_byte.borrow_args(
    2,
  )
  let held0 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = default_value.as_jobject()
  args.set_obj(1, held1)
  let made = m_user_style_setting_custom_value_user_style_setting__new_collection_array_byte.invoke_new(
    args,
  )
  m_user_style_setting_custom_value_user_style_setting__new_collection_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UserStyleSetting_CustomValueUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_CustomValueUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_custom_value_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$CustomValueUserStyleSetting",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/CustomValueUserStyleSettingWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.CustomValueUserStyleSetting#toWireFormat()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::to_wire_format(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.CustomValueUserStyleSettingWireFormat {
  let value = m_user_style_setting_custom_value_user_style_setting__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.CustomValueUserStyleSettingWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.CustomValueUserStyleSettingWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_CustomValueUserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting_CustomValueUserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::id(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> UserStyleSetting_Id {
  self.as_user_style_setting().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::icon(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  self.as_user_style_setting().icon()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  self.as_user_style_setting().watch_face_editor_data()
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::options(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  self.as_user_style_setting().options()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::default_option_index(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().default_option_index()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  self.as_user_style_setting().affected_watch_face_layers()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::display_name(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().display_name()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::description(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().description()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting_CustomValueUserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting_CustomValueUserStyleSetting,
  context : T,
  max_width : Int32,
  max_height : Int32,
) -> Int32 {
  self
  .as_user_style_setting()
  .estimate_wire_size_in_bytes_and_validate_icon_dimensions(
    context, max_width, max_height,
  )
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/data/OptionWireFormat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWireFormatOptionsList()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::wire_format_options_list(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  self.as_user_style_setting().wire_format_options_list()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::default_option(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().default_option()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_CustomValueUserStyleSetting::equals(
  self : UserStyleSetting_CustomValueUserStyleSetting,
  other : T?,
) -> Bool {
  self.as_user_style_setting().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::hash_code(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting_CustomValueUserStyleSetting::to_string_(
  self : UserStyleSetting_CustomValueUserStyleSetting,
) -> String {
  self.as_user_style_setting().to_string_()
}
