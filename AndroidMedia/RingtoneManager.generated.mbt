///|
/// RingtoneManager provides access to ringtones, notification, and other types of sounds.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager>
/// java: android.media.RingtoneManager
pub struct RingtoneManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RingtoneManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RingtoneManager with fn from_jobject(obj) {
  RingtoneManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for RingtoneManager with fn static_class_name() {
  Some(b"android/media/RingtoneManager")
}

///|
pub impl Eq for RingtoneManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RingtoneManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RingtoneManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RingtoneManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RingtoneManager with Eq::{equal, not_equal}

///|
pub extend RingtoneManager with Hash::{hash_combine, hash}

///|
pub extend RingtoneManager with Show::{output, to_string}

///|
pub impl @debug.Debug for RingtoneManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RingtoneManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RingtoneManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsRingtoneManager {
  fn as_ringtone_manager(Self) -> RingtoneManager
}

///|
pub impl IsRingtoneManager for RingtoneManager with fn as_ringtone_manager(self) {
  self
}

///|
pub extend RingtoneManager with IsRingtoneManager::{as_ringtone_manager}

///|
pub impl @JavaLang.IsObject for RingtoneManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RingtoneManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#ACTION_RINGTONE_PICKER>
pub const RingtoneManager_ACTION_RINGTONE_PICKER : String = "android.intent.action.RINGTONE_PICKER"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_DEFAULT_URI>
pub const RingtoneManager_EXTRA_RINGTONE_DEFAULT_URI : String = "android.intent.extra.ringtone.DEFAULT_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_EXISTING_URI>
pub const RingtoneManager_EXTRA_RINGTONE_EXISTING_URI : String = "android.intent.extra.ringtone.EXISTING_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_INCLUDE_DRM>
pub const RingtoneManager_EXTRA_RINGTONE_INCLUDE_DRM : String = "android.intent.extra.ringtone.INCLUDE_DRM"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_PICKED_URI>
pub const RingtoneManager_EXTRA_RINGTONE_PICKED_URI : String = "android.intent.extra.ringtone.PICKED_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_SHOW_DEFAULT>
pub const RingtoneManager_EXTRA_RINGTONE_SHOW_DEFAULT : String = "android.intent.extra.ringtone.SHOW_DEFAULT"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_SHOW_SILENT>
pub const RingtoneManager_EXTRA_RINGTONE_SHOW_SILENT : String = "android.intent.extra.ringtone.SHOW_SILENT"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_TITLE>
pub const RingtoneManager_EXTRA_RINGTONE_TITLE : String = "android.intent.extra.ringtone.TITLE"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#EXTRA_RINGTONE_TYPE>
pub const RingtoneManager_EXTRA_RINGTONE_TYPE : String = "android.intent.extra.ringtone.TYPE"

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#ID_COLUMN_INDEX>
pub const RingtoneManager_ID_COLUMN_INDEX : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#TITLE_COLUMN_INDEX>
pub const RingtoneManager_TITLE_COLUMN_INDEX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#TYPE_ALARM>
pub const RingtoneManager_TYPE_ALARM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#TYPE_ALL>
pub const RingtoneManager_TYPE_ALL : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#TYPE_NOTIFICATION>
pub const RingtoneManager_TYPE_NOTIFICATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#TYPE_RINGTONE>
pub const RingtoneManager_TYPE_RINGTONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#URI_COLUMN_INDEX>
pub const RingtoneManager_URI_COLUMN_INDEX : Int32 = 2

///|
let m_ringtone_manager__cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getCursor", b"()Landroid/database/Cursor;",
  false,
)

///|
/// Returns a `Cursor` of all the ringtones available.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getCursor()>
pub fn RingtoneManager::cursor(
  self : RingtoneManager,
) -> @AndroidDatabase.Cursor? {
  let value = m_ringtone_manager__cursor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__get_actual_default_ringtone_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getActualDefaultRingtoneUri", b"(Landroid/content/Context;I)Landroid/net/Uri;",
  true,
)

///|
/// Gets the current default sound's `Uri`.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getActualDefaultRingtoneUri(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] RingtoneManager::get_actual_default_ringtone_uri(
  context : T,
  type_ : Int32,
) -> @AndroidNet.Uri? {
  let args = m_ringtone_manager__get_actual_default_ringtone_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_ringtone_manager__get_actual_default_ringtone_uri.invoke_static_obj(
    args,
  )
  m_ringtone_manager__get_actual_default_ringtone_uri.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__get_default_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getDefaultType", b"(Landroid/net/Uri;)I", true,
)

