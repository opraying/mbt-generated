///|
/// A LiveFolder is a special folder whose content is provided by a `android.content.ContentProvider`.
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders>
/// java: android.provider.LiveFolders
pub struct LiveFolders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LiveFolders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LiveFolders with fn from_jobject(obj) {
  LiveFolders(obj)
}

///|
pub impl @JniRuntime.JavaObject for LiveFolders with fn static_class_name() {
  Some(b"android/provider/LiveFolders")
}

///|
pub impl Eq for LiveFolders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LiveFolders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LiveFolders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LiveFolders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LiveFolders with Eq::{equal, not_equal}

///|
pub extend LiveFolders with Hash::{hash_combine, hash}

///|
pub extend LiveFolders with Show::{output, to_string}

///|
pub impl @debug.Debug for LiveFolders with fn to_repr(self) {
  @debug.Repr::opaque_("LiveFolders", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LiveFolders with @debug.Debug::{to_repr}

///|
pub(open) trait IsLiveFolders {
  fn as_live_folders(Self) -> LiveFolders
}

///|
pub impl IsLiveFolders for LiveFolders with fn as_live_folders(self) {
  self
}

///|
pub extend LiveFolders with IsLiveFolders::{as_live_folders}

///|
pub impl IsBaseColumns for LiveFolders with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend LiveFolders with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for LiveFolders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LiveFolders with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#ACTION_CREATE_LIVE_FOLDER>
pub const LiveFolders_ACTION_CREATE_LIVE_FOLDER : String = "android.intent.action.CREATE_LIVE_FOLDER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#DESCRIPTION>
pub const LiveFolders_DESCRIPTION : String = "description"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#DISPLAY_MODE_GRID>
pub const LiveFolders_DISPLAY_MODE_GRID : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#DISPLAY_MODE_LIST>
pub const LiveFolders_DISPLAY_MODE_LIST : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#EXTRA_LIVE_FOLDER_BASE_INTENT>
pub const LiveFolders_EXTRA_LIVE_FOLDER_BASE_INTENT : String = "android.intent.extra.livefolder.BASE_INTENT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#EXTRA_LIVE_FOLDER_DISPLAY_MODE>
pub const LiveFolders_EXTRA_LIVE_FOLDER_DISPLAY_MODE : String = "android.intent.extra.livefolder.DISPLAY_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#EXTRA_LIVE_FOLDER_ICON>
pub const LiveFolders_EXTRA_LIVE_FOLDER_ICON : String = "android.intent.extra.livefolder.ICON"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#EXTRA_LIVE_FOLDER_NAME>
pub const LiveFolders_EXTRA_LIVE_FOLDER_NAME : String = "android.intent.extra.livefolder.NAME"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#ICON_BITMAP>
pub const LiveFolders_ICON_BITMAP : String = "icon_bitmap"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#ICON_PACKAGE>
pub const LiveFolders_ICON_PACKAGE : String = "icon_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#ICON_RESOURCE>
pub const LiveFolders_ICON_RESOURCE : String = "icon_resource"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#INTENT>
pub const LiveFolders_INTENT : String = "intent"

///|
/// Docs: <https://developer.android.com/reference/android/provider/LiveFolders#NAME>
pub const LiveFolders_NAME : String = "name"

///|
pub fn[T : @JniRuntime.JavaObject] LiveFolders::cast(obj : T) -> LiveFolders? {
  @JniRuntime.cast(obj.as_jobject())
}
