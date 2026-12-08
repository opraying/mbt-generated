///|
/// Various version strings.
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION>
/// java: android.os.Build$VERSION
pub struct Build_VERSION(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Build_VERSION with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Build_VERSION with fn from_jobject(obj) {
  Build_VERSION(obj)
}

///|
pub impl @JniRuntime.JavaObject for Build_VERSION with fn static_class_name() {
  Some(b"android/os/Build$VERSION")
}

///|
pub impl Eq for Build_VERSION with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Build_VERSION with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Build_VERSION with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Build_VERSION with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Build_VERSION with Eq::{equal, not_equal}

///|
pub extend Build_VERSION with Hash::{hash_combine, hash}

///|
pub extend Build_VERSION with Show::{output, to_string}

///|
pub impl @debug.Debug for Build_VERSION with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Build_VERSION",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Build_VERSION with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuild_VERSION {
  fn as_build_version(Self) -> Build_VERSION
}

///|
pub impl IsBuild_VERSION for Build_VERSION with fn as_build_version(self) {
  self
}

///|
pub extend Build_VERSION with IsBuild_VERSION::{as_build_version}

///|
pub impl @JavaLang.IsObject for Build_VERSION with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Build_VERSION with @JavaLang.IsObject::{as_object}

///|
let f_build_version__base_os : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"BASE_OS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#BASE_OS>
pub fn Build_VERSION::get_base_os() -> String? {
  match f_build_version__base_os.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build_version__codename : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"CODENAME", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#CODENAME>
pub fn Build_VERSION::get_codename() -> String? {
  match f_build_version__codename.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build_version__incremental : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"INCREMENTAL", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#INCREMENTAL>
pub fn Build_VERSION::get_incremental() -> String? {
  match f_build_version__incremental.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build_version__media_performance_class : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"MEDIA_PERFORMANCE_CLASS", b"I", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#MEDIA_PERFORMANCE_CLASS>
pub fn Build_VERSION::get_media_performance_class() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_build_version__media_performance_class.get_static_i32()
}

///|
pub fn Build_VERSION::media_performance_class_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_build_version__preview_sdk_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"PREVIEW_SDK_INT", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#PREVIEW_SDK_INT>
pub fn Build_VERSION::get_preview_sdk_int() -> Int32 {
  f_build_version__preview_sdk_int.get_static_i32()
}

///|
let f_build_version__release : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"RELEASE", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#RELEASE>
pub fn Build_VERSION::get_release() -> String? {
  match f_build_version__release.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build_version__release_or_codename : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"RELEASE_OR_CODENAME", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#RELEASE_OR_CODENAME>
pub fn Build_VERSION::get_release_or_codename() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_build_version__release_or_codename.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Build_VERSION::release_or_codename_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_build_version__release_or_preview_display : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"RELEASE_OR_PREVIEW_DISPLAY", b"Ljava/lang/String;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#RELEASE_OR_PREVIEW_DISPLAY>
pub fn Build_VERSION::get_release_or_preview_display() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_build_version__release_or_preview_display.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Build_VERSION::release_or_preview_display_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_build_version__sdk : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"SDK", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#SDK>
pub fn Build_VERSION::get_sdk() -> String? {
  match f_build_version__sdk.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build_version__sdk_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"SDK_INT", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#SDK_INT>
pub fn Build_VERSION::get_sdk_int() -> Int32 {
  f_build_version__sdk_int.get_static_i32()
}

///|
let f_build_version__security_patch : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build$VERSION", b"SECURITY_PATCH", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#SECURITY_PATCH>
pub fn Build_VERSION::get_security_patch() -> String? {
  match f_build_version__security_patch.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_build_version__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$VERSION", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION#VERSION()>
pub fn Build_VERSION::new() -> Build_VERSION {
  let made = m_build_version__new.invoke_new_0()
  match made {
    Some(obj) => Build_VERSION::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Build_VERSION::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Build_VERSION::cast(
  obj : T,
) -> Build_VERSION? {
  @JniRuntime.cast(obj.as_jobject())
}
