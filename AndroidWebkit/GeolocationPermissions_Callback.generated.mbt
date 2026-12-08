///|
/// A callback interface used by the host application to set the Geolocation permission state for an origin.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions.Callback>
/// java: android.webkit.GeolocationPermissions$Callback
pub struct GeolocationPermissions_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GeolocationPermissions_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GeolocationPermissions_Callback with fn from_jobject(
  obj,
) {
  GeolocationPermissions_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for GeolocationPermissions_Callback with fn static_class_name() {
  Some(b"android/webkit/GeolocationPermissions$Callback")
}

///|
pub impl Eq for GeolocationPermissions_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GeolocationPermissions_Callback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GeolocationPermissions_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GeolocationPermissions_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GeolocationPermissions_Callback with Eq::{equal, not_equal}

///|
pub extend GeolocationPermissions_Callback with Hash::{hash_combine, hash}

///|
pub extend GeolocationPermissions_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for GeolocationPermissions_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GeolocationPermissions_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GeolocationPermissions_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsGeolocationPermissions_Callback {
  fn as_geolocation_permissions_callback(Self) -> GeolocationPermissions_Callback
}

///|
pub impl IsGeolocationPermissions_Callback for GeolocationPermissions_Callback with fn as_geolocation_permissions_callback(
  self,
) {
  self
}

///|
pub extend GeolocationPermissions_Callback with IsGeolocationPermissions_Callback::{
  as_geolocation_permissions_callback,
}

///|
pub impl @JavaLang.IsObject for GeolocationPermissions_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GeolocationPermissions_Callback with @JavaLang.IsObject::{as_object}

///|
let m_geolocation_permissions_callback__invoke : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/GeolocationPermissions$Callback", b"invoke", b"(Ljava/lang/String;ZZ)V",
  false,
)

///|
/// Sets the Geolocation permission state for the supplied origin.
/// Docs: <https://developer.android.com/reference/android/webkit/GeolocationPermissions.Callback#invoke(java.lang.String,%20boolean,%20boolean)>
pub fn GeolocationPermissions_Callback::invoke(
  self : GeolocationPermissions_Callback,
  origin : String,
  allow : Bool,
  retain : Bool,
) -> Unit {
  let args = m_geolocation_permissions_callback__invoke.borrow_args(3)
  args.set_string(0, origin)
  args.set_bool(1, allow)
  args.set_bool(2, retain)
  m_geolocation_permissions_callback__invoke.invoke_void(self.0, args)
  args.drop_locals()
  m_geolocation_permissions_callback__invoke.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] GeolocationPermissions_Callback::cast(
  obj : T,
) -> GeolocationPermissions_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.GeolocationPermissions$Callback.invoke`.
pub fn GeolocationPermissions_Callback::implement(
  invoke : (String?, Bool, Bool) -> Unit raise?,
) -> GeolocationPermissions_Callback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/GeolocationPermissions$Callback"],
    (__sig, __args) => {
      if __sig == "invoke(Ljava/lang/String;ZZ)V" && __args.length() >= 3 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        let __a2 = @JniRuntime.unbox_bool(__args[2])
        invoke(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  GeolocationPermissions_Callback::from_jobject(__proxy)
}
