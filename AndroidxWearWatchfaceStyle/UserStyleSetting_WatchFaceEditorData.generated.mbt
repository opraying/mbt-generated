///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.WatchFaceEditorData>
/// java: androidx.wear.watchface.style.UserStyleSetting$WatchFaceEditorData
pub struct UserStyleSetting_WatchFaceEditorData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_WatchFaceEditorData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_WatchFaceEditorData with fn from_jobject(
  obj,
) {
  UserStyleSetting_WatchFaceEditorData(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_WatchFaceEditorData with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData")
}

///|
pub impl Eq for UserStyleSetting_WatchFaceEditorData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_WatchFaceEditorData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_WatchFaceEditorData with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_WatchFaceEditorData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_WatchFaceEditorData with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_WatchFaceEditorData with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_WatchFaceEditorData with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_WatchFaceEditorData with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_WatchFaceEditorData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_WatchFaceEditorData with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_WatchFaceEditorData {
  fn as_user_style_setting_watch_face_editor_data(Self) -> UserStyleSetting_WatchFaceEditorData
}

///|
pub impl IsUserStyleSetting_WatchFaceEditorData for UserStyleSetting_WatchFaceEditorData with fn as_user_style_setting_watch_face_editor_data(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_WatchFaceEditorData with IsUserStyleSetting_WatchFaceEditorData::{
  as_user_style_setting_watch_face_editor_data,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_WatchFaceEditorData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_WatchFaceEditorData with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_watch_face_editor_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData", b"Companion",
  b"Landroidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.WatchFaceEditorData#Companion>
pub fn UserStyleSetting_WatchFaceEditorData::get_companion() -> UserStyleSetting_WatchFaceEditorData_Companion {
  match
    f_user_style_setting_watch_face_editor_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_WatchFaceEditorData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_WatchFaceEditorData_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.WatchFaceEditorData#ICON_KEY>
pub const UserStyleSetting_WatchFaceEditorData_ICON_KEY : String = "ICON"

///|
let m_user_style_setting_watch_face_editor_data__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData", b"getIcon",
  b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.WatchFaceEditorData#getIcon()>
pub fn UserStyleSetting_WatchFaceEditorData::icon(
  self : UserStyleSetting_WatchFaceEditorData,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_user_style_setting_watch_face_editor_data__icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_user_style_setting_watch_face_editor_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData", b"<init>",
  b"(Landroid/graphics/drawable/Icon;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.WatchFaceEditorData#WatchFaceEditorData(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] UserStyleSetting_WatchFaceEditorData::new(
  icon : T?,
) -> UserStyleSetting_WatchFaceEditorData {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let made = m_user_style_setting_watch_face_editor_data__new.invoke_new_obj(
    held0,
  )
  match made {
    Some(obj) => UserStyleSetting_WatchFaceEditorData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_WatchFaceEditorData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_watch_face_editor_data__new_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$WatchFaceEditorData", b"<init>",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.WatchFaceEditorData#WatchFaceEditorData(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] UserStyleSetting_WatchFaceEditorData::new_bundle(
  wire_format : T,
) -> UserStyleSetting_WatchFaceEditorData {
  let made = m_user_style_setting_watch_face_editor_data__new_bundle.invoke_new_obj(
    wire_format.as_bundle().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_WatchFaceEditorData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_WatchFaceEditorData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_WatchFaceEditorData::cast(
  obj : T,
) -> UserStyleSetting_WatchFaceEditorData? {
  @JniRuntime.cast(obj.as_jobject())
}
