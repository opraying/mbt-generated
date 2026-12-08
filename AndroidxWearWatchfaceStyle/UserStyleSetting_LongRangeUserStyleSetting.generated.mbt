///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting$LongRangeUserStyleSetting
pub struct UserStyleSetting_LongRangeUserStyleSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting with fn from_jobject(
  obj,
) {
  UserStyleSetting_LongRangeUserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting",
  )
}

///|
pub impl Eq for UserStyleSetting_LongRangeUserStyleSetting with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_LongRangeUserStyleSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_LongRangeUserStyleSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_LongRangeUserStyleSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_LongRangeUserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_LongRangeUserStyleSetting {
  fn as_user_style_setting_long_range_user_style_setting(Self) -> UserStyleSetting_LongRangeUserStyleSetting
}

///|
pub impl IsUserStyleSetting_LongRangeUserStyleSetting for UserStyleSetting_LongRangeUserStyleSetting with fn as_user_style_setting_long_range_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with IsUserStyleSetting_LongRangeUserStyleSetting::{
  as_user_style_setting_long_range_user_style_setting,
}

///|
pub impl IsUserStyleSetting for UserStyleSetting_LongRangeUserStyleSetting with fn as_user_style_setting(
  self,
) {
  UserStyleSetting::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with IsUserStyleSetting::{
  as_user_style_setting,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_LongRangeUserStyleSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_long_range_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"Companion",
  b"Landroidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#Companion>
pub fn UserStyleSetting_LongRangeUserStyleSetting::get_companion() -> UserStyleSetting_LongRangeUserStyleSetting_Companion {
  match
    f_user_style_setting_long_range_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_LongRangeUserStyleSetting_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"getDefaultValue",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#getDefaultValue()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::default_value(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> Int64 {
  let value = m_user_style_setting_long_range_user_style_setting__default_value.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_long_range_user_style_setting__get_option_for_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"getOptionForId",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_LongRangeUserStyleSetting::get_option_for_id(
  self : UserStyleSetting_LongRangeUserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting_long_range_user_style_setting__get_option_for_id.invoke_obj_obj(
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
let m_user_style_setting_long_range_user_style_setting__maximum_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"getMaximumValue",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#getMaximumValue()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::maximum_value(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> Int64 {
  let value = m_user_style_setting_long_range_user_style_setting__maximum_value.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_long_range_user_style_setting__minimum_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"getMinimumValue",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#getMinimumValue()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::minimum_value(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> Int64 {
  let value = m_user_style_setting_long_range_user_style_setting__minimum_value.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_long_range_user_style_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/data/LongRangeUserStyleSettingWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#LongRangeUserStyleSetting(androidx.wear.watchface.style.data.LongRangeUserStyleSettingWireFormat)>
pub fn[
  T : @AndroidxWearWatchfaceStyleData.IsLongRangeUserStyleSettingWireFormat,
] UserStyleSetting_LongRangeUserStyleSetting::new(
  wire_format : T,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let made = m_user_style_setting_long_range_user_style_setting__new.invoke_new_obj(
    wire_format.as_long_range_user_style_setting_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;JJLjava/util/Collection;J)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;JJLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;J)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#LongRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20long,%20long,%20java.util.Collection,%20long)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T6 : @JavaUtil.IsCollection,
] UserStyleSetting_LongRangeUserStyleSetting::new_id_char_sequence_char_sequence_icon_long_long_collection_long(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  minimum_value : Int64,
  maximum_value : Int64,
  affects_watch_face_layers : T6,
  default_value : Int64,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let args = m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long.borrow_args(
    8,
  )
  let held0 = id.as_user_style_setting_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_name.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = description.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i64(4, minimum_value)
  args.set_i64(5, maximum_value)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  args.set_i64(7, default_value)
  let made = m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long.invoke_new(
    args,
  )
  m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;JJLjava/util/Collection;JLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;JJLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;JLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#LongRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20long,%20long,%20java.util.Collection,%20long,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T6 : @JavaUtil.IsCollection,
  T8 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_LongRangeUserStyleSetting::new_id_char_sequence_char_sequence_icon_long_long_collection_long_watch_face_editor_data(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  minimum_value : Int64,
  maximum_value : Int64,
  affects_watch_face_layers : T6,
  default_value : Int64,
  watch_face_editor_data : T8?,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let args = m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long_watch_face_editor_data.borrow_args(
    9,
  )
  let held0 = id.as_user_style_setting_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_name.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = description.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i64(4, minimum_value)
  args.set_i64(5, maximum_value)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  args.set_i64(7, default_value)
  let held8 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(8, held8)
  let made = m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_long_range_user_style_setting__new_id_char_sequence_char_sequence_icon_long_long_collection_long_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_long_long_collection_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;JJLjava/util/Collection;J)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;JJLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;J)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#LongRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.DisplayText,%20androidx.wear.watchface.style.DisplayText,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData,%20long,%20long,%20java.util.Collection,%20long)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : IsDisplayText,
  T2 : IsDisplayText,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
  T7 : @JavaUtil.IsCollection,
] UserStyleSetting_LongRangeUserStyleSetting::new_id_display_text_display_text_icon_watch_face_editor_data_long_long_collection_long(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  watch_face_editor_data : T4?,
  minimum_value : Int64,
  maximum_value : Int64,
  affects_watch_face_layers : T7,
  default_value : Int64,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let args = m_user_style_setting_long_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_long_long_collection_long.borrow_args(
    9,
  )
  let held0 = id.as_user_style_setting_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_name.as_display_text().as_jobject()
  args.set_obj(1, held1)
  let held2 = description.as_display_text().as_jobject()
  args.set_obj(2, held2)
  let held3 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i64(5, minimum_value)
  args.set_i64(6, maximum_value)
  let held7 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, default_value)
  let made = m_user_style_setting_long_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_long_long_collection_long.invoke_new(
    args,
  )
  m_user_style_setting_long_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_long_long_collection_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;JJLjava/util/Collection;J)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;JJLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;J)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#LongRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20long,%20long,%20java.util.Collection,%20long)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T7 : @JavaUtil.IsCollection,
] UserStyleSetting_LongRangeUserStyleSetting::new_id_resources_int_int_icon_long_long_collection_long(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  minimum_value : Int64,
  maximum_value : Int64,
  affects_watch_face_layers : T7,
  default_value : Int64,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let args = m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long.borrow_args(
    9,
  )
  let held0 = id.as_user_style_setting_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  args.set_i32(3, description_resource_id)
  let held4 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i64(5, minimum_value)
  args.set_i64(6, maximum_value)
  let held7 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, default_value)
  let made = m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long.invoke_new(
    args,
  )
  m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;JJLjava/util/Collection;JLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;JJLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;JLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#LongRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20long,%20long,%20java.util.Collection,%20long,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T7 : @JavaUtil.IsCollection,
  T9 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_LongRangeUserStyleSetting::new_id_resources_int_int_icon_long_long_collection_long_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  minimum_value : Int64,
  maximum_value : Int64,
  affects_watch_face_layers : T7,
  default_value : Int64,
  watch_face_editor_data : T9?,
) -> UserStyleSetting_LongRangeUserStyleSetting {
  let args = m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long_watch_face_editor_data.borrow_args(
    10,
  )
  let held0 = id.as_user_style_setting_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  args.set_i32(3, description_resource_id)
  let held4 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i64(5, minimum_value)
  args.set_i64(6, maximum_value)
  let held7 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, default_value)
  let held9 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(9, held9)
  let made = m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_long_range_user_style_setting__new_id_resources_int_int_icon_long_long_collection_long_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => UserStyleSetting_LongRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting", b"toWireFormat",
  b"()Landroidx/wear/watchface/style/data/LongRangeUserStyleSettingWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting#toWireFormat()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::to_wire_format(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.LongRangeUserStyleSettingWireFormat {
  let value = m_user_style_setting_long_range_user_style_setting__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.LongRangeUserStyleSettingWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.LongRangeUserStyleSettingWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_LongRangeUserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting_LongRangeUserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::id(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> UserStyleSetting_Id {
  self.as_user_style_setting().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::icon(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  self.as_user_style_setting().icon()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  self.as_user_style_setting().watch_face_editor_data()
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::options(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  self.as_user_style_setting().options()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::default_option_index(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().default_option_index()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  self.as_user_style_setting().affected_watch_face_layers()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::display_name(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().display_name()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::description(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().description()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting_LongRangeUserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting_LongRangeUserStyleSetting,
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
pub fn UserStyleSetting_LongRangeUserStyleSetting::wire_format_options_list(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  self.as_user_style_setting().wire_format_options_list()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::default_option(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().default_option()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_LongRangeUserStyleSetting::equals(
  self : UserStyleSetting_LongRangeUserStyleSetting,
  other : T?,
) -> Bool {
  self.as_user_style_setting().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::hash_code(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting_LongRangeUserStyleSetting::to_string_(
  self : UserStyleSetting_LongRangeUserStyleSetting,
) -> String {
  self.as_user_style_setting().to_string_()
}
