///|
/// Interface definition for a callback to be invoked when a drm session expiration update occurs
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnExpirationUpdateListener>
/// java: android.media.MediaDrm$OnExpirationUpdateListener
pub struct MediaDrm_OnExpirationUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnExpirationUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnExpirationUpdateListener with fn from_jobject(
  obj,
) {
  MediaDrm_OnExpirationUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnExpirationUpdateListener with fn static_class_name() {
  Some(b"android/media/MediaDrm$OnExpirationUpdateListener")
}

///|
pub impl Eq for MediaDrm_OnExpirationUpdateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_OnExpirationUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_OnExpirationUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_OnExpirationUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_OnExpirationUpdateListener with Eq::{equal, not_equal}

///|
pub extend MediaDrm_OnExpirationUpdateListener with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_OnExpirationUpdateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_OnExpirationUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaDrm_OnExpirationUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_OnExpirationUpdateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_OnExpirationUpdateListener {
  fn as_media_drm_on_expiration_update_listener(Self) -> MediaDrm_OnExpirationUpdateListener
}

///|
pub impl IsMediaDrm_OnExpirationUpdateListener for MediaDrm_OnExpirationUpdateListener with fn as_media_drm_on_expiration_update_listener(
  self,
) {
  self
}

///|
pub extend MediaDrm_OnExpirationUpdateListener with IsMediaDrm_OnExpirationUpdateListener::{
  as_media_drm_on_expiration_update_listener,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_OnExpirationUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_OnExpirationUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_drm_on_expiration_update_listener__on_expiration_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$OnExpirationUpdateListener", b"onExpirationUpdate", b"(Landroid/media/MediaDrm;[BJ)V",
  false,
)

///|
/// Called when a session expiration update occurs, to inform the app about the change in expiration time
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnExpirationUpdateListener#onExpirationUpdate(android.media.MediaDrm,%20byte[],%20long)>
pub fn[T : IsMediaDrm] MediaDrm_OnExpirationUpdateListener::on_expiration_update(
  self : MediaDrm_OnExpirationUpdateListener,
  md : T,
  session_id : @JniRuntime.JByteArray,
  expiration_time : Int64,
) -> Unit {
  let args = m_media_drm_on_expiration_update_listener__on_expiration_update.borrow_args(
    3,
  )
  let held0 = md.as_media_drm().as_jobject()
  args.set_obj(0, held0)
  let held1 = session_id.as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, expiration_time)
  m_media_drm_on_expiration_update_listener__on_expiration_update.invoke_void(
    self.0,
    args,
  )
  m_media_drm_on_expiration_update_listener__on_expiration_update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_OnExpirationUpdateListener::cast(
  obj : T,
) -> MediaDrm_OnExpirationUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaDrm$OnExpirationUpdateListener.onExpirationUpdate`.
pub fn MediaDrm_OnExpirationUpdateListener::implement(
  on_expiration_update : (MediaDrm, @JniRuntime.JByteArray, Int64) -> Unit raise?,
) -> MediaDrm_OnExpirationUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaDrm$OnExpirationUpdateListener"],
    (__sig, __args) => {
      if __sig == "onExpirationUpdate(Landroid/media/MediaDrm;[BJ)V" &&
        __args.length() >= 3 {
        let __a0 : MediaDrm = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaDrm::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaDrm::from_jobject(obj)
        }
        let __a1 : @JniRuntime.JByteArray = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
        }
        let __a2 = @JniRuntime.unbox_long(__args[2])
        on_expiration_update(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  MediaDrm_OnExpirationUpdateListener::from_jobject(__proxy)
}
