///|
/// Interface definition for a callback to be invoked when a drm event occurs
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnEventListener>
/// java: android.media.MediaDrm$OnEventListener
pub struct MediaDrm_OnEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnEventListener with fn from_jobject(
  obj,
) {
  MediaDrm_OnEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnEventListener with fn static_class_name() {
  Some(b"android/media/MediaDrm$OnEventListener")
}

///|
pub impl Eq for MediaDrm_OnEventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_OnEventListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_OnEventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_OnEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_OnEventListener with Eq::{equal, not_equal}

///|
pub extend MediaDrm_OnEventListener with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_OnEventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_OnEventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_OnEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_OnEventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_OnEventListener {
  fn as_media_drm_on_event_listener(Self) -> MediaDrm_OnEventListener
}

///|
pub impl IsMediaDrm_OnEventListener for MediaDrm_OnEventListener with fn as_media_drm_on_event_listener(
  self,
) {
  self
}

///|
pub extend MediaDrm_OnEventListener with IsMediaDrm_OnEventListener::{
  as_media_drm_on_event_listener,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_OnEventListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_OnEventListener with @JavaLang.IsObject::{as_object}

///|
let m_media_drm_on_event_listener__on_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$OnEventListener", b"onEvent", b"(Landroid/media/MediaDrm;[BII[B)V",
  false,
)

///|
/// Called when an event occurs that requires the app to be notified
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnEventListener#onEvent(android.media.MediaDrm,%20byte[],%20int,%20int,%20byte[])>
pub fn[T : IsMediaDrm] MediaDrm_OnEventListener::on_event(
  self : MediaDrm_OnEventListener,
  md : T,
  session_id : @JniRuntime.JByteArray?,
  event : Int32,
  extra : Int32,
  data : @JniRuntime.JByteArray?,
) -> Unit {
  let args = m_media_drm_on_event_listener__on_event.borrow_args(5)
  let held0 = md.as_media_drm().as_jobject()
  args.set_obj(0, held0)
  let held1 = match session_id {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, event)
  args.set_i32(3, extra)
  let held4 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  m_media_drm_on_event_listener__on_event.invoke_void(self.0, args)
  m_media_drm_on_event_listener__on_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_OnEventListener::cast(
  obj : T,
) -> MediaDrm_OnEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaDrm$OnEventListener.onEvent`.
pub fn MediaDrm_OnEventListener::implement(
  on_event : (
    MediaDrm,
    @JniRuntime.JByteArray?,
    Int32,
    Int32,
    @JniRuntime.JByteArray?,
  ) -> Unit raise?,
) -> MediaDrm_OnEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaDrm$OnEventListener"],
    (__sig, __args) => {
      if __sig == "onEvent(Landroid/media/MediaDrm;[BII[B)V" &&
        __args.length() >= 5 {
        let __a0 : MediaDrm = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaDrm::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaDrm::from_jobject(obj)
        }
        let __a1 : @JniRuntime.JByteArray? = match __args[1] {
          None => None
          Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        let __a4 : @JniRuntime.JByteArray? = match __args[4] {
          None => None
          Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
        }
        on_event(__a0, __a1, __a2, __a3, __a4)
        None
      } else {
        None
      }
    },
  )
  MediaDrm_OnEventListener::from_jobject(__proxy)
}
