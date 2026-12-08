///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo>
/// java: android.content.pm.ActivityInfo
pub struct ActivityInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityInfo with fn from_jobject(obj) {
  ActivityInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityInfo with fn static_class_name() {
  Some(b"android/content/pm/ActivityInfo")
}

///|
pub impl Eq for ActivityInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityInfo with Eq::{equal, not_equal}

///|
pub extend ActivityInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ActivityInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ActivityInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityInfo {
  fn as_activity_info(Self) -> ActivityInfo
}

///|
pub impl IsActivityInfo for ActivityInfo with fn as_activity_info(self) {
  self
}

///|
pub extend ActivityInfo with IsActivityInfo::{as_activity_info}

///|
pub impl IsComponentInfo for ActivityInfo with fn as_component_info(self) {
  ComponentInfo::from_jobject(self.0)
}

///|
pub extend ActivityInfo with IsComponentInfo::{as_component_info}

///|
pub impl IsPackageItemInfo for ActivityInfo with fn as_package_item_info(self) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend ActivityInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for ActivityInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ActivityInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#COLOR_MODE_DEFAULT>
pub const ActivityInfo_COLOR_MODE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#COLOR_MODE_HDR>
pub const ActivityInfo_COLOR_MODE_HDR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#COLOR_MODE_WIDE_COLOR_GAMUT>
pub const ActivityInfo_COLOR_MODE_WIDE_COLOR_GAMUT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_COLOR_MODE>
pub const ActivityInfo_CONFIG_COLOR_MODE : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_DENSITY>
pub const ActivityInfo_CONFIG_DENSITY : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_FONT_SCALE>
pub const ActivityInfo_CONFIG_FONT_SCALE : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_FONT_WEIGHT_ADJUSTMENT>
pub const ActivityInfo_CONFIG_FONT_WEIGHT_ADJUSTMENT : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_GRAMMATICAL_GENDER>
pub const ActivityInfo_CONFIG_GRAMMATICAL_GENDER : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_KEYBOARD>
pub const ActivityInfo_CONFIG_KEYBOARD : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_KEYBOARD_HIDDEN>
pub const ActivityInfo_CONFIG_KEYBOARD_HIDDEN : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_LAYOUT_DIRECTION>
pub const ActivityInfo_CONFIG_LAYOUT_DIRECTION : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_LOCALE>
pub const ActivityInfo_CONFIG_LOCALE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_MCC>
pub const ActivityInfo_CONFIG_MCC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_MNC>
pub const ActivityInfo_CONFIG_MNC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_NAVIGATION>
pub const ActivityInfo_CONFIG_NAVIGATION : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_ORIENTATION>
pub const ActivityInfo_CONFIG_ORIENTATION : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_SCREEN_LAYOUT>
pub const ActivityInfo_CONFIG_SCREEN_LAYOUT : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_SCREEN_SIZE>
pub const ActivityInfo_CONFIG_SCREEN_SIZE : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_SMALLEST_SCREEN_SIZE>
pub const ActivityInfo_CONFIG_SMALLEST_SCREEN_SIZE : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_TOUCHSCREEN>
pub const ActivityInfo_CONFIG_TOUCHSCREEN : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CONFIG_UI_MODE>
pub const ActivityInfo_CONFIG_UI_MODE : Int32 = 512

///|
let f_activity_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ActivityInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#CREATOR>
pub fn ActivityInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#DOCUMENT_LAUNCH_ALWAYS>
pub const ActivityInfo_DOCUMENT_LAUNCH_ALWAYS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#DOCUMENT_LAUNCH_INTO_EXISTING>
pub const ActivityInfo_DOCUMENT_LAUNCH_INTO_EXISTING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#DOCUMENT_LAUNCH_NEVER>
pub const ActivityInfo_DOCUMENT_LAUNCH_NEVER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#DOCUMENT_LAUNCH_NONE>
pub const ActivityInfo_DOCUMENT_LAUNCH_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_ALLOW_TASK_REPARENTING>
pub const ActivityInfo_FLAG_ALLOW_TASK_REPARENTING : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_ALLOW_UNTRUSTED_ACTIVITY_EMBEDDING>
pub const ActivityInfo_FLAG_ALLOW_UNTRUSTED_ACTIVITY_EMBEDDING : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_ALWAYS_RETAIN_TASK_STATE>
pub const ActivityInfo_FLAG_ALWAYS_RETAIN_TASK_STATE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_AUTO_REMOVE_FROM_RECENTS>
pub const ActivityInfo_FLAG_AUTO_REMOVE_FROM_RECENTS : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_CLEAR_TASK_ON_LAUNCH>
pub const ActivityInfo_FLAG_CLEAR_TASK_ON_LAUNCH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_ENABLE_VR_MODE>
pub const ActivityInfo_FLAG_ENABLE_VR_MODE : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_EXCLUDE_FROM_RECENTS>
pub const ActivityInfo_FLAG_EXCLUDE_FROM_RECENTS : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_FINISH_ON_CLOSE_SYSTEM_DIALOGS>
pub const ActivityInfo_FLAG_FINISH_ON_CLOSE_SYSTEM_DIALOGS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_FINISH_ON_TASK_LAUNCH>
pub const ActivityInfo_FLAG_FINISH_ON_TASK_LAUNCH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_HARDWARE_ACCELERATED>
pub const ActivityInfo_FLAG_HARDWARE_ACCELERATED : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_IMMERSIVE>
pub const ActivityInfo_FLAG_IMMERSIVE : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_MULTIPROCESS>
pub const ActivityInfo_FLAG_MULTIPROCESS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_NO_HISTORY>
pub const ActivityInfo_FLAG_NO_HISTORY : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_PREFER_MINIMAL_POST_PROCESSING>
pub const ActivityInfo_FLAG_PREFER_MINIMAL_POST_PROCESSING : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_RELINQUISH_TASK_IDENTITY>
pub const ActivityInfo_FLAG_RELINQUISH_TASK_IDENTITY : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_RESUME_WHILE_PAUSING>
pub const ActivityInfo_FLAG_RESUME_WHILE_PAUSING : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_SINGLE_USER>
pub const ActivityInfo_FLAG_SINGLE_USER : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#FLAG_STATE_NOT_NEEDED>
pub const ActivityInfo_FLAG_STATE_NOT_NEEDED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#LAUNCH_MULTIPLE>
pub const ActivityInfo_LAUNCH_MULTIPLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#LAUNCH_SINGLE_INSTANCE>
pub const ActivityInfo_LAUNCH_SINGLE_INSTANCE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#LAUNCH_SINGLE_INSTANCE_PER_TASK>
pub const ActivityInfo_LAUNCH_SINGLE_INSTANCE_PER_TASK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#LAUNCH_SINGLE_TASK>
pub const ActivityInfo_LAUNCH_SINGLE_TASK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#LAUNCH_SINGLE_TOP>
pub const ActivityInfo_LAUNCH_SINGLE_TOP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#PERSIST_ACROSS_REBOOTS>
pub const ActivityInfo_PERSIST_ACROSS_REBOOTS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#PERSIST_NEVER>
pub const ActivityInfo_PERSIST_NEVER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#PERSIST_ROOT_ONLY>
pub const ActivityInfo_PERSIST_ROOT_ONLY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_BEHIND>
pub const ActivityInfo_SCREEN_ORIENTATION_BEHIND : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_FULL_SENSOR>
pub const ActivityInfo_SCREEN_ORIENTATION_FULL_SENSOR : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_FULL_USER>
pub const ActivityInfo_SCREEN_ORIENTATION_FULL_USER : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_LANDSCAPE>
pub const ActivityInfo_SCREEN_ORIENTATION_LANDSCAPE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_LOCKED>
pub const ActivityInfo_SCREEN_ORIENTATION_LOCKED : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_NOSENSOR>
pub const ActivityInfo_SCREEN_ORIENTATION_NOSENSOR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_PORTRAIT>
pub const ActivityInfo_SCREEN_ORIENTATION_PORTRAIT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_REVERSE_LANDSCAPE>
pub const ActivityInfo_SCREEN_ORIENTATION_REVERSE_LANDSCAPE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_REVERSE_PORTRAIT>
pub const ActivityInfo_SCREEN_ORIENTATION_REVERSE_PORTRAIT : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_SENSOR>
pub const ActivityInfo_SCREEN_ORIENTATION_SENSOR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_SENSOR_LANDSCAPE>
pub const ActivityInfo_SCREEN_ORIENTATION_SENSOR_LANDSCAPE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_SENSOR_PORTRAIT>
pub const ActivityInfo_SCREEN_ORIENTATION_SENSOR_PORTRAIT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_UNSPECIFIED>
pub const ActivityInfo_SCREEN_ORIENTATION_UNSPECIFIED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_USER>
pub const ActivityInfo_SCREEN_ORIENTATION_USER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_USER_LANDSCAPE>
pub const ActivityInfo_SCREEN_ORIENTATION_USER_LANDSCAPE : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#SCREEN_ORIENTATION_USER_PORTRAIT>
pub const ActivityInfo_SCREEN_ORIENTATION_USER_PORTRAIT : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#UIOPTION_SPLIT_ACTION_BAR_WHEN_NARROW>
pub const ActivityInfo_UIOPTION_SPLIT_ACTION_BAR_WHEN_NARROW : Int32 = 1

///|
let f_activity_info__color_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"colorMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#colorMode>
pub fn ActivityInfo::get_color_mode(self : ActivityInfo) -> Int32 {
  f_activity_info__color_mode.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_color_mode(self : ActivityInfo, value : Int32) -> Unit {
  f_activity_info__color_mode.set_i32(self.0, value)
}

///|
let f_activity_info__config_changes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"configChanges", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#configChanges>
pub fn ActivityInfo::get_config_changes(self : ActivityInfo) -> Int32 {
  f_activity_info__config_changes.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_config_changes(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__config_changes.set_i32(self.0, value)
}

///|
let f_activity_info__document_launch_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"documentLaunchMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#documentLaunchMode>
pub fn ActivityInfo::get_document_launch_mode(self : ActivityInfo) -> Int32 {
  f_activity_info__document_launch_mode.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_document_launch_mode(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__document_launch_mode.set_i32(self.0, value)
}

///|
let f_activity_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#flags>
pub fn ActivityInfo::get_flags(self : ActivityInfo) -> Int32 {
  f_activity_info__flags.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_flags(self : ActivityInfo, value : Int32) -> Unit {
  f_activity_info__flags.set_i32(self.0, value)
}

///|
let f_activity_info__launch_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"launchMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#launchMode>
pub fn ActivityInfo::get_launch_mode(self : ActivityInfo) -> Int32 {
  f_activity_info__launch_mode.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_launch_mode(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__launch_mode.set_i32(self.0, value)
}

///|
let f_activity_info__max_recents : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"maxRecents", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#maxRecents>
pub fn ActivityInfo::get_max_recents(self : ActivityInfo) -> Int32 {
  f_activity_info__max_recents.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_max_recents(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__max_recents.set_i32(self.0, value)
}

///|
let f_activity_info__parent_activity_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"parentActivityName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#parentActivityName>
pub fn ActivityInfo::get_parent_activity_name(self : ActivityInfo) -> String? {
  match f_activity_info__parent_activity_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityInfo::set_parent_activity_name(
  self : ActivityInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_info__parent_activity_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_info__permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"permission", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#permission>
pub fn ActivityInfo::get_permission(self : ActivityInfo) -> String? {
  match f_activity_info__permission.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityInfo::set_permission(
  self : ActivityInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_info__permission.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_info__persistable_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"persistableMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#persistableMode>
pub fn ActivityInfo::get_persistable_mode(self : ActivityInfo) -> Int32 {
  f_activity_info__persistable_mode.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_persistable_mode(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__persistable_mode.set_i32(self.0, value)
}

///|
let f_activity_info__required_display_category : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"requiredDisplayCategory", b"Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#requiredDisplayCategory>
pub fn ActivityInfo::get_required_display_category(
  self : ActivityInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_activity_info__required_display_category.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityInfo::required_display_category_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ActivityInfo::set_required_display_category(
  self : ActivityInfo,
  value : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_activity_info__required_display_category.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_info__screen_orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"screenOrientation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#screenOrientation>
pub fn ActivityInfo::get_screen_orientation(self : ActivityInfo) -> Int32 {
  f_activity_info__screen_orientation.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_screen_orientation(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__screen_orientation.set_i32(self.0, value)
}

///|
let f_activity_info__soft_input_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"softInputMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#softInputMode>
pub fn ActivityInfo::get_soft_input_mode(self : ActivityInfo) -> Int32 {
  f_activity_info__soft_input_mode.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_soft_input_mode(
  self : ActivityInfo,
  value : Int32,
) -> Unit {
  f_activity_info__soft_input_mode.set_i32(self.0, value)
}

///|
let f_activity_info__target_activity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"targetActivity", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#targetActivity>
pub fn ActivityInfo::get_target_activity(self : ActivityInfo) -> String? {
  match f_activity_info__target_activity.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityInfo::set_target_activity(
  self : ActivityInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_info__target_activity.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_info__task_affinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"taskAffinity", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#taskAffinity>
pub fn ActivityInfo::get_task_affinity(self : ActivityInfo) -> String? {
  match f_activity_info__task_affinity.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityInfo::set_task_affinity(
  self : ActivityInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_info__task_affinity.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_info__theme : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"theme", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#theme>
pub fn ActivityInfo::get_theme(self : ActivityInfo) -> Int32 {
  f_activity_info__theme.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_theme(self : ActivityInfo, value : Int32) -> Unit {
  f_activity_info__theme.set_i32(self.0, value)
}

///|
let f_activity_info__ui_options : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"uiOptions", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#uiOptions>
pub fn ActivityInfo::get_ui_options(self : ActivityInfo) -> Int32 {
  f_activity_info__ui_options.get_i32(self.0)
}

///|
pub fn ActivityInfo::set_ui_options(self : ActivityInfo, value : Int32) -> Unit {
  f_activity_info__ui_options.set_i32(self.0, value)
}

///|
let f_activity_info__window_layout : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo", b"windowLayout", b"Landroid/content/pm/ActivityInfo$WindowLayout;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#windowLayout>
pub fn ActivityInfo::get_window_layout(
  self : ActivityInfo,
) -> ActivityInfo_WindowLayout? {
  match f_activity_info__window_layout.get_obj(self.0) {
    None => None
    Some(obj) => Some(ActivityInfo_WindowLayout::from_jobject(obj))
  }
}

///|
pub fn ActivityInfo::set_window_layout(
  self : ActivityInfo,
  value : ActivityInfo_WindowLayout,
) -> Unit {
  f_activity_info__window_layout.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_activity_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#describeContents()>
pub fn ActivityInfo::describe_contents(self : ActivityInfo) -> Int32 {
  let value = m_activity_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_activity_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ActivityInfo::dump(
  self : ActivityInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_activity_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_activity_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_activity_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_activity_info__known_activity_embedding_certs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"getKnownActivityEmbeddingCerts", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#getKnownActivityEmbeddingCerts()>
pub fn ActivityInfo::known_activity_embedding_certs(
  self : ActivityInfo,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_info__known_activity_embedding_certs.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn ActivityInfo::known_activity_embedding_certs_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#ActivityInfo()>
pub fn ActivityInfo::new() -> ActivityInfo {
  let made = m_activity_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_info__new_activity_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"<init>", b"(Landroid/content/pm/ActivityInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#ActivityInfo(android.content.pm.ActivityInfo)>
pub fn[T : IsActivityInfo] ActivityInfo::new_activity_info(
  orig : T,
) -> ActivityInfo {
  let made = m_activity_info__new_activity_info.invoke_new_obj(
    orig.as_activity_info().as_jobject(),
  )
  match made {
    Some(obj) => ActivityInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_info__theme_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"getThemeResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#getThemeResource()>
pub fn ActivityInfo::theme_resource(self : ActivityInfo) -> Int32 {
  let value = m_activity_info__theme_resource.invoke_i32_0(self.0)
  value
}

///|
let m_activity_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#toString()>
pub fn ActivityInfo::to_string_(self : ActivityInfo) -> String? {
  let value = m_activity_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_activity_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityInfo::write_to_parcel(
  self : ActivityInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_activity_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityInfo::cast(obj : T) -> ActivityInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#isEnabled()>
pub fn ActivityInfo::is_enabled(self : ActivityInfo) -> Bool {
  self.as_component_info().is_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getIconResource()>
pub fn ActivityInfo::icon_resource(self : ActivityInfo) -> Int32 {
  self.as_component_info().icon_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getLogoResource()>
pub fn ActivityInfo::logo_resource(self : ActivityInfo) -> Int32 {
  self.as_component_info().logo_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getBannerResource()>
pub fn ActivityInfo::banner_resource(self : ActivityInfo) -> Int32 {
  self.as_component_info().banner_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ActivityInfo::dump_front(
  self : ActivityInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_component_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ActivityInfo::dump_back(
  self : ActivityInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_component_info().dump_back(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ActivityInfo::load_label(
  self : ActivityInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ActivityInfo::load_icon(
  self : ActivityInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ActivityInfo::load_unbadged_icon(
  self : ActivityInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ActivityInfo::load_banner(
  self : ActivityInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ActivityInfo::load_logo(
  self : ActivityInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] ActivityInfo::load_xml_meta_data(
  self : ActivityInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}
