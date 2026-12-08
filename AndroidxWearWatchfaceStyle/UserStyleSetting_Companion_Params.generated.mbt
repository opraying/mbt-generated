///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params>
/// java: androidx.wear.watchface.style.UserStyleSetting$Companion$Params
pub struct UserStyleSetting_Companion_Params(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Companion_Params with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Companion_Params with fn from_jobject(
  obj,
) {
  UserStyleSetting_Companion_Params(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Companion_Params with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params")
}

///|
pub impl Eq for UserStyleSetting_Companion_Params with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_Companion_Params with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_Companion_Params with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_Companion_Params with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_Companion_Params with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_Companion_Params with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_Companion_Params with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_Companion_Params with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_Companion_Params",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_Companion_Params with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_Companion_Params {
  fn as_user_style_setting_companion_params(Self) -> UserStyleSetting_Companion_Params
}

///|
pub impl IsUserStyleSetting_Companion_Params for UserStyleSetting_Companion_Params with fn as_user_style_setting_companion_params(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_Companion_Params with IsUserStyleSetting_Companion_Params::{
  as_user_style_setting_companion_params,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_Companion_Params with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_Companion_Params with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_companion_params__affected_watch_face_layers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getAffectedWatchFaceLayers",
  b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getAffectedWatchFaceLayers()>
pub fn UserStyleSetting_Companion_Params::affected_watch_face_layers(
  self : UserStyleSetting_Companion_Params,
) -> @JavaUtil.Collection[WatchFaceLayer] {
  let value = m_user_style_setting_companion_params__affected_watch_face_layers.invoke_obj_0(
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
let m_user_style_setting_companion_params__default_option_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getDefaultOptionIndex",
  b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getDefaultOptionIndex()>
pub fn UserStyleSetting_Companion_Params::default_option_index(
  self : UserStyleSetting_Companion_Params,
) -> @JavaLang.Integer? {
  let value = m_user_style_setting_companion_params__default_option_index.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_user_style_setting_companion_params__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getDescription",
  b"()Landroidx/wear/watchface/style/DisplayText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getDescription()>
pub fn UserStyleSetting_Companion_Params::description(
  self : UserStyleSetting_Companion_Params,
) -> DisplayText {
  let value = m_user_style_setting_companion_params__description.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayText::from_jobject(obj)
  }
}

///|
let m_user_style_setting_companion_params__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getDisplayName",
  b"()Landroidx/wear/watchface/style/DisplayText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getDisplayName()>
pub fn UserStyleSetting_Companion_Params::display_name(
  self : UserStyleSetting_Companion_Params,
) -> DisplayText {
  let value = m_user_style_setting_companion_params__display_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayText::from_jobject(obj)
  }
}

///|
let m_user_style_setting_companion_params__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getIcon",
  b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getIcon()>
pub fn UserStyleSetting_Companion_Params::icon(
  self : UserStyleSetting_Companion_Params,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_user_style_setting_companion_params__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_user_style_setting_companion_params__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getId", b"()Landroidx/wear/watchface/style/UserStyleSetting$Id;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getId()>
pub fn UserStyleSetting_Companion_Params::id(
  self : UserStyleSetting_Companion_Params,
) -> UserStyleSetting_Id {
  let value = m_user_style_setting_companion_params__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Id::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Id::from_jobject(obj)
  }
}

///|
let m_user_style_setting_companion_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/List;Ljava/lang/Integer;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/DisplayText;Landroidx/wear/watchface/style/DisplayText;Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;Ljava/util/List<+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;Ljava/lang/Integer;Ljava/util/Collection<+Landroidx/wear/watchface/style/WatchFaceLayer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#Params(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.DisplayText,%20androidx.wear.watchface.style.DisplayText,%20android.graphics.drawable.Icon,%20androidx.wear.watchface.style.UserStyleSetting.WatchFaceEditorData,%20java.util.List,%20java.lang.Integer,%20java.util.Collection)>
pub fn[
  T0 : IsUserStyleSetting_Id,
  T1 : IsDisplayText,
  T2 : IsDisplayText,
  T3 : @AndroidGraphicsDrawable.IsIcon,
  T4 : IsUserStyleSetting_WatchFaceEditorData,
  T5 : @JavaUtil.IsList,
  T6 : @JavaLang.IsInteger,
  T7 : @JavaUtil.IsCollection,
] UserStyleSetting_Companion_Params::new(
  id : T0,
  display_name : T1,
  description : T2,
  icon : T3?,
  watch_face_editor_data : T4?,
  options : T5,
  default_option_index : T6?,
  affected_watch_face_layers : T7,
) -> UserStyleSetting_Companion_Params {
  let args = m_user_style_setting_companion_params__new.borrow_args(8)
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
  let held6 = match default_option_index {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = affected_watch_face_layers.as_collection().as_jobject()
  args.set_obj(7, held7)
  let made = m_user_style_setting_companion_params__new.invoke_new(args)
  m_user_style_setting_companion_params__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => UserStyleSetting_Companion_Params::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Companion_Params::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_setting_companion_params__options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getOptions",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getOptions()>
pub fn UserStyleSetting_Companion_Params::options(
  self : UserStyleSetting_Companion_Params,
) -> @JavaUtil.List[UserStyleSetting_Option] {
  let value = m_user_style_setting_companion_params__options.invoke_obj_0(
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
let m_user_style_setting_companion_params__watch_face_editor_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Companion$Params", b"getWatchFaceEditorData",
  b"()Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Companion.Params#getWatchFaceEditorData()>
pub fn UserStyleSetting_Companion_Params::watch_face_editor_data(
  self : UserStyleSetting_Companion_Params,
) -> UserStyleSetting_WatchFaceEditorData? {
  let value = m_user_style_setting_companion_params__watch_face_editor_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_WatchFaceEditorData::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_Companion_Params::cast(
  obj : T,
) -> UserStyleSetting_Companion_Params? {
  @JniRuntime.cast(obj.as_jobject())
}
