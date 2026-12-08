///|
/// This is the interface to be implemented for the class that is specified by the `android.R.styleable#AndroidManifestApplication_zygotePreloadName` android:zygotePreloadName} of the &lt;application&gt;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ZygotePreload>
/// java: android.app.ZygotePreload
pub struct ZygotePreload(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ZygotePreload with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ZygotePreload with fn from_jobject(obj) {
  ZygotePreload(obj)
}

///|
pub impl @JniRuntime.JavaObject for ZygotePreload with fn static_class_name() {
  Some(b"android/app/ZygotePreload")
}

///|
pub impl Eq for ZygotePreload with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ZygotePreload with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ZygotePreload with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ZygotePreload with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ZygotePreload with Eq::{equal, not_equal}

///|
pub extend ZygotePreload with Hash::{hash_combine, hash}

///|
pub extend ZygotePreload with Show::{output, to_string}

///|
pub impl @debug.Debug for ZygotePreload with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ZygotePreload",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ZygotePreload with @debug.Debug::{to_repr}

///|
pub(open) trait IsZygotePreload {
  fn as_zygote_preload(Self) -> ZygotePreload
}

///|
pub impl IsZygotePreload for ZygotePreload with fn as_zygote_preload(self) {
  self
}

///|
pub extend ZygotePreload with IsZygotePreload::{as_zygote_preload}

///|
pub impl @JavaLang.IsObject for ZygotePreload with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ZygotePreload with @JavaLang.IsObject::{as_object}

///|
let m_zygote_preload__do_preload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ZygotePreload", b"doPreload", b"(Landroid/content/pm/ApplicationInfo;)V",
  false,
)

///|
/// This method is called once every time the Application Zygote is started.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ZygotePreload#doPreload(android.content.pm.ApplicationInfo)>
pub fn[T : @AndroidContentPm.IsApplicationInfo] ZygotePreload::do_preload(
  self : ZygotePreload,
  app_info : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_zygote_preload__do_preload.invoke_void_obj(
    self.0,
    app_info.as_application_info().as_jobject(),
  )
}

///|
pub fn ZygotePreload::do_preload_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] ZygotePreload::cast(
  obj : T,
) -> ZygotePreload? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.ZygotePreload.doPreload`.
pub fn ZygotePreload::implement(
  do_preload : (@AndroidContentPm.ApplicationInfo) -> Unit raise?,
) -> ZygotePreload raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/app/ZygotePreload"], (
    __sig,
    __args,
  ) => {
    if __sig == "doPreload(Landroid/content/pm/ApplicationInfo;)V" &&
      __args.length() >= 1 {
      let __a0 : @AndroidContentPm.ApplicationInfo = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          @AndroidContentPm.ApplicationInfo::from_jobject(
            @JniRuntime.null_object(),
          )
        }
        Some(obj) => @AndroidContentPm.ApplicationInfo::from_jobject(obj)
      }
      do_preload(__a0)
      None
    } else {
      None
    }
  })
  ZygotePreload::from_jobject(__proxy)
}
