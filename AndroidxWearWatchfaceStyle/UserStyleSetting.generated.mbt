///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting
pub struct UserStyleSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting with fn from_jobject(obj) {
  UserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting")
}

///|
pub impl Eq for UserStyleSetting with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting {
  fn as_user_style_setting(Self) -> UserStyleSetting
}

///|
pub impl IsUserStyleSetting for UserStyleSetting with fn as_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting with IsUserStyleSetting::{as_user_style_setting}

///|
pub impl @JavaLang.IsObject for UserStyleSetting with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting with @JavaLang.IsObject::{as_object}

///|
let f_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#Companion>
pub fn UserStyleSetting::get_companion() -> UserStyleSetting_Companion {
  match f_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting__affected_watch_face_layers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getAffectedWatchFaceLayers",
  b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  let value = m_user_style_setting__affected_watch_face_layers.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
let m_user_style_setting__default_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getDefaultOption", b"()Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting::default_option(
  self : UserStyleSetting,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting__default_option.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Option::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Option::from_jobject(obj)
  }
}

///|
let m_user_style_setting__default_option_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getDefaultOptionIndex", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting::default_option_index(self : UserStyleSetting) -> Int32 {
  let value = m_user_style_setting__default_option_index.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_setting__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting::description(
  self : UserStyleSetting,
) -> @JavaLang.CharSequence {
  let value = m_user_style_setting__description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_user_style_setting__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getDisplayName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting::display_name(
  self : UserStyleSetting,
) -> @JavaLang.CharSequence {
  let value = m_user_style_setting__display_name.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_user_style_setting__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting::equals(
  self : UserStyleSetting,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_setting__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style_setting__estimate_wire_size_in_bytes_and_validate_icon_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"estimateWireSizeInBytesAndValidateIconDimensions",
  b"(Landroid/content/Context;II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting,
  context : T,
  max_width : Int32,
  max_height : Int32,
) -> Int32 {
  let args = m_user_style_setting__estimate_wire_size_in_bytes_and_validate_icon_dimensions.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_width)
  args.set_i32(2, max_height)
  let value = m_user_style_setting__estimate_wire_size_in_bytes_and_validate_icon_dimensions.invoke_i32(
    self.0,
    args,
  )
  m_user_style_setting__estimate_wire_size_in_bytes_and_validate_icon_dimensions.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_user_style_setting__get_option_for_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getOptionForId", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting::get_option_for_id(
  self : UserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting__get_option_for_id.invoke_obj_obj(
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
let m_user_style_setting__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting::hash_code(self : UserStyleSetting) -> Int32 {
  let value = m_user_style_setting__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_setting__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting::icon(
  self : UserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_user_style_setting__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_user_style_setting__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getId", b"()Landroidx/wear/watchface/style/UserStyleSetting$Id;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting::id(self : UserStyleSetting) -> UserStyleSetting_Id {
  let value = m_user_style_setting__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Id::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Id::from_jobject(obj)
  }
}

///|
let m_user_style_setting__options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getOptions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting::options(
  self : UserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  let value = m_user_style_setting__options.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_user_style_setting__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting::to_string_(self : UserStyleSetting) -> String {
  let value = m_user_style_setting__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/UserStyleSettingWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toWireFormat()>
pub fn UserStyleSetting::to_wire_format(
  self : UserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.UserStyleSettingWireFormat {
  let value = m_user_style_setting__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.UserStyleSettingWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.UserStyleSettingWireFormat::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting__watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getWatchFaceEditorData", b"()Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  let value = m_user_style_setting__watch_face_editor_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_WatchFaceEditorData::from_jobject(obj))
  }
}

///|
let m_user_style_setting__wire_format_options_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting", b"getWireFormatOptionsList",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/data/OptionWireFormat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWireFormatOptionsList()>
pub fn UserStyleSetting::wire_format_options_list(
  self : UserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  let value = m_user_style_setting__wire_format_options_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}
