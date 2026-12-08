///|
/// Represents the app that launched the component.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ComponentCaller>
/// java: android.app.ComponentCaller
pub struct ComponentCaller(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentCaller with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentCaller with fn from_jobject(obj) {
  ComponentCaller(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentCaller with fn static_class_name() {
  Some(b"android/app/ComponentCaller")
}

///|
pub impl Eq for ComponentCaller with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentCaller with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentCaller with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentCaller with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentCaller with Eq::{equal, not_equal}

///|
pub extend ComponentCaller with Hash::{hash_combine, hash}

///|
pub extend ComponentCaller with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentCaller with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentCaller",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentCaller with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentCaller {
  fn as_component_caller(Self) -> ComponentCaller
}

///|
pub impl IsComponentCaller for ComponentCaller with fn as_component_caller(self) {
  self
}

///|
pub extend ComponentCaller with IsComponentCaller::{as_component_caller}

///|
pub impl @JavaLang.IsObject for ComponentCaller with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentCaller with @JavaLang.IsObject::{as_object}

///|
let m_component_caller__check_content_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ComponentCaller", b"checkContentUriPermission", b"(Landroid/net/Uri;I)I",
  false,
)

///|
/// Determines whether this component caller had access to a specific content URI at launch time.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ComponentCaller#checkContentUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentCaller::check_content_uri_permission(
  self : ComponentCaller,
  uri : T,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_component_caller__check_content_uri_permission.invoke_i32_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
  value
}

///|
pub fn ComponentCaller::check_content_uri_permission_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_component_caller__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ComponentCaller", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ComponentCaller#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComponentCaller::equals(
  self : ComponentCaller,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_component_caller__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn ComponentCaller::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_component_caller__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ComponentCaller", b"getPackage", b"()Ljava/lang/String;", false,
)

///|
/// Returns the package name of this component caller.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ComponentCaller#getPackage()>
pub fn ComponentCaller::get_package(
  self : ComponentCaller,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_component_caller__get_package.invoke_string_0(self.0)
  value
}

///|
pub fn ComponentCaller::get_package_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_component_caller__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ComponentCaller", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ComponentCaller#hashCode()>
pub fn ComponentCaller::hash_code(
  self : ComponentCaller,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_component_caller__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ComponentCaller::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_component_caller__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ComponentCaller", b"getUid", b"()I", false,
)

///|
/// Returns the uid of this component caller.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ComponentCaller#getUid()>
pub fn ComponentCaller::uid(
  self : ComponentCaller,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_component_caller__uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ComponentCaller::uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentCaller::cast(
  obj : T,
) -> ComponentCaller? {
  @JniRuntime.cast(obj.as_jobject())
}
