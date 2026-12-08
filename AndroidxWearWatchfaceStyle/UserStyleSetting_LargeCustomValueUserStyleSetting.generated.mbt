///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting$LargeCustomValueUserStyleSetting
pub struct UserStyleSetting_LargeCustomValueUserStyleSetting(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LargeCustomValueUserStyleSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LargeCustomValueUserStyleSetting with fn from_jobject(
  obj,
) {
  UserStyleSetting_LargeCustomValueUserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LargeCustomValueUserStyleSetting with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting",
  )
}

///|
pub impl Eq for UserStyleSetting_LargeCustomValueUserStyleSetting with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_LargeCustomValueUserStyleSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_LargeCustomValueUserStyleSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_LargeCustomValueUserStyleSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_LargeCustomValueUserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_LargeCustomValueUserStyleSetting {
  fn as_user_style_setting_large_custom_value_user_style_setting(Self) -> UserStyleSetting_LargeCustomValueUserStyleSetting
}

///|
pub impl IsUserStyleSetting_LargeCustomValueUserStyleSetting for UserStyleSetting_LargeCustomValueUserStyleSetting with fn as_user_style_setting_large_custom_value_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with IsUserStyleSetting_LargeCustomValueUserStyleSetting::{
  as_user_style_setting_large_custom_value_user_style_setting,
}

///|
pub impl IsUserStyleSetting for UserStyleSetting_LargeCustomValueUserStyleSetting with fn as_user_style_setting(
  self,
) {
  UserStyleSetting::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with IsUserStyleSetting::{
  as_user_style_setting,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_LargeCustomValueUserStyleSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LargeCustomValueUserStyleSetting with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting#CUSTOM_VALUE_USER_STYLE_SETTING_ID>
pub const UserStyleSetting_LargeCustomValueUserStyleSetting_CUSTOM_VALUE_USER_STYLE_SETTING_ID : String = "CustomValue"

///|
let f_user_style_setting_large_custom_value_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting#Companion>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::get_companion() -> UserStyleSetting_LargeCustomValueUserStyleSetting_Companion {
  match
    f_user_style_setting_large_custom_value_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LargeCustomValueUserStyleSetting_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_LargeCustomValueUserStyleSetting_Companion::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_large_custom_value_user_style_setting__get_option_for_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting",
  b"getOptionForId", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_LargeCustomValueUserStyleSetting::get_option_for_id(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting_large_custom_value_user_style_setting__get_option_for_id.invoke_obj_obj(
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
let m_user_style_setting_large_custom_value_user_style_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/data/CustomValueUserStyleSetting2WireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting#LargeCustomValueUserStyleSetting(androidx.wear.watchface.style.data.CustomValueUserStyleSetting2WireFormat)>
pub fn[
  T : @AndroidxWearWatchfaceStyleData.IsCustomValueUserStyleSetting2WireFormat,
] UserStyleSetting_LargeCustomValueUserStyleSetting::new(
  wire_format : T,
) -> UserStyleSetting_LargeCustomValueUserStyleSetting {
  let made = m_user_style_setting_large_custom_value_user_style_setting__new.invoke_new_obj(
    wire_format.as_custom_value_user_style_setting2wire_format().as_jobject(),
  )
  match made {
    Some(obj) =>
      UserStyleSetting_LargeCustomValueUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LargeCustomValueUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_large_custom_value_user_style_setting__new_collection_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting",
  b"<init>", b"(Ljava/util/Collection;[B)V", false,
)

///|
/// signature: (Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;[B)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting#LargeCustomValueUserStyleSetting(java.util.Collection,%20byte[])>
pub fn[T : @JavaUtil.IsCollection] UserStyleSetting_LargeCustomValueUserStyleSetting::new_collection_array_byte(
  affects_watch_face_layers : T,
  default_value : @JniRuntime.JByteArray,
) -> UserStyleSetting_LargeCustomValueUserStyleSetting {
  let args = m_user_style_setting_large_custom_value_user_style_setting__new_collection_array_byte.borrow_args(
    2,
  )
  let held0 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = default_value.as_jobject()
  args.set_obj(1, held1)
  let made = m_user_style_setting_large_custom_value_user_style_setting__new_collection_array_byte.invoke_new(
    args,
  )
  m_user_style_setting_large_custom_value_user_style_setting__new_collection_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      UserStyleSetting_LargeCustomValueUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LargeCustomValueUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_large_custom_value_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LargeCustomValueUserStyleSetting",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/CustomValueUserStyleSetting2WireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LargeCustomValueUserStyleSetting#toWireFormat()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::to_wire_format(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.CustomValueUserStyleSetting2WireFormat {
  let value = m_user_style_setting_large_custom_value_user_style_setting__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.CustomValueUserStyleSetting2WireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.CustomValueUserStyleSetting2WireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_LargeCustomValueUserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting_LargeCustomValueUserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::id(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> UserStyleSetting_Id {
  self.as_user_style_setting().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::icon(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  self.as_user_style_setting().icon()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  self.as_user_style_setting().watch_face_editor_data()
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::options(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  self.as_user_style_setting().options()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::default_option_index(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().default_option_index()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  self.as_user_style_setting().affected_watch_face_layers()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::display_name(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().display_name()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::description(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().description()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting_LargeCustomValueUserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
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
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::wire_format_options_list(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  self.as_user_style_setting().wire_format_options_list()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::default_option(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().default_option()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_LargeCustomValueUserStyleSetting::equals(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
  other : T?,
) -> Bool {
  self.as_user_style_setting().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::hash_code(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting_LargeCustomValueUserStyleSetting::to_string_(
  self : UserStyleSetting_LargeCustomValueUserStyleSetting,
) -> String {
  self.as_user_style_setting().to_string_()
}
