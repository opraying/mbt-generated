///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting$DoubleRangeUserStyleSetting
pub struct UserStyleSetting_DoubleRangeUserStyleSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_DoubleRangeUserStyleSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_DoubleRangeUserStyleSetting with fn from_jobject(
  obj,
) {
  UserStyleSetting_DoubleRangeUserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_DoubleRangeUserStyleSetting with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  )
}

///|
pub impl Eq for UserStyleSetting_DoubleRangeUserStyleSetting with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_DoubleRangeUserStyleSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_DoubleRangeUserStyleSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_DoubleRangeUserStyleSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_DoubleRangeUserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_DoubleRangeUserStyleSetting {
  fn as_user_style_setting_double_range_user_style_setting(Self) -> UserStyleSetting_DoubleRangeUserStyleSetting
}

///|
pub impl IsUserStyleSetting_DoubleRangeUserStyleSetting for UserStyleSetting_DoubleRangeUserStyleSetting with fn as_user_style_setting_double_range_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with IsUserStyleSetting_DoubleRangeUserStyleSetting::{
  as_user_style_setting_double_range_user_style_setting,
}

///|
pub impl IsUserStyleSetting for UserStyleSetting_DoubleRangeUserStyleSetting with fn as_user_style_setting(
  self,
) {
  UserStyleSetting::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with IsUserStyleSetting::{
  as_user_style_setting,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_DoubleRangeUserStyleSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_double_range_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#Companion>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::get_companion() -> UserStyleSetting_DoubleRangeUserStyleSetting_Companion {
  match
    f_user_style_setting_double_range_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_DoubleRangeUserStyleSetting_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"getDefaultValue", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#getDefaultValue()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::default_value(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> Double {
  let value = m_user_style_setting_double_range_user_style_setting__default_value.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_double_range_user_style_setting__get_option_for_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"getOptionForId", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_DoubleRangeUserStyleSetting::get_option_for_id(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  let value = m_user_style_setting_double_range_user_style_setting__get_option_for_id.invoke_obj_obj(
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
let m_user_style_setting_double_range_user_style_setting__maximum_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"getMaximumValue", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#getMaximumValue()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::maximum_value(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> Double {
  let value = m_user_style_setting_double_range_user_style_setting__maximum_value.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_double_range_user_style_setting__minimum_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"getMinimumValue", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#getMinimumValue()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::minimum_value(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> Double {
  let value = m_user_style_setting_double_range_user_style_setting__minimum_value.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_double_range_user_style_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/data/DoubleRangeUserStyleSettingWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#DoubleRangeUserStyleSetting(androidx.wear.watchface.style.data.DoubleRangeUserStyleSettingWireFormat)>
pub fn[
  T : @AndroidxWearWatchfaceStyleData.IsDoubleRangeUserStyleSettingWireFormat,
] UserStyleSetting_DoubleRangeUserStyleSetting::new(
  wire_format : T,
) -> UserStyleSetting_DoubleRangeUserStyleSetting {
  let made = m_user_style_setting_double_range_user_style_setting__new.invoke_new_obj(
    wire_format.as_double_range_user_style_setting_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;DDLjava/util/Collection;D)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;DDLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;D)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#DoubleRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20double,%20double,%20java.util.Collection,%20double)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T6 : @JavaUtil.IsCollection,
] UserStyleSetting_DoubleRangeUserStyleSetting::new_id_char_sequence_char_sequence_icon_double_double_collection_double(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  minimum_value : Double,
  maximum_value : Double,
  affects_watch_face_layers : T6,
  default_value : Double,
) -> UserStyleSetting_DoubleRangeUserStyleSetting {
  let args = m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double.borrow_args(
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
  args.set_f64(4, minimum_value)
  args.set_f64(5, maximum_value)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  args.set_f64(7, default_value)
  let made = m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double.invoke_new(
    args,
  )
  m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;DDLjava/util/Collection;DLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;DDLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;DLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#DoubleRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20double,%20double,%20java.util.Collection,%20double,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T6 : @JavaUtil.IsCollection,
  T8 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_DoubleRangeUserStyleSetting::new_id_char_sequence_char_sequence_icon_double_double_collection_double_watch_face_editor_data(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  minimum_value : Double,
  maximum_value : Double,
  affects_watch_face_layers : T6,
  default_value : Double,
  watch_face_editor_data : T8?,
) -> UserStyleSetting_DoubleRangeUserStyleSetting {
  let args = m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double_watch_face_editor_data.borrow_args(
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
  args.set_f64(4, minimum_value)
  args.set_f64(5, maximum_value)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  args.set_f64(7, default_value)
  let held8 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(8, held8)
  let made = m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_double_range_user_style_setting__new_id_char_sequence_char_sequence_icon_double_double_collection_double_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_double_double_collection_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;DDLjava/util/Collection;D)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;DDLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;D)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#DoubleRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.DisplayText,%20androidx.wear.watchface.style.DisplayText,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData,%20double,%20double,%20java.util.Collection,%20double)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : IsDisplayText,
  T2 : IsDisplayText,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
  T7 : @JavaUtil.IsCollection,
] UserStyleSetting_DoubleRangeUserStyleSetting::new_id_display_text_display_text_icon_watch_face_editor_data_double_double_collection_double(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  watch_face_editor_data : T4?,
  minimum_value : Double,
  maximum_value : Double,
  affects_watch_face_layers : T7,
  default_value : Double,
) -> UserStyleSetting_DoubleRangeUserStyleSetting {
  let args = m_user_style_setting_double_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_double_double_collection_double.borrow_args(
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
  args.set_f64(5, minimum_value)
  args.set_f64(6, maximum_value)
  let held7 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  args.set_f64(8, default_value)
  let made = m_user_style_setting_double_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_double_double_collection_double.invoke_new(
    args,
  )
  m_user_style_setting_double_range_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_double_double_collection_double.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;DDLjava/util/Collection;D)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;DDLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;D)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#DoubleRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20double,%20double,%20java.util.Collection,%20double)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T7 : @JavaUtil.IsCollection,
] UserStyleSetting_DoubleRangeUserStyleSetting::new_id_resources_int_int_icon_double_double_collection_double(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  minimum_value : Double,
  maximum_value : Double,
  affects_watch_face_layers : T7,
  default_value : Double,
) -> UserStyleSetting_DoubleRangeUserStyleSetting {
  let args = m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double.borrow_args(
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
  args.set_f64(5, minimum_value)
  args.set_f64(6, maximum_value)
  let held7 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  args.set_f64(8, default_value)
  let made = m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double.invoke_new(
    args,
  )
  m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;DDLjava/util/Collection;DLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;DDLjava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;DLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#DoubleRangeUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20double,%20double,%20java.util.Collection,%20double,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T7 : @JavaUtil.IsCollection,
  T9 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_DoubleRangeUserStyleSetting::new_id_resources_int_int_icon_double_double_collection_double_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  minimum_value : Double,
  maximum_value : Double,
  affects_watch_face_layers : T7,
  default_value : Double,
  watch_face_editor_data : T9?,
) -> UserStyleSetting_DoubleRangeUserStyleSetting {
  let args = m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double_watch_face_editor_data.borrow_args(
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
  args.set_f64(5, minimum_value)
  args.set_f64(6, maximum_value)
  let held7 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  args.set_f64(8, default_value)
  let held9 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(9, held9)
  let made = m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_double_range_user_style_setting__new_id_resources_int_int_icon_double_double_collection_double_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/DoubleRangeUserStyleSettingWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting#toWireFormat()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::to_wire_format(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.DoubleRangeUserStyleSettingWireFormat {
  let value = m_user_style_setting_double_range_user_style_setting__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.DoubleRangeUserStyleSettingWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.DoubleRangeUserStyleSettingWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_DoubleRangeUserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting_DoubleRangeUserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::id(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> UserStyleSetting_Id {
  self.as_user_style_setting().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::icon(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  self.as_user_style_setting().icon()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  self.as_user_style_setting().watch_face_editor_data()
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::options(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  self.as_user_style_setting().options()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::default_option_index(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().default_option_index()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  self.as_user_style_setting().affected_watch_face_layers()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::display_name(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().display_name()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::description(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().description()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting_DoubleRangeUserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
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
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::wire_format_options_list(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  self.as_user_style_setting().wire_format_options_list()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::default_option(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().default_option()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_DoubleRangeUserStyleSetting::equals(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
  other : T?,
) -> Bool {
  self.as_user_style_setting().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::hash_code(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting::to_string_(
  self : UserStyleSetting_DoubleRangeUserStyleSetting,
) -> String {
  self.as_user_style_setting().to_string_()
}
