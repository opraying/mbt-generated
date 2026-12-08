///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.MainThreadPriorityDelegate>
/// java: androidx.wear.watchface.WatchFaceService$MainThreadPriorityDelegate
pub struct WatchFaceService_MainThreadPriorityDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_MainThreadPriorityDelegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_MainThreadPriorityDelegate with fn from_jobject(
  obj,
) {
  WatchFaceService_MainThreadPriorityDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_MainThreadPriorityDelegate with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$MainThreadPriorityDelegate")
}

///|
pub impl Eq for WatchFaceService_MainThreadPriorityDelegate with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_MainThreadPriorityDelegate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_MainThreadPriorityDelegate with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with Eq::{
  equal,
  not_equal,
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WatchFaceService_MainThreadPriorityDelegate with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFaceService_MainThreadPriorityDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWatchFaceService_MainThreadPriorityDelegate {
  fn as_watch_face_service_main_thread_priority_delegate(Self) -> WatchFaceService_MainThreadPriorityDelegate
}

///|
pub impl IsWatchFaceService_MainThreadPriorityDelegate for WatchFaceService_MainThreadPriorityDelegate with fn as_watch_face_service_main_thread_priority_delegate(
  self,
) {
  self
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with IsWatchFaceService_MainThreadPriorityDelegate::{
  as_watch_face_service_main_thread_priority_delegate,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_MainThreadPriorityDelegate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_MainThreadPriorityDelegate with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_service_main_thread_priority_delegate__set_interactive_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$MainThreadPriorityDelegate", b"setInteractivePriority",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.MainThreadPriorityDelegate#setInteractivePriority()>
pub fn WatchFaceService_MainThreadPriorityDelegate::set_interactive_priority(
  self : WatchFaceService_MainThreadPriorityDelegate,
) -> Unit {
  m_watch_face_service_main_thread_priority_delegate__set_interactive_priority.invoke_void_0(
    self.0,
  )
}

///|
let m_watch_face_service_main_thread_priority_delegate__set_normal_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$MainThreadPriorityDelegate", b"setNormalPriority",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.MainThreadPriorityDelegate#setNormalPriority()>
pub fn WatchFaceService_MainThreadPriorityDelegate::set_normal_priority(
  self : WatchFaceService_MainThreadPriorityDelegate,
) -> Unit {
  m_watch_face_service_main_thread_priority_delegate__set_normal_priority.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_MainThreadPriorityDelegate::cast(
  obj : T,
) -> WatchFaceService_MainThreadPriorityDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFaceService$MainThreadPriorityDelegate`.
pub fn WatchFaceService_MainThreadPriorityDelegate::implement(
  set_normal_priority? : () -> Unit raise?,
  set_interactive_priority? : () -> Unit raise?,
) -> WatchFaceService_MainThreadPriorityDelegate raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/WatchFaceService$MainThreadPriorityDelegate"],
    (__sig, _args) => {
      if __sig == "setNormalPriority()V" {
        match set_normal_priority {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "setInteractivePriority()V" {
        match set_interactive_priority {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  WatchFaceService_MainThreadPriorityDelegate::from_jobject(__proxy)
}
