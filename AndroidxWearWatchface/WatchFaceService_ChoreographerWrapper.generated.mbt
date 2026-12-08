///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.ChoreographerWrapper>
/// java: androidx.wear.watchface.WatchFaceService$ChoreographerWrapper
pub struct WatchFaceService_ChoreographerWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_ChoreographerWrapper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_ChoreographerWrapper with fn from_jobject(
  obj,
) {
  WatchFaceService_ChoreographerWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_ChoreographerWrapper with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$ChoreographerWrapper")
}

///|
pub impl Eq for WatchFaceService_ChoreographerWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_ChoreographerWrapper with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_ChoreographerWrapper with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_ChoreographerWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_ChoreographerWrapper with Eq::{equal, not_equal}

///|
pub extend WatchFaceService_ChoreographerWrapper with Hash::{hash_combine, hash}

///|
pub extend WatchFaceService_ChoreographerWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceService_ChoreographerWrapper with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFaceService_ChoreographerWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_ChoreographerWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceService_ChoreographerWrapper {
  fn as_watch_face_service_choreographer_wrapper(Self) -> WatchFaceService_ChoreographerWrapper
}

///|
pub impl IsWatchFaceService_ChoreographerWrapper for WatchFaceService_ChoreographerWrapper with fn as_watch_face_service_choreographer_wrapper(
  self,
) {
  self
}

///|
pub extend WatchFaceService_ChoreographerWrapper with IsWatchFaceService_ChoreographerWrapper::{
  as_watch_face_service_choreographer_wrapper,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_ChoreographerWrapper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_ChoreographerWrapper with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_service_choreographer_wrapper__post_frame_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$ChoreographerWrapper", b"postFrameCallback",
  b"(Landroid/view/Choreographer$FrameCallback;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.ChoreographerWrapper#postFrameCallback(android.view.Choreographer.FrameCallback)>
pub fn[T : @AndroidView.IsChoreographer_FrameCallback] WatchFaceService_ChoreographerWrapper::post_frame_callback(
  self : WatchFaceService_ChoreographerWrapper,
  callback : T,
) -> Unit {
  m_watch_face_service_choreographer_wrapper__post_frame_callback.invoke_void_obj(
    self.0,
    callback.as_choreographer_frame_callback().as_jobject(),
  )
}

///|
let m_watch_face_service_choreographer_wrapper__remove_frame_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$ChoreographerWrapper", b"removeFrameCallback",
  b"(Landroid/view/Choreographer$FrameCallback;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.ChoreographerWrapper#removeFrameCallback(android.view.Choreographer.FrameCallback)>
pub fn[T : @AndroidView.IsChoreographer_FrameCallback] WatchFaceService_ChoreographerWrapper::remove_frame_callback(
  self : WatchFaceService_ChoreographerWrapper,
  callback : T,
) -> Unit {
  m_watch_face_service_choreographer_wrapper__remove_frame_callback.invoke_void_obj(
    self.0,
    callback.as_choreographer_frame_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_ChoreographerWrapper::cast(
  obj : T,
) -> WatchFaceService_ChoreographerWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFaceService$ChoreographerWrapper`.
pub fn WatchFaceService_ChoreographerWrapper::implement(
  post_frame_callback? : (@AndroidView.Choreographer_FrameCallback) -> Unit raise?,
  remove_frame_callback? : (@AndroidView.Choreographer_FrameCallback) -> Unit raise?,
) -> WatchFaceService_ChoreographerWrapper raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/WatchFaceService$ChoreographerWrapper"],
    (__sig, __args) => {
      if __sig ==
        "postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V" &&
        __args.length() >= 1 {
        match post_frame_callback {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.Choreographer_FrameCallback = match
              __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.Choreographer_FrameCallback::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                @AndroidView.Choreographer_FrameCallback::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V" &&
        __args.length() >= 1 {
        match remove_frame_callback {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.Choreographer_FrameCallback = match
              __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.Choreographer_FrameCallback::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                @AndroidView.Choreographer_FrameCallback::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  WatchFaceService_ChoreographerWrapper::from_jobject(__proxy)
}
