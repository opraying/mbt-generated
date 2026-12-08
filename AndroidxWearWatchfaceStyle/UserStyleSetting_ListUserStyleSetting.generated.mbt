///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting>
/// java: androidx.wear.watchface.style.UserStyleSetting$ListUserStyleSetting
pub struct UserStyleSetting_ListUserStyleSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ListUserStyleSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ListUserStyleSetting with fn from_jobject(
  obj,
) {
  UserStyleSetting_ListUserStyleSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ListUserStyleSetting with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting")
}

///|
pub impl Eq for UserStyleSetting_ListUserStyleSetting with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_ListUserStyleSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_ListUserStyleSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_ListUserStyleSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_ListUserStyleSetting with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_ListUserStyleSetting with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_ListUserStyleSetting with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_ListUserStyleSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_ListUserStyleSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_ListUserStyleSetting with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_ListUserStyleSetting {
  fn as_user_style_setting_list_user_style_setting(Self) -> UserStyleSetting_ListUserStyleSetting
}

///|
pub impl IsUserStyleSetting_ListUserStyleSetting for UserStyleSetting_ListUserStyleSetting with fn as_user_style_setting_list_user_style_setting(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_ListUserStyleSetting with IsUserStyleSetting_ListUserStyleSetting::{
  as_user_style_setting_list_user_style_setting,
}

///|
pub impl IsUserStyleSetting for UserStyleSetting_ListUserStyleSetting with fn as_user_style_setting(
  self,
) {
  UserStyleSetting::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ListUserStyleSetting with IsUserStyleSetting::{
  as_user_style_setting,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_ListUserStyleSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ListUserStyleSetting with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_list_user_style_setting__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"Companion",
  b"Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#Companion>
pub fn UserStyleSetting_ListUserStyleSetting::get_companion() -> UserStyleSetting_ListUserStyleSetting_Companion {
  match
    f_user_style_setting_list_user_style_setting__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting_list_user_style_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/data/ListUserStyleSettingWireFormat;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.data.ListUserStyleSettingWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsListUserStyleSettingWireFormat] UserStyleSetting_ListUserStyleSetting::new(
  wire_format : T,
) -> UserStyleSetting_ListUserStyleSetting {
  let made = m_user_style_setting_list_user_style_setting__new.invoke_new_obj(
    wire_format.as_list_user_style_setting_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/List;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.List,%20java.util.Collection)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsList,
  T5 : @JavaUtil.IsCollection,
] UserStyleSetting_ListUserStyleSetting::new_id_char_sequence_char_sequence_icon_list_collection(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  options : T4,
  affects_watch_face_layers : T5,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection.borrow_args(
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
  let held4 = options.as_list().as_jobject()
  args.set_obj(4, held4)
  let held5 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(5, held5)
  let made = m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/List;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.List,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.ListUserStyleSetting.ListOption)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsList,
  T5 : @JavaUtil.IsCollection,
  T6 : IsUserStyleSetting_ListUserStyleSetting_ListOption,
] UserStyleSetting_ListUserStyleSetting::new_id_char_sequence_char_sequence_icon_list_collection_list_option(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  options : T4,
  affects_watch_face_layers : T5,
  default_option : T6,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option.borrow_args(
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
  let held4 = options.as_list().as_jobject()
  args.set_obj(4, held4)
  let held5 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(5, held5)
  let held6 = default_option
    .as_user_style_setting_list_user_style_setting_list_option()
    .as_jobject()
  args.set_obj(6, held6)
  let made = m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/List;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.List,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.ListUserStyleSetting.ListOption,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsList,
  T5 : @JavaUtil.IsCollection,
  T6 : IsUserStyleSetting_ListUserStyleSetting_ListOption,
  T7 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_ListUserStyleSetting::new_id_char_sequence_char_sequence_icon_list_collection_list_option_watch_face_editor_data(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  options : T4,
  affects_watch_face_layers : T5,
  default_option : T6,
  watch_face_editor_data : T7?,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option_watch_face_editor_data.borrow_args(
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
  let held4 = options.as_list().as_jobject()
  args.set_obj(4, held4)
  let held5 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(5, held5)
  let held6 = default_option
    .as_user_style_setting_list_user_style_setting_list_option()
    .as_jobject()
  args.set_obj(6, held6)
  let held7 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(7, held7)
  let made = m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_char_sequence_char_sequence_icon_list_collection_list_option_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_list_collection_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/List;Ljava/util/Collection;I)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;I)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.DisplayText,%20androidx.wear.watchface.style.DisplayText,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData,%20java.util.List,%20java.util.Collection,%20int)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : IsDisplayText,
  T2 : IsDisplayText,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
  T5 : @JavaUtil.IsList,
  T6 : @JavaUtil.IsCollection,
] UserStyleSetting_ListUserStyleSetting::new_id_display_text_display_text_icon_watch_face_editor_data_list_collection_int(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  watch_face_editor_data : T4?,
  options : T5,
  affects_watch_face_layers : T6,
  default_option_index : Int32,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_list_collection_int.borrow_args(
    8,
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
  let held5 = options.as_list().as_jobject()
  args.set_obj(5, held5)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  args.set_i32(7, default_option_index)
  let made = m_user_style_setting_list_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_list_collection_int.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_display_text_display_text_icon_watch_face_editor_data_list_collection_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/List;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.List,%20java.util.Collection)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsList,
  T6 : @JavaUtil.IsCollection,
] UserStyleSetting_ListUserStyleSetting::new_id_resources_int_int_icon_list_collection(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  options : T5,
  affects_watch_face_layers : T6,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection.borrow_args(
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
  let held5 = options.as_list().as_jobject()
  args.set_obj(5, held5)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  let made = m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/List;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.List,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.ListUserStyleSetting.ListOption)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsList,
  T6 : @JavaUtil.IsCollection,
  T7 : IsUserStyleSetting_ListUserStyleSetting_ListOption,
] UserStyleSetting_ListUserStyleSetting::new_id_resources_int_int_icon_list_collection_list_option(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  options : T5,
  affects_watch_face_layers : T6,
  default_option : T7,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option.borrow_args(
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
  let held5 = options.as_list().as_jobject()
  args.set_obj(5, held5)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  let held7 = default_option
    .as_user_style_setting_list_user_style_setting_list_option()
    .as_jobject()
  args.set_obj(7, held7)
  let made = m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/List;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;>;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#ListUserStyleSetting(androidx.wear.watchface.style.UserStyleSetting.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.List,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.ListUserStyleSetting.ListOption,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsList,
  T6 : @JavaUtil.IsCollection,
  T7 : IsUserStyleSetting_ListUserStyleSetting_ListOption,
  T8 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_ListUserStyleSetting::new_id_resources_int_int_icon_list_collection_list_option_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  description_resource_id : Int32,
  icon : T4?,
  options : T5,
  affects_watch_face_layers : T6,
  default_option : T7,
  watch_face_editor_data : T8?,
) -> UserStyleSetting_ListUserStyleSetting {
  let args = m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option_watch_face_editor_data.borrow_args(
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
  let held5 = options.as_list().as_jobject()
  args.set_obj(5, held5)
  let held6 = affects_watch_face_layers.as_collection().as_jobject()
  args.set_obj(6, held6)
  let held7 = default_option
    .as_user_style_setting_list_user_style_setting_list_option()
    .as_jobject()
  args.set_obj(7, held7)
  let held8 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(8, held8)
  let made = m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting__new_id_resources_int_int_icon_list_collection_list_option_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => UserStyleSetting_ListUserStyleSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting", b"toWireFormat",
  b"()Landroidx/wear/watchface/style/data/ListUserStyleSettingWireFormat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting#toWireFormat()>
pub fn UserStyleSetting_ListUserStyleSetting::to_wire_format(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @AndroidxWearWatchfaceStyleData.ListUserStyleSettingWireFormat {
  let value = m_user_style_setting_list_user_style_setting__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.ListUserStyleSettingWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.ListUserStyleSettingWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_ListUserStyleSetting::cast(
  obj : T,
) -> UserStyleSetting_ListUserStyleSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getId()>
pub fn UserStyleSetting_ListUserStyleSetting::id(
  self : UserStyleSetting_ListUserStyleSetting,
) -> UserStyleSetting_Id {
  self.as_user_style_setting().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getIcon()>
pub fn UserStyleSetting_ListUserStyleSetting::icon(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @AndroidGraphicsDrawable.Icon? {
  self.as_user_style_setting().icon()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getWatchFaceEditorData()>
pub fn UserStyleSetting_ListUserStyleSetting::watch_face_editor_data(
  self : UserStyleSetting_ListUserStyleSetting,
) -> UserStyleSetting_WatchFaceEditorData? {
  self.as_user_style_setting().watch_face_editor_data()
}

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptions()>
pub fn UserStyleSetting_ListUserStyleSetting::options(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  self.as_user_style_setting().options()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOptionIndex()>
pub fn UserStyleSetting_ListUserStyleSetting::default_option_index(
  self : UserStyleSetting_ListUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().default_option_index()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_ListUserStyleSetting::affected_watch_face_layers(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  self.as_user_style_setting().affected_watch_face_layers()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDisplayName()>
pub fn UserStyleSetting_ListUserStyleSetting::display_name(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().display_name()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDescription()>
pub fn UserStyleSetting_ListUserStyleSetting::description(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @JavaLang.CharSequence {
  self.as_user_style_setting().description()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#estimateWireSizeInBytesAndValidateIconDimensions(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserStyleSetting_ListUserStyleSetting::estimate_wire_size_in_bytes_and_validate_icon_dimensions(
  self : UserStyleSetting_ListUserStyleSetting,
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
pub fn UserStyleSetting_ListUserStyleSetting::wire_format_options_list(
  self : UserStyleSetting_ListUserStyleSetting,
) -> @JavaUtil.List[@AndroidxWearWatchfaceStyleData.OptionWireFormat] {
  self.as_user_style_setting().wire_format_options_list()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getDefaultOption()>
pub fn UserStyleSetting_ListUserStyleSetting::default_option(
  self : UserStyleSetting_ListUserStyleSetting,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().default_option()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_ListUserStyleSetting::equals(
  self : UserStyleSetting_ListUserStyleSetting,
  other : T?,
) -> Bool {
  self.as_user_style_setting().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#hashCode()>
pub fn UserStyleSetting_ListUserStyleSetting::hash_code(
  self : UserStyleSetting_ListUserStyleSetting,
) -> Int32 {
  self.as_user_style_setting().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#toString()>
pub fn UserStyleSetting_ListUserStyleSetting::to_string_(
  self : UserStyleSetting_ListUserStyleSetting,
) -> String {
  self.as_user_style_setting().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting#getOptionForId(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_ListUserStyleSetting::get_option_for_id(
  self : UserStyleSetting_ListUserStyleSetting,
  option_id : T,
) -> UserStyleSetting_Option {
  self.as_user_style_setting().get_option_for_id(option_id)
}
