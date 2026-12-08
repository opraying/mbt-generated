///|
/// An interface registered by the caller to `#setEventListener` to receives scheme-specific notifications from a MediaCas instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.EventListener>
/// java: android.media.MediaCas$EventListener
pub struct MediaCas_EventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCas_EventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCas_EventListener with fn from_jobject(
  obj,
) {
  MediaCas_EventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCas_EventListener with fn static_class_name() {
  Some(b"android/media/MediaCas$EventListener")
}

///|
pub impl Eq for MediaCas_EventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCas_EventListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCas_EventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCas_EventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCas_EventListener with Eq::{equal, not_equal}

///|
pub extend MediaCas_EventListener with Hash::{hash_combine, hash}

///|
pub extend MediaCas_EventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCas_EventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCas_EventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCas_EventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCas_EventListener {
  fn as_media_cas_event_listener(Self) -> MediaCas_EventListener
}

///|
pub impl IsMediaCas_EventListener for MediaCas_EventListener with fn as_media_cas_event_listener(
  self,
) {
  self
}

///|
pub extend MediaCas_EventListener with IsMediaCas_EventListener::{
  as_media_cas_event_listener,
}

///|
pub impl @JavaLang.IsObject for MediaCas_EventListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCas_EventListener with @JavaLang.IsObject::{as_object}

///|
let m_media_cas_event_listener__on_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$EventListener", b"onEvent", b"(Landroid/media/MediaCas;II[B)V",
  false,
)

///|
/// Notify the listener of a scheme-specific event from the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.EventListener#onEvent(android.media.MediaCas,%20int,%20int,%20byte[])>
pub fn[T : IsMediaCas] MediaCas_EventListener::on_event(
  self : MediaCas_EventListener,
  media_cas : T,
  event : Int32,
  arg : Int32,
  data : @JniRuntime.JByteArray?,
) -> Unit {
  let args = m_media_cas_event_listener__on_event.borrow_args(4)
  let held0 = media_cas.as_media_cas().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, event)
  args.set_i32(2, arg)
  let held3 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  m_media_cas_event_listener__on_event.invoke_void(self.0, args)
  m_media_cas_event_listener__on_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_media_cas_event_listener__on_plugin_status_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$EventListener", b"onPluginStatusUpdate", b"(Landroid/media/MediaCas;II)V",
  false,
)

///|
/// Notify the listener that the cas plugin status is updated.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.EventListener#onPluginStatusUpdate(android.media.MediaCas,%20int,%20int)>
pub fn[T : IsMediaCas] MediaCas_EventListener::on_plugin_status_update(
  self : MediaCas_EventListener,
  media_cas : T,
  status : Int32,
  arg : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_cas_event_listener__on_plugin_status_update.invoke_void_obj_i32_i32(
    self.0,
    media_cas.as_media_cas().as_jobject(),
    status,
    arg,
  )
}

///|
pub fn MediaCas_EventListener::on_plugin_status_update_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_cas_event_listener__on_resource_lost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$EventListener", b"onResourceLost", b"(Landroid/media/MediaCas;)V",
  false,
)

///|
/// Notify the listener that the session resources was lost.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.EventListener#onResourceLost(android.media.MediaCas)>
pub fn[T : IsMediaCas] MediaCas_EventListener::on_resource_lost(
  self : MediaCas_EventListener,
  media_cas : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_cas_event_listener__on_resource_lost.invoke_void_obj(
    self.0,
    media_cas.as_media_cas().as_jobject(),
  )
}

///|
pub fn MediaCas_EventListener::on_resource_lost_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_cas_event_listener__on_session_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$EventListener", b"onSessionEvent", b"(Landroid/media/MediaCas;Landroid/media/MediaCas$Session;II[B)V",
  false,
)

///|
/// Notify the listener of a scheme-specific session event from CA system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.EventListener#onSessionEvent(android.media.MediaCas,%20android.media.MediaCas.Session,%20int,%20int,%20byte[])>
pub fn[T0 : IsMediaCas, T1 : IsMediaCas_Session] MediaCas_EventListener::on_session_event(
  self : MediaCas_EventListener,
  media_cas : T0,
  session : T1,
  event : Int32,
  arg : Int32,
  data : @JniRuntime.JByteArray?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_cas_event_listener__on_session_event.borrow_args(5)
  let held0 = media_cas.as_media_cas().as_jobject()
  args.set_obj(0, held0)
  let held1 = session.as_media_cas_session().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, event)
  args.set_i32(3, arg)
  let held4 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  m_media_cas_event_listener__on_session_event.invoke_void(self.0, args)
  m_media_cas_event_listener__on_session_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn MediaCas_EventListener::on_session_event_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCas_EventListener::cast(
  obj : T,
) -> MediaCas_EventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaCas$EventListener.onEvent`.
pub fn MediaCas_EventListener::implement(
  on_event : (MediaCas, Int32, Int32, @JniRuntime.JByteArray?) -> Unit raise?,
) -> MediaCas_EventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaCas$EventListener"],
    (__sig, __args) => {
      if __sig == "onEvent(Landroid/media/MediaCas;II[B)V" &&
        __args.length() >= 4 {
        let __a0 : MediaCas = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaCas::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaCas::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 : @JniRuntime.JByteArray? = match __args[3] {
          None => None
          Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
        }
        on_event(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  MediaCas_EventListener::from_jobject(__proxy)
}
