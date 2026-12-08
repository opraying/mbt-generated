///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.OnChecksumsReadyListener>
/// java: android.content.pm.PackageManager$OnChecksumsReadyListener
pub struct PackageManager_OnChecksumsReadyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManager_OnChecksumsReadyListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_OnChecksumsReadyListener with fn from_jobject(
  obj,
) {
  PackageManager_OnChecksumsReadyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_OnChecksumsReadyListener with fn static_class_name() {
  Some(b"android/content/pm/PackageManager$OnChecksumsReadyListener")
}

///|
pub impl Eq for PackageManager_OnChecksumsReadyListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManager_OnChecksumsReadyListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManager_OnChecksumsReadyListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManager_OnChecksumsReadyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManager_OnChecksumsReadyListener with Eq::{equal, not_equal}

///|
pub extend PackageManager_OnChecksumsReadyListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PackageManager_OnChecksumsReadyListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PackageManager_OnChecksumsReadyListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageManager_OnChecksumsReadyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManager_OnChecksumsReadyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManager_OnChecksumsReadyListener {
  fn as_package_manager_on_checksums_ready_listener(Self) -> PackageManager_OnChecksumsReadyListener
}

///|
pub impl IsPackageManager_OnChecksumsReadyListener for PackageManager_OnChecksumsReadyListener with fn as_package_manager_on_checksums_ready_listener(
  self,
) {
  self
}

///|
pub extend PackageManager_OnChecksumsReadyListener with IsPackageManager_OnChecksumsReadyListener::{
  as_package_manager_on_checksums_ready_listener,
}

///|
pub impl @JavaLang.IsObject for PackageManager_OnChecksumsReadyListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManager_OnChecksumsReadyListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_package_manager_on_checksums_ready_listener__on_checksums_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$OnChecksumsReadyListener", b"onChecksumsReady",
  b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/pm/ApkChecksum;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.OnChecksumsReadyListener#onChecksumsReady(java.util.List)>
pub fn[T : @JavaUtil.IsList] PackageManager_OnChecksumsReadyListener::on_checksums_ready(
  self : PackageManager_OnChecksumsReadyListener,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_package_manager_on_checksums_ready_listener__on_checksums_ready.invoke_void_obj(
    self.0,
    arg0.as_list().as_jobject(),
  )
}

///|
pub fn PackageManager_OnChecksumsReadyListener::on_checksums_ready_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManager_OnChecksumsReadyListener::cast(
  obj : T,
) -> PackageManager_OnChecksumsReadyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.pm.PackageManager$OnChecksumsReadyListener.onChecksumsReady`.
pub fn PackageManager_OnChecksumsReadyListener::implement(
  on_checksums_ready : (@JavaUtil.List[@JniRuntime.JObject]) -> Unit raise?,
) -> PackageManager_OnChecksumsReadyListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/pm/PackageManager$OnChecksumsReadyListener"],
    (__sig, __args) => {
      if __sig == "onChecksumsReady(Ljava/util/List;)V" && __args.length() >= 1 {
        let __a0 : @JavaUtil.List[@JniRuntime.JObject] = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        on_checksums_ready(__a0)
        None
      } else {
        None
      }
    },
  )
  PackageManager_OnChecksumsReadyListener::from_jobject(__proxy)
}