///|
/// Returns the type of a default `Uri`.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getDefaultType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] RingtoneManager::get_default_type(
  default_ringtone_uri : T,
) -> Int32 {
  let value = m_ringtone_manager__get_default_type.invoke_static_i32_obj(
    default_ringtone_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_ringtone_manager__get_default_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getDefaultUri", b"(I)Landroid/net/Uri;", true,
)

///|
/// Returns the `Uri` for the default ringtone of a particular type.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getDefaultUri(int)>
pub fn RingtoneManager::get_default_uri(type_ : Int32) -> @AndroidNet.Uri? {
  let value = m_ringtone_manager__get_default_uri.invoke_static_obj_i32(type_)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__get_ringtone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getRingtone", b"(I)Landroid/media/Ringtone;",
  false,
)

///|
/// Gets a `Ringtone` for the ringtone at the given position in the `Cursor`.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getRingtone(int)>
pub fn RingtoneManager::get_ringtone(
  self : RingtoneManager,
  position : Int32,
) -> Ringtone? {
  let value = m_ringtone_manager__get_ringtone.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(Ringtone::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__get_ringtone_context_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getRingtone", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;",
  true,
)

///|
/// Returns a `Ringtone` for a given sound URI.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getRingtone(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] RingtoneManager::get_ringtone_context_uri(
  context : T0,
  ringtone_uri : T1,
) -> Ringtone? {
  let args = m_ringtone_manager__get_ringtone_context_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = ringtone_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_ringtone_manager__get_ringtone_context_uri.invoke_static_obj(
    args,
  )
  m_ringtone_manager__get_ringtone_context_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Ringtone::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__get_ringtone_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getRingtonePosition", b"(Landroid/net/Uri;)I",
  false,
)

///|
/// Gets the position of a `Uri` within this `RingtoneManager`.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getRingtonePosition(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] RingtoneManager::get_ringtone_position(
  self : RingtoneManager,
  ringtone_uri : T,
) -> Int32 {
  let value = m_ringtone_manager__get_ringtone_position.invoke_i32_obj(
    self.0,
    ringtone_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_ringtone_manager__get_ringtone_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getRingtoneUri", b"(I)Landroid/net/Uri;", false,
)

///|
/// Gets a `Uri` for the ringtone at the given position in the `Cursor`.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getRingtoneUri(int)>
pub fn RingtoneManager::get_ringtone_uri(
  self : RingtoneManager,
  position : Int32,
) -> @AndroidNet.Uri? {
  let value = m_ringtone_manager__get_ringtone_uri.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__get_stop_previous_ringtone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getStopPreviousRingtone", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getStopPreviousRingtone()>
pub fn RingtoneManager::get_stop_previous_ringtone(
  self : RingtoneManager,
) -> Bool {
  let value = m_ringtone_manager__get_stop_previous_ringtone.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_ringtone_manager__get_valid_ringtone_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getValidRingtoneUri", b"(Landroid/content/Context;)Landroid/net/Uri;",
  true,
)

///|
/// Returns a valid ringtone URI.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getValidRingtoneUri(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] RingtoneManager::get_valid_ringtone_uri(
  context : T,
) -> @AndroidNet.Uri? {
  let value = m_ringtone_manager__get_valid_ringtone_uri.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_ringtone_manager__has_haptic_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"hasHapticChannels", b"(Landroid/net/Uri;)Z",
  true,
)

///|
/// Returns if the `Ringtone` from a given sound URI contains haptic channels or not.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#hasHapticChannels(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] RingtoneManager::has_haptic_channels(
  ringtone_uri : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ringtone_manager__has_haptic_channels.invoke_static_bool_obj(
    ringtone_uri.as_uri().as_jobject(),
  )
  value
}

///|
pub fn RingtoneManager::has_haptic_channels_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ringtone_manager__has_haptic_channels_context_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"hasHapticChannels", b"(Landroid/content/Context;Landroid/net/Uri;)Z",
  true,
)

///|
/// Returns if the `Ringtone` from a given sound URI contains haptics channels or not.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#hasHapticChannels(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] RingtoneManager::has_haptic_channels_context_uri(
  context : T0,
  ringtone_uri : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_ringtone_manager__has_haptic_channels_context_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = ringtone_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_ringtone_manager__has_haptic_channels_context_uri.invoke_static_bool(
    args,
  )
  m_ringtone_manager__has_haptic_channels_context_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RingtoneManager::has_haptic_channels_context_uri_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ringtone_manager__has_haptic_channels_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"hasHapticChannels", b"(I)Z", false,
)

///|
/// Returns if the `Ringtone` at the given position in the `Cursor` contains haptic channels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#hasHapticChannels(int)>
pub fn RingtoneManager::has_haptic_channels_int(
  self : RingtoneManager,
  position : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ringtone_manager__has_haptic_channels_int.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
pub fn RingtoneManager::has_haptic_channels_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ringtone_manager__include_drm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"getIncludeDrm", b"()Z", false,
)

///|
/// Returns whether DRM ringtones will be included.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#getIncludeDrm()>
pub fn RingtoneManager::include_drm(self : RingtoneManager) -> Bool {
  let value = m_ringtone_manager__include_drm.invoke_bool_0(self.0)
  value
}

