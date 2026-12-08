///|
/// Provides access to environment variables.
/// Docs: <https://developer.android.com/reference/android/os/Environment>
/// java: android.os.Environment
pub struct Environment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Environment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Environment with fn from_jobject(obj) {
  Environment(obj)
}

///|
pub impl @JniRuntime.JavaObject for Environment with fn static_class_name() {
  Some(b"android/os/Environment")
}

///|
pub impl Eq for Environment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Environment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Environment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Environment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Environment with Eq::{equal, not_equal}

///|
pub extend Environment with Hash::{hash_combine, hash}

///|
pub extend Environment with Show::{output, to_string}

///|
pub impl @debug.Debug for Environment with fn to_repr(self) {
  @debug.Repr::opaque_("Environment", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Environment with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnvironment {
  fn as_environment(Self) -> Environment
}

///|
pub impl IsEnvironment for Environment with fn as_environment(self) {
  self
}

///|
pub extend Environment with IsEnvironment::{as_environment}

///|
pub impl @JavaLang.IsObject for Environment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Environment with @JavaLang.IsObject::{as_object}

///|
let f_environment__directory_alarms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_ALARMS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_ALARMS>
pub fn Environment::get_directory_alarms() -> String? {
  match f_environment__directory_alarms.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_alarms(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_alarms.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_audiobooks : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_AUDIOBOOKS", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_AUDIOBOOKS>
pub fn Environment::get_directory_audiobooks() -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_environment__directory_audiobooks.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::directory_audiobooks_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Environment::set_directory_audiobooks(
  value : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_audiobooks.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_dcim : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_DCIM", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_DCIM>
pub fn Environment::get_directory_dcim() -> String? {
  match f_environment__directory_dcim.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_dcim(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_dcim.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_documents : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_DOCUMENTS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_DOCUMENTS>
pub fn Environment::get_directory_documents() -> String? {
  match f_environment__directory_documents.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_documents(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_documents.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_downloads : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_DOWNLOADS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_DOWNLOADS>
pub fn Environment::get_directory_downloads() -> String? {
  match f_environment__directory_downloads.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_downloads(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_downloads.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_movies : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_MOVIES", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_MOVIES>
pub fn Environment::get_directory_movies() -> String? {
  match f_environment__directory_movies.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_movies(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_movies.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_music : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_MUSIC", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_MUSIC>
pub fn Environment::get_directory_music() -> String? {
  match f_environment__directory_music.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_music(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_music.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_notifications : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_NOTIFICATIONS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_NOTIFICATIONS>
pub fn Environment::get_directory_notifications() -> String? {
  match f_environment__directory_notifications.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_notifications(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_notifications.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_pictures : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_PICTURES", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_PICTURES>
pub fn Environment::get_directory_pictures() -> String? {
  match f_environment__directory_pictures.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_pictures(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_pictures.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_podcasts : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_PODCASTS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_PODCASTS>
pub fn Environment::get_directory_podcasts() -> String? {
  match f_environment__directory_podcasts.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_podcasts(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_podcasts.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_recordings : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_RECORDINGS", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_RECORDINGS>
pub fn Environment::get_directory_recordings() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_environment__directory_recordings.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Environment::directory_recordings_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Environment::set_directory_recordings(
  value : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_recordings.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_ringtones : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_RINGTONES", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_RINGTONES>
pub fn Environment::get_directory_ringtones() -> String? {
  match f_environment__directory_ringtones.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::set_directory_ringtones(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_ringtones.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_environment__directory_screenshots : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Environment", b"DIRECTORY_SCREENSHOTS", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#DIRECTORY_SCREENSHOTS>
pub fn Environment::get_directory_screenshots() -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_environment__directory_screenshots.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Environment::directory_screenshots_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Environment::set_directory_screenshots(
  value : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_environment__directory_screenshots.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_BAD_REMOVAL>
pub const Environment_MEDIA_BAD_REMOVAL : String = "bad_removal"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_CHECKING>
pub const Environment_MEDIA_CHECKING : String = "checking"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_EJECTING>
pub const Environment_MEDIA_EJECTING : String = "ejecting"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_MOUNTED>
pub const Environment_MEDIA_MOUNTED : String = "mounted"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_MOUNTED_READ_ONLY>
pub const Environment_MEDIA_MOUNTED_READ_ONLY : String = "mounted_ro"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_NOFS>
pub const Environment_MEDIA_NOFS : String = "nofs"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_REMOVED>
pub const Environment_MEDIA_REMOVED : String = "removed"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_SHARED>
pub const Environment_MEDIA_SHARED : String = "shared"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_UNKNOWN>
pub const Environment_MEDIA_UNKNOWN : String = "unknown"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_UNMOUNTABLE>
pub const Environment_MEDIA_UNMOUNTABLE : String = "unmountable"

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#MEDIA_UNMOUNTED>
pub const Environment_MEDIA_UNMOUNTED : String = "unmounted"

///|
let m_environment__data_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getDataDirectory", b"()Ljava/io/File;", true,
)

///|
/// Return the user data directory.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getDataDirectory()>
pub fn Environment::data_directory() -> @JavaIo.File? {
  let value = m_environment__data_directory.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_environment__download_cache_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getDownloadCacheDirectory", b"()Ljava/io/File;", true,
)

///|
/// Return the download/cache content directory.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getDownloadCacheDirectory()>
pub fn Environment::download_cache_directory() -> @JavaIo.File? {
  let value = m_environment__download_cache_directory.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_environment__external_storage_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getExternalStorageDirectory", b"()Ljava/io/File;",
  true,
)

///|
/// Return the primary shared/external storage directory.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getExternalStorageDirectory()>
pub fn Environment::external_storage_directory() -> @JavaIo.File? {
  let value = m_environment__external_storage_directory.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_environment__external_storage_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getExternalStorageState", b"()Ljava/lang/String;",
  true,
)

///|
/// Returns the current state of the primary shared/external storage media.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getExternalStorageState()>
pub fn Environment::external_storage_state() -> String? {
  let value = m_environment__external_storage_state.invoke_static_string_0()
  value
}

///|
let m_environment__get_external_storage_public_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getExternalStoragePublicDirectory", b"(Ljava/lang/String;)Ljava/io/File;",
  true,
)

///|
/// Get a top-level shared/external storage directory for placing files of a particular type.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getExternalStoragePublicDirectory(java.lang.String)>
pub fn Environment::get_external_storage_public_directory(
  type_ : String,
) -> @JavaIo.File? {
  let args = m_environment__get_external_storage_public_directory.borrow_args(1)
  args.set_string(0, type_)
  let value = m_environment__get_external_storage_public_directory.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_environment__get_external_storage_public_directory.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_environment__get_external_storage_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getExternalStorageState", b"(Ljava/io/File;)Ljava/lang/String;",
  true,
)

///|
/// Returns the current state of the shared/external storage media at the given path.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getExternalStorageState(java.io.File)>
pub fn[T : @JavaIo.IsFile] Environment::get_external_storage_state(
  path : T,
) -> String? {
  let value = m_environment__get_external_storage_state.invoke_static_string_obj(
    path.as_file().as_jobject(),
  )
  value
}

///|
let m_environment__get_storage_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getStorageState", b"(Ljava/io/File;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#getStorageState(java.io.File)>
pub fn[T : @JavaIo.IsFile] Environment::get_storage_state(path : T) -> String? {
  let value = m_environment__get_storage_state.invoke_static_string_obj(
    path.as_file().as_jobject(),
  )
  value
}

///|
let m_environment__is_external_storage_emulated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageEmulated", b"()Z", true,
)

///|
/// Returns whether the primary shared/external storage media is emulated.
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageEmulated()>
pub fn Environment::is_external_storage_emulated() -> Bool {
  let value = m_environment__is_external_storage_emulated.invoke_static_bool_0()
  value
}

///|
let m_environment__is_external_storage_emulated_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageEmulated", b"(Ljava/io/File;)Z",
  true,
)

///|
/// Returns whether the shared/external storage media at the given path is emulated.
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageEmulated(java.io.File)>
pub fn[T : @JavaIo.IsFile] Environment::is_external_storage_emulated_file(
  path : T,
) -> Bool {
  let value = m_environment__is_external_storage_emulated_file.invoke_static_bool_obj(
    path.as_file().as_jobject(),
  )
  value
}

///|
let m_environment__is_external_storage_legacy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageLegacy", b"()Z", true,
)

///|
/// Returns whether the shared/external storage media is a legacy view that includes files not owned by the app.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageLegacy()>
pub fn Environment::is_external_storage_legacy() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_environment__is_external_storage_legacy.invoke_static_bool_0()
  value
}

///|
pub fn Environment::is_external_storage_legacy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_environment__is_external_storage_legacy_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageLegacy", b"(Ljava/io/File;)Z", true,
)

///|
/// Returns whether the shared/external storage media is a legacy view that includes files not owned by the app.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageLegacy(java.io.File)>
pub fn[T : @JavaIo.IsFile] Environment::is_external_storage_legacy_file(
  path : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_environment__is_external_storage_legacy_file.invoke_static_bool_obj(
    path.as_file().as_jobject(),
  )
  value
}

///|
pub fn Environment::is_external_storage_legacy_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_environment__is_external_storage_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageManager", b"()Z", true,
)

///|
/// Returns whether the calling app has All Files Access on the primary shared/external storage media.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageManager()>
pub fn Environment::is_external_storage_manager() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_environment__is_external_storage_manager.invoke_static_bool_0()
  value
}

///|
pub fn Environment::is_external_storage_manager_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_environment__is_external_storage_manager_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageManager", b"(Ljava/io/File;)Z", true,
)

///|
/// Returns whether the calling app has All Files Access at the given `path`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageManager(java.io.File)>
pub fn[T : @JavaIo.IsFile] Environment::is_external_storage_manager_file(
  path : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_environment__is_external_storage_manager_file.invoke_static_bool_obj(
    path.as_file().as_jobject(),
  )
  value
}

///|
pub fn Environment::is_external_storage_manager_file_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_environment__is_external_storage_removable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageRemovable", b"()Z", true,
)

///|
/// Returns whether the primary shared/external storage media is physically removable.
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageRemovable()>
pub fn Environment::is_external_storage_removable() -> Bool {
  let value = m_environment__is_external_storage_removable.invoke_static_bool_0()
  value
}

///|
let m_environment__is_external_storage_removable_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"isExternalStorageRemovable", b"(Ljava/io/File;)Z",
  true,
)

///|
/// Returns whether the shared/external storage media at the given path is physically removable.
/// Docs: <https://developer.android.com/reference/android/os/Environment#isExternalStorageRemovable(java.io.File)>
pub fn[T : @JavaIo.IsFile] Environment::is_external_storage_removable_file(
  path : T,
) -> Bool {
  let value = m_environment__is_external_storage_removable_file.invoke_static_bool_obj(
    path.as_file().as_jobject(),
  )
  value
}

///|
let m_environment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Environment#Environment()>
pub fn Environment::new() -> Environment {
  let made = m_environment__new.invoke_new_0()
  match made {
    Some(obj) => Environment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Environment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_environment__root_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getRootDirectory", b"()Ljava/io/File;", true,
)

///|
/// Return root of the "system" partition holding the core Android OS.
/// Docs: <https://developer.android.com/reference/android/os/Environment#getRootDirectory()>
pub fn Environment::root_directory() -> @JavaIo.File {
  let value = m_environment__root_directory.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
let m_environment__storage_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Environment", b"getStorageDirectory", b"()Ljava/io/File;", true,
)

///|
/// Return root directory where all external storage devices will be mounted.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Environment#getStorageDirectory()>
pub fn Environment::storage_directory() -> @JavaIo.File raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_environment__storage_directory.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
pub fn Environment::storage_directory_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Environment::cast(obj : T) -> Environment? {
  @JniRuntime.cast(obj.as_jobject())
}
