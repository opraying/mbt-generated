///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting$BooleanUserStyleSetting
pub struct UserStyleSetting_BooleanUserStyleSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting with fn from_jobject(
  obj,
) {
  UserStyleSetting_BooleanUserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting",
  )
}

///|
pub impl Eq for UserStyleSetting_BooleanUserStyleSetting with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_BooleanUserStyleSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_BooleanUserStyleSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_BooleanUserStyleSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_BooleanUserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_BooleanUserStyleSetting {
  fn as_user_style_setting_boolean_user_style_setting(Self) -> UserStyleSetting_BooleanUserStyleSetting
}

///|
pub impl IsUserStyleSetting_BooleanUserStyleSetting for UserStyleSetting_BooleanUserStyleSetting with fn as_user_style_setting_boolean_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with IsUserStyleSetting_BooleanUserStyleSetting::{
  as_user_style_setting_boolean_user_style_setting,
}

///|
pub impl IsUserStyleSetting for UserStyleSetting_BooleanUserStyleSetting with fn as_user_style_setting(
  self,
) {
  UserStyleSetting::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with IsUserStyleSetting::{
  as_user_style_setting,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_BooleanUserStyleSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_boolean_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"Companion",
  b"Landroidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#Companion>
pub fn UserStyleSetting_BooleanUserStyleSetting::get_companion() -> UserStyleSetting_BooleanUserStyleSetting_Companion {
  match
    f_user_style_setting_boolean_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_BooleanUserStyleSetting_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"getDefaultValue",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#getDefaultValue()>
pub fn UserStyleSetting_BooleanUserStyleSetting::default_value(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> Bool {
  let value = m_user_style_setting_boolean_user_style_setting__default_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_boolean_user_style_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/data/BooleanUserStyleSettingWireFormat;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#BooleanUserStyleSetting(androidx.wear.watchface.style.data.BooleanUserStyleSettingWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsBooleanUserStyleSettingWireFormat] UserStyleSetting_BooleanUserStyleSetting::new(
  wire_format : T,
) -> UserStyleSetting_BooleanUserStyleSetting {
  let made = m_user_style_setting_boolean_user_style_setting__new.invoke_new_obj(
    wire_format.as_boolean_user_style_setting_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_BooleanUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/Collection;Z)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#BooleanUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.Collection,%20boolean)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsCollection,
] UserStyleSetting_BooleanUserStyleSetting::new_id_char_sequence_char_sequence_icon_collection_bool(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  affects_watch_face_layers : T4,
  default_value : Bool,
) -> UserStyleSetting_BooleanUserStyleSetting {
  let args = m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool.borrow_args(
    6,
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
  let held4 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(4, held4)
  args.set_bool(5, default_value)
  let made = m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool.invoke_new(
    args,
  )
  m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => UserStyleSetting_BooleanUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/Collection;ZLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;ZLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#BooleanUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.Collection,%20boolean,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsCollection,
  T6 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_BooleanUserStyleSetting::new_id_char_sequence_char_sequence_icon_collection_bool_watch_face_editor_data(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  affects_watch_face_layers : T4,
  default_value : Bool,
  watch_face_editor_data : T6?,
) -> UserStyleSetting_BooleanUserStyleSetting {
  let args = m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool_watch_face_editor_data.borrow_args(
    7,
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
  let held4 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(4, held4)
  args.set_bool(5, default_value)
  let held6 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(6, held6)
  let made = m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_boolean_user_style_setting__new_id_char_sequence_char_sequence_icon_collection_bool_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => UserStyleSetting_BooleanUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_collection_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/Collection;Z)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#BooleanUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.DisplayText,%20androidx.wear.watchface.style.DisplayText,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData,%20java.util.Collection,%20boolean)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : IsDisplayText,
  T2 : IsDisplayText,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
  T5 : @JavaUtil.IsCollection,
] UserStyleSetting_BooleanUserStyleSetting::new_id_display_text_display_text_icon_watch_face_editor_data_collection_bool(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  watch_face_editor_data : T4?,
  affects_watch_face_layers : T5,
  default_value : Bool,
) -> UserStyleSetting_BooleanUserStyleSetting {
  let args = m_user_style_setting_boolean_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_collection_bool.borrow_args(
    7,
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
  let held5 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(5, held5)
  args.set_bool(6, default_value)
  let made = m_user_style_setting_boolean_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_collection_bool.invoke_new(
    args,
  )
  m_user_style_setting_boolean_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_collection_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => UserStyleSetting_BooleanUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection;Z)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#BooleanUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.Collection,%20boolean)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsCollection,
] UserStyleSetting_BooleanUserStyleSetting::new_id_resources_int_int_icon_collection_bool(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  affects_watch_face_layers : T5,
  default_value : Bool,
) -> UserStyleSetting_BooleanUserStyleSetting {
  let args = m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool.borrow_args(
    7,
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
  let held5 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(5, held5)
  args.set_bool(6, default_value)
  let made = m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool.invoke_new(
    args,
  )
  m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => UserStyleSetting_BooleanUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection;ZLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;ZLandroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#BooleanUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.Collection,%20boolean,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsCollection,
  T7 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_BooleanUserStyleSetting::new_id_resources_int_int_icon_collection_bool_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  affects_watch_face_layers : T5,
  default_value : Bool,
  watch_face_editor_data : T7?,
) -> UserStyleSetting_BooleanUserStyleSetting {
  let args = m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool_watch_face_editor_data.borrow_args(
    8,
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
  let held5 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(5, held5)
  args.set_bool(6, default_value)
  let held7 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(7, held7)
  let made = m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_boolean_user_style_setting__new_id_resources_int_int_icon_collection_bool_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_BooleanUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_boolean_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting", b"toWireFormat",
  b"()Landroidx/wear/watchface/style/data/BooleanUserStyleSettingWireFormat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting#toWireFormat()>
pub fn UserStyleSetting_BooleanUserStyleSetting::to_wire_format(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.BooleanUserStyleSettingWireFormat {
  let value = m_user_style_setting_boolean_user_style_setting__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.BooleanUserStyleSettingWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.BooleanUserStyleSettingWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_BooleanUserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting_BooleanUserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting_BooleanUserStyleSetting::id(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> UserStyleSetting_Id {
  self.as_user_style_setting().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting_BooleanUserStyleSetting::icon(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  self.as_user_style_setting().icon()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting_BooleanUserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  self.as_user_style_setting().watch_face_editor_data()
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting_BooleanUserStyleSetting::options(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  self.as_user_style_setting().options()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting_BooleanUserStyleSetting::default_option_index(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().default_option_index()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_BooleanUserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  self.as_user_style_setting().affected_watch_face_layers()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting_BooleanUserStyleSetting::display_name(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().display_name()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting_BooleanUserStyleSetting::description(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().description()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting_BooleanUserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting_BooleanUserStyleSetting,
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
pub fn UserStyleSetting_BooleanUserStyleSetting::wire_format_options_list(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  self.as_user_style_setting().wire_format_options_list()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting_BooleanUserStyleSetting::default_option(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().default_option()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_BooleanUserStyleSetting::equals(
  self : UserStyleSetting_BooleanUserStyleSetting,
  other : T?,
) -> Bool {
  self.as_user_style_setting().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting_BooleanUserStyleSetting::hash_code(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting_BooleanUserStyleSetting::to_string_(
  self : UserStyleSetting_BooleanUserStyleSetting,
) -> String {
  self.as_user_style_setting().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_BooleanUserStyleSetting::get_option_for_id(
  self : UserStyleSetting_BooleanUserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().get_option_for_id(option_id)
}
