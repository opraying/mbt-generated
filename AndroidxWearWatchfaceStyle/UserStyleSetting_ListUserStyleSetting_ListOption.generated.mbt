///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption>
/// java: androidx.wear.watchface.style.UserStyleSetting$ListUserStyleSetting$ListOption
pub struct UserStyleSetting_ListUserStyleSetting_ListOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ListUserStyleSetting_ListOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ListUserStyleSetting_ListOption with fn from_jobject(
  obj,
) {
  UserStyleSetting_ListUserStyleSetting_ListOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ListUserStyleSetting_ListOption with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  )
}

///|
pub impl Eq for UserStyleSetting_ListUserStyleSetting_ListOption with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_ListUserStyleSetting_ListOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_ListUserStyleSetting_ListOption with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_ListUserStyleSetting_ListOption with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_ListUserStyleSetting_ListOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_ListUserStyleSetting_ListOption {
  fn as_user_style_setting_list_user_style_setting_list_option(Self) -> UserStyleSetting_ListUserStyleSetting_ListOption
}

///|
pub impl IsUserStyleSetting_ListUserStyleSetting_ListOption for UserStyleSetting_ListUserStyleSetting_ListOption with fn as_user_style_setting_list_user_style_setting_list_option(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with IsUserStyleSetting_ListUserStyleSetting_ListOption::{
  as_user_style_setting_list_user_style_setting_list_option,
}

///|
pub impl IsUserStyleSetting_Option for UserStyleSetting_ListUserStyleSetting_ListOption with fn as_user_style_setting_option(
  self,
) {
  UserStyleSetting_Option::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with IsUserStyleSetting_Option::{
  as_user_style_setting_option,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_ListUserStyleSetting_ListOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ListUserStyleSetting_ListOption with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_list_user_style_setting_list_option__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#Companion>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::get_companion() -> UserStyleSetting_ListUserStyleSetting_ListOption_Companion {
  match
    f_user_style_setting_list_user_style_setting_list_option__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption_Companion::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"getDisplayName", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#getDisplayName()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::display_name(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> @JavaLang.CharSequence {
  let value = m_user_style_setting_list_user_style_setting_list_option__display_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"getIcon", b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#getIcon()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::icon(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_user_style_setting_list_user_style_setting_list_option__icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/data/ListOptionWireFormat;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.data.ListOptionWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsListOptionWireFormat] UserStyleSetting_ListUserStyleSetting_ListOption::new(
  wire_format : T,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let made = m_user_style_setting_list_user_style_setting_list_option__new.invoke_new_obj(
    wire_format.as_list_option_wire_format().as_jobject(),
  )
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_char_sequence_char_sequence_icon_collection_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/UserStyleSetting;>;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsCollection,
  T5 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_char_sequence_char_sequence_icon_collection_watch_face_editor_data(
  id : T0,
  display_name : T1,
  screen_reader_name : T2,
  icon : T3?,
  child_settings : T4,
  watch_face_editor_data : T5?,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_char_sequence_char_sequence_icon_collection_watch_face_editor_data.borrow_args(
    6,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_name.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = screen_reader_name.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = child_settings.as_collection().as_jobject()
  args.set_obj(4, held4)
  let held5 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(5, held5)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_char_sequence_char_sequence_icon_collection_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_char_sequence_char_sequence_icon_collection_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_display_text_display_text_icon_watch_face_editor_data_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/Collection<+Landroidx/wear/watchface/style/UserStyleSetting;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20androidx.wear.watchface.style.DisplayText,%20androidx.wear.watchface.style.DisplayText,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData,%20java.util.Collection)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : IsDisplayText,
  T2 : IsDisplayText,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
  T5 : @JavaUtil.IsCollection,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_display_text_display_text_icon_watch_face_editor_data_collection(
  id : T0,
  display_name : T1,
  screen_reader_name : T2,
  icon : T3?,
  watch_face_editor_data : T4?,
  child_settings : T5,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_display_text_display_text_icon_watch_face_editor_data_collection.borrow_args(
    6,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_name.as_display_text().as_jobject()
  args.set_obj(1, held1)
  let held2 = screen_reader_name.as_display_text().as_jobject()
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
  let held5 = child_settings.as_collection().as_jobject()
  args.set_obj(5, held5)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_display_text_display_text_icon_watch_face_editor_data_collection.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_display_text_display_text_icon_watch_face_editor_data_collection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;ILandroid/graphics/drawable/Icon;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20android.content.res.Resources,%20int,%20android.graphics.drawable.Icon)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @AndroidContentRes.IsResources,
  T3 : @AndroidGraphicsDrawable.IsIcon,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_resources_int_icon(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  icon : T3?,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon.borrow_args(
    4,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  let held3 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_collection_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;ILandroid/graphics/drawable/Icon;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;ILandroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/UserStyleSetting;>;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20android.content.res.Resources,%20int,%20android.graphics.drawable.Icon,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @AndroidContentRes.IsResources,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : @JavaUtil.IsCollection,
  T5 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_resources_int_icon_collection_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  icon : T3?,
  child_settings : T4,
  watch_face_editor_data : T5?,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_collection_watch_face_editor_data.borrow_args(
    6,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  let held3 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = child_settings.as_collection().as_jobject()
  args.set_obj(4, held4)
  let held5 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(5, held5)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_collection_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_collection_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;ILandroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20android.content.res.Resources,%20int,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @AndroidContentRes.IsResources,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_resources_int_icon_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  icon : T3?,
  watch_face_editor_data : T4?,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_watch_face_editor_data.borrow_args(
    5,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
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
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_icon_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_resources_int_int_icon(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  screen_reader_name_resource_id : Int32,
  icon : T4?,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon.borrow_args(
    5,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  args.set_i32(3, screen_reader_name_resource_id)
  let held4 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(4, held4)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/UserStyleSetting;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.Collection)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsCollection,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_resources_int_int_icon_collection(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  screen_reader_name_resource_id : Int32,
  icon : T4?,
  child_settings : T5,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection.borrow_args(
    6,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  args.set_i32(3, screen_reader_name_resource_id)
  let held4 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = child_settings.as_collection().as_jobject()
  args.set_obj(5, held5)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection_watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Landroid/content/res/Resources;IILandroid/graphics/drawable/Icon;Ljava/util/Collection<+Landroidx/wear/watchface/style/UserStyleSetting;>;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#ListOption(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20android.content.res.Resources,%20int,%20int,%20android.graphics.drawable.Icon,%20java.util.Collection,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData)>
pub fn[
  T0 : IsUserStyleSetting_Option_Id,
  T1 : @AndroidContentRes.IsResources,
  T4 : @AndroidGraphicsDrawable.IsIcon,
  T5 : @JavaUtil.IsCollection,
  T6 : IsUserStyleSetting_WatchFaceEditorData,
] UserStyleSetting_ListUserStyleSetting_ListOption::new_id_resources_int_int_icon_collection_watch_face_editor_data(
  id : T0,
  resources : T1,
  display_name_resource_id : Int32,
  screen_reader_name_resource_id : Int32,
  icon : T4?,
  child_settings : T5,
  watch_face_editor_data : T6?,
) -> UserStyleSetting_ListUserStyleSetting_ListOption {
  let args = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection_watch_face_editor_data.borrow_args(
    7,
  )
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, display_name_resource_id)
  args.set_i32(3, screen_reader_name_resource_id)
  let held4 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = child_settings.as_collection().as_jobject()
  args.set_obj(5, held5)
  let held6 = match watch_face_editor_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_setting_watch_face_editor_data().as_jobject()
  }
  args.set_obj(6, held6)
  let made = m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection_watch_face_editor_data.invoke_new(
    args,
  )
  m_user_style_setting_list_user_style_setting_list_option__new_id_resources_int_int_icon_collection_watch_face_editor_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) =>
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ListUserStyleSetting_ListOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__screen_reader_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"getScreenReaderName", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#getScreenReaderName()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::screen_reader_name(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> @JavaLang.CharSequence? {
  let value = m_user_style_setting_list_user_style_setting_list_option__screen_reader_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__set_screen_reader_name_internal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"setScreenReaderNameInternal", b"(Landroidx/wear/watchface/style/DisplayText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#setScreenReaderNameInternal(androidx.wear.watchface.style.DisplayText)>
pub fn[T : IsDisplayText] UserStyleSetting_ListUserStyleSetting_ListOption::set_screen_reader_name_internal(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_text().as_jobject()
  }
  m_user_style_setting_list_user_style_setting_list_option__set_screen_reader_name_internal.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_user_style_setting_list_user_style_setting_list_option__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/ListOptionWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#toWireFormat()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::to_wire_format(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> @AndroidxWearWatchfaceStyleData.ListOptionWireFormat {
  let value = m_user_style_setting_list_user_style_setting_list_option__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.ListOptionWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.ListOptionWireFormat::from_jobject(obj)
  }
}

///|
let m_user_style_setting_list_user_style_setting_list_option__watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ListUserStyleSetting$ListOption",
  b"getWatchFaceEditorData", b"()Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ListUserStyleSetting.ListOption#getWatchFaceEditorData()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::watch_face_editor_data(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> UserStyleSetting_WatchFaceEditorData? {
  let value = m_user_style_setting_list_user_style_setting_list_option__watch_face_editor_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_WatchFaceEditorData::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_ListUserStyleSetting_ListOption::cast(
  obj : T,
) -> UserStyleSetting_ListUserStyleSetting_ListOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getId()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::id(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> UserStyleSetting_Option_Id {
  self.as_user_style_setting_option().id()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getChildSettings()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::child_settings(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> @JavaUtil.Collection[UserStyleSetting] {
  self.as_user_style_setting_option().child_settings()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_ListUserStyleSetting_ListOption::equals(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
  other : T?,
) -> Bool {
  self.as_user_style_setting_option().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#hashCode()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::hash_code(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> Int32 {
  self.as_user_style_setting_option().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#toString()>
pub fn UserStyleSetting_ListUserStyleSetting_ListOption::to_string_(
  self : UserStyleSetting_ListUserStyleSetting_ListOption,
) -> String {
  self.as_user_style_setting_option().to_string_()
}
