///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStatusObserver>
/// java: android.content.SyncStatusObserver
pub struct SyncStatusObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncStatusObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncStatusObserver with fn from_jobject(obj) {
  SyncStatusObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncStatusObserver with fn static_class_name() {
  Some(b"android/content/SyncStatusObserver")
}

///|
pub impl Eq for SyncStatusObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncStatusObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncStatusObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncStatusObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncStatusObserver with Eq::{equal, not_equal}

///|
pub extend SyncStatusObserver with Hash::{hash_combine, hash}

///|
pub extend SyncStatusObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncStatusObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncStatusObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncStatusObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncStatusObserver {
  fn as_sync_status_observer(Self) -> SyncStatusObserver
}

///|
pub impl IsSyncStatusObserver for SyncStatusObserver with fn as_sync_status_observer(
  self,
) {
  self
}

///|
pub extend SyncStatusObserver with IsSyncStatusObserver::{
  as_sync_status_observer,
}

///|
pub impl @JavaLang.IsObject for SyncStatusObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncStatusObserver with @JavaLang.IsObject::{as_object}

///|
let m_sync_status_observer__on_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStatusObserver", b"onStatusChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStatusObserver#onStatusChanged(int)>
pub fn SyncStatusObserver::on_status_changed(
  self : SyncStatusObserver,
  which : Int32,
) -> Unit {
  m_sync_status_observer__on_status_changed.invoke_void_i32(self.0, which)
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncStatusObserver::cast(
  obj : T,
) -> SyncStatusObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.SyncStatusObserver.onStatusChanged`.
pub fn SyncStatusObserver::implement(
  on_status_changed : (Int32) -> Unit raise?,
) -> SyncStatusObserver raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/SyncStatusObserver"],
    (__sig, __args) => {
      if __sig == "onStatusChanged(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_status_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  SyncStatusObserver::from_jobject(__proxy)
}
