///|
/// Interface definition for a callback to be invoked when the keys in a drm session change states.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnKeyStatusChangeListener>
/// java: android.media.MediaDrm$OnKeyStatusChangeListener
pub struct MediaDrm_OnKeyStatusChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnKeyStatusChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnKeyStatusChangeListener with fn from_jobject(
  obj,
) {
  MediaDrm_OnKeyStatusChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnKeyStatusChangeListener with fn static_class_name() {
  Some(b"android/media/MediaDrm$OnKeyStatusChangeListener")
}

///|
pub impl Eq for MediaDrm_OnKeyStatusChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_OnKeyStatusChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_OnKeyStatusChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with Eq::{equal, not_equal}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_OnKeyStatusChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaDrm_OnKeyStatusChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_OnKeyStatusChangeListener {
  fn as_media_drm_on_key_status_change_listener(Self) -> MediaDrm_OnKeyStatusChangeListener
}

///|
pub impl IsMediaDrm_OnKeyStatusChangeListener for MediaDrm_OnKeyStatusChangeListener with fn as_media_drm_on_key_status_change_listener(
  self,
) {
  self
}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with IsMediaDrm_OnKeyStatusChangeListener::{
  as_media_drm_on_key_status_change_listener,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_OnKeyStatusChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_OnKeyStatusChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_drm_on_key_status_change_listener__on_key_status_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$OnKeyStatusChangeListener", b"onKeyStatusChange", b"(Landroid/media/MediaDrm;[BLjava/util/List;Z)V",
  false,
)

///|
/// Called when the keys in a session change status, such as when the license is renewed or expires.
/// signature: (Landroid/media/MediaDrm;[BLjava/util/List<Landroid/media/MediaDrm$KeyStatus;>;Z)V
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnKeyStatusChangeListener#onKeyStatusChange(android.media.MediaDrm,%20byte[],%20java.util.List,%20boolean)>
pub fn[T0 : IsMediaDrm, T2 : @JavaUtil.IsList] MediaDrm_OnKeyStatusChangeListener::on_key_status_change(
  self : MediaDrm_OnKeyStatusChangeListener,
  md : T0,
  session_id : @JniRuntime.JByteArray,
  key_information : T2,
  has_new_usable_key : Bool,
) -> Unit {
  let args = m_media_drm_on_key_status_change_listener__on_key_status_change.borrow_args(
    4,
  )
  let held0 = md.as_media_drm().as_jobject()
  args.set_obj(0, held0)
  let held1 = session_id.as_jobject()
  args.set_obj(1, held1)
  let held2 = key_information.as_list().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, has_new_usable_key)
  m_media_drm_on_key_status_change_listener__on_key_status_change.invoke_void(
    self.0,
    args,
  )
  m_media_drm_on_key_status_change_listener__on_key_status_change.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_OnKeyStatusChangeListener::cast(
  obj : T,
) -> MediaDrm_OnKeyStatusChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaDrm$OnKeyStatusChangeListener.onKeyStatusChange`.
pub fn MediaDrm_OnKeyStatusChangeListener::implement(
  on_key_status_change : (
    MediaDrm,
    @JniRuntime.JByteArray,
    @JavaUtil.List[@JniRuntime.JObject],
    Bool,
  ) -> Unit raise?,
) -> MediaDrm_OnKeyStatusChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaDrm$OnKeyStatusChangeListener"],
    (__sig, __args) => {
      if __sig ==
        "onKeyStatusChange(Landroid/media/MediaDrm;[BLjava/util/List;Z)V" &&
        __args.length() >= 4 {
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
        let __a2 : @JavaUtil.List[@JniRuntime.JObject] = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        let __a3 = @JniRuntime.unbox_bool(__args[3])
        on_key_status_change(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  MediaDrm_OnKeyStatusChangeListener::from_jobject(__proxy)
}
