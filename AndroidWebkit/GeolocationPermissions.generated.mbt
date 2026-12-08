///|
/// This class is used to manage permissions for the WebView's Geolocation JavaScript API.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions>
/// java: android.webkit.GeolocationPermissions
pub struct GeolocationPermissions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GeolocationPermissions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GeolocationPermissions with fn from_jobject(
  obj,
) {
  GeolocationPermissions(obj)
}

///|
pub impl @JniRuntime.JavaObject for GeolocationPermissions with fn static_class_name() {
  Some(b"android/webkit/GeolocationPermissions")
}

///|
pub impl Eq for GeolocationPermissions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GeolocationPermissions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GeolocationPermissions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GeolocationPermissions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GeolocationPermissions with Eq::{equal, not_equal}

///|
pub extend GeolocationPermissions with Hash::{hash_combine, hash}

///|
pub extend GeolocationPermissions with Show::{output, to_string}

///|
pub impl @debug.Debug for GeolocationPermissions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GeolocationPermissions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GeolocationPermissions with @debug.Debug::{to_repr}

///|
pub(open) trait IsGeolocationPermissions {
  fn as_geolocation_permissions(Self) -> GeolocationPermissions
}

///|
pub impl IsGeolocationPermissions for GeolocationPermissions with fn as_geolocation_permissions(
  self,
) {
  self
}

///|
pub extend GeolocationPermissions with IsGeolocationPermissions::{
  as_geolocation_permissions,
}

///|
pub impl @JavaLang.IsObject for GeolocationPermissions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GeolocationPermissions with @JavaLang.IsObject::{as_object}

///|
let m_geolocation_permissions__allow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions", b"allow", b"(Ljava/lang/String;)V", false,
)

///|
/// Allows the specified origin to use the Geolocation API.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions#allow(java.lang.String)>
pub fn GeolocationPermissions::allow(
  self : GeolocationPermissions,
  origin : String,
) -> Unit {
  let args = m_geolocation_permissions__allow.borrow_args(1)
  args.set_string(0, origin)
  m_geolocation_permissions__allow.invoke_void(self.0, args)
  args.drop_locals()
  m_geolocation_permissions__allow.release_args()
}

///|
let m_geolocation_permissions__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions", b"clear", b"(Ljava/lang/String;)V", false,
)

///|
/// Clears the Geolocation permission state for the specified origin.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions#clear(java.lang.String)>
pub fn GeolocationPermissions::clear(
  self : GeolocationPermissions,
  origin : String,
) -> Unit {
  let args = m_geolocation_permissions__clear.borrow_args(1)
  args.set_string(0, origin)
  m_geolocation_permissions__clear.invoke_void(self.0, args)
  args.drop_locals()
  m_geolocation_permissions__clear.release_args()
}

///|
let m_geolocation_permissions__clear_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions", b"clearAll", b"()V", false,
)

///|
/// Clears the Geolocation permission state for all origins.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions#clearAll()>
pub fn GeolocationPermissions::clear_all(self : GeolocationPermissions) -> Unit {
  m_geolocation_permissions__clear_all.invoke_void_0(self.0)
}

///|
let m_geolocation_permissions__get_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions", b"getAllowed", b"(Ljava/lang/String;Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Gets the Geolocation permission state for the specified origin.
/// signature: (Ljava/lang/String;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions#getAllowed(java.lang.String,%20android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] GeolocationPermissions::get_allowed(
  self : GeolocationPermissions,
  origin : String,
  callback : T,
) -> Unit {
  let args = m_geolocation_permissions__get_allowed.borrow_args(2)
  args.set_string(0, origin)
  let held1 = callback.as_value_callback().as_jobject()
  args.set_obj(1, held1)
  m_geolocation_permissions__get_allowed.invoke_void(self.0, args)
  args.drop_locals()
  m_geolocation_permissions__get_allowed.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_geolocation_permissions__get_origins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions", b"getOrigins", b"(Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Gets the set of origins for which Geolocation permissions are stored.
/// signature: (Landroid/webkit/ValueCallback<Ljava/util/Set<Ljava/lang/String;>;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions#getOrigins(android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] GeolocationPermissions::get_origins(
  self : GeolocationPermissions,
  callback : T,
) -> Unit {
  m_geolocation_permissions__get_origins.invoke_void_obj(
    self.0,
    callback.as_value_callback().as_jobject(),
  )
}

///|
let m_geolocation_permissions__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions", b"getInstance", b"()Landroid/webkit/GeolocationPermissions;",
  true,
)

///|
/// Gets the singleton instance of this class.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions#getInstance()>
pub fn GeolocationPermissions::instance() -> GeolocationPermissions? {
  let value = m_geolocation_permissions__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(GeolocationPermissions::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GeolocationPermissions::cast(
  obj : T,
) -> GeolocationPermissions? {
  @JniRuntime.cast(obj.as_jobject())
}