///|
let m_ringtone_manager__infer_stream_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"inferStreamType", b"()I", false,
)

///|
/// Infers the volume stream type based on what type of ringtones this manager is returning.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#inferStreamType()>
pub fn RingtoneManager::infer_stream_type(self : RingtoneManager) -> Int32 {
  let value = m_ringtone_manager__infer_stream_type.invoke_i32_0(self.0)
  value
}

///|
let m_ringtone_manager__is_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"isDefault", b"(Landroid/net/Uri;)Z", true,
)

///|
/// Returns whether the given `Uri` is one of the default ringtones.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#isDefault(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] RingtoneManager::is_default(
  ringtone_uri : T,
) -> Bool {
  let value = m_ringtone_manager__is_default.invoke_static_bool_obj(
    ringtone_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_ringtone_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"<init>", b"(Landroid/app/Activity;)V", false,
)

///|
/// Constructs a RingtoneManager.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#RingtoneManager(android.app.Activity)>
pub fn RingtoneManager::new(activity : @JniRuntime.JObject) -> RingtoneManager {
  let made = m_ringtone_manager__new.invoke_new_obj(activity.as_jobject())
  match made {
    Some(obj) => RingtoneManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RingtoneManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ringtone_manager__new_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Constructs a RingtoneManager.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#RingtoneManager(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] RingtoneManager::new_context(
  context : T,
) -> RingtoneManager {
  let made = m_ringtone_manager__new_context.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => RingtoneManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RingtoneManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ringtone_manager__open_default_ringtone_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"openDefaultRingtoneUri", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/content/res/AssetFileDescriptor;",
  true,
)

///|
/// Opens a raw file descriptor to read the data under the given default URI.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#openDefaultRingtoneUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] RingtoneManager::open_default_ringtone_uri(
  context : T0,
  uri : T1,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_ringtone_manager__open_default_ringtone_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_ringtone_manager__open_default_ringtone_uri.invoke_static_obj(
    args,
  )
  m_ringtone_manager__open_default_ringtone_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
pub fn RingtoneManager::open_default_ringtone_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ringtone_manager__set_actual_default_ringtone_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"setActualDefaultRingtoneUri", b"(Landroid/content/Context;ILandroid/net/Uri;)V",
  true,
)

///|
/// Sets the `Uri` of the default sound for a given sound type.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#setActualDefaultRingtoneUri(android.content.Context,%20int,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidNet.IsUri] RingtoneManager::set_actual_default_ringtone_uri(
  context : T0,
  type_ : Int32,
  ringtone_uri : T2,
) -> Unit {
  let args = m_ringtone_manager__set_actual_default_ringtone_uri.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = ringtone_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  m_ringtone_manager__set_actual_default_ringtone_uri.invoke_static_void(args)
  m_ringtone_manager__set_actual_default_ringtone_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_ringtone_manager__set_include_drm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"setIncludeDrm", b"(Z)V", false,
)

///|
/// Sets whether to include DRM ringtones.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#setIncludeDrm(boolean)>
pub fn RingtoneManager::set_include_drm(
  self : RingtoneManager,
  include_drm : Bool,
) -> Unit {
  m_ringtone_manager__set_include_drm.invoke_void_bool(self.0, include_drm)
}

///|
let m_ringtone_manager__set_stop_previous_ringtone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"setStopPreviousRingtone", b"(Z)V", false,
)

///|
/// Whether retrieving another `Ringtone` will stop playing the previously retrieved `Ringtone`.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#setStopPreviousRingtone(boolean)>
pub fn RingtoneManager::set_stop_previous_ringtone(
  self : RingtoneManager,
  stop_previous_ringtone : Bool,
) -> Unit {
  m_ringtone_manager__set_stop_previous_ringtone.invoke_void_bool(
    self.0,
    stop_previous_ringtone,
  )
}

///|
let m_ringtone_manager__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"setType", b"(I)V", false,
)

///|
/// Sets which type(s) of ringtones will be listed by this.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#setType(int)>
pub fn RingtoneManager::set_type(self : RingtoneManager, type_ : Int32) -> Unit {
  m_ringtone_manager__set_type.invoke_void_i32(self.0, type_)
}

///|
let m_ringtone_manager__stop_previous_ringtone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RingtoneManager", b"stopPreviousRingtone", b"()V", false,
)

///|
/// Stops playing the last `Ringtone` retrieved from this.
/// Docs: <https://developer.android.com/reference/android/media/RingtoneManager#stopPreviousRingtone()>
pub fn RingtoneManager::stop_previous_ringtone(self : RingtoneManager) -> Unit {
  m_ringtone_manager__stop_previous_ringtone.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] RingtoneManager::cast(
  obj : T,
) -> RingtoneManager? {
  @JniRuntime.cast(obj.as_jobject())
}
