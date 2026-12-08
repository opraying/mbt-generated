///|
/// Interface to be notified of changes to the availability of a head tracker on the audio device to be used by the spatializer effect.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer.OnHeadTrackerAvailableListener>
/// java: android.media.Spatializer$OnHeadTrackerAvailableListener
pub struct Spatializer_OnHeadTrackerAvailableListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spatializer_OnHeadTrackerAvailableListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spatializer_OnHeadTrackerAvailableListener with fn from_jobject(
  obj,
) {
  Spatializer_OnHeadTrackerAvailableListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spatializer_OnHeadTrackerAvailableListener with fn static_class_name() {
  Some(b"android/media/Spatializer$OnHeadTrackerAvailableListener")
}

///|
pub impl Eq for Spatializer_OnHeadTrackerAvailableListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Spatializer_OnHeadTrackerAvailableListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spatializer_OnHeadTrackerAvailableListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for Spatializer_OnHeadTrackerAvailableListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Spatializer_OnHeadTrackerAvailableListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSpatializer_OnHeadTrackerAvailableListener {
  fn as_spatializer_on_head_tracker_available_listener(Self) -> Spatializer_OnHeadTrackerAvailableListener
}

///|
pub impl IsSpatializer_OnHeadTrackerAvailableListener for Spatializer_OnHeadTrackerAvailableListener with fn as_spatializer_on_head_tracker_available_listener(
  self,
) {
  self
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with IsSpatializer_OnHeadTrackerAvailableListener::{
  as_spatializer_on_head_tracker_available_listener,
}

///|
pub impl @JavaLang.IsObject for Spatializer_OnHeadTrackerAvailableListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spatializer_OnHeadTrackerAvailableListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_spatializer_on_head_tracker_available_listener__on_head_tracker_available_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Spatializer$OnHeadTrackerAvailableListener", b"onHeadTrackerAvailableChanged",
  b"(Landroid/media/Spatializer;Z)V", false,
)

///|
/// Called when the availability of the head tracker changed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer.OnHeadTrackerAvailableListener#onHeadTrackerAvailableChanged(android.media.Spatializer,%20boolean)>
pub fn[T : IsSpatializer] Spatializer_OnHeadTrackerAvailableListener::on_head_tracker_available_changed(
  self : Spatializer_OnHeadTrackerAvailableListener,
  spatializer : T,
  available : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_spatializer_on_head_tracker_available_listener__on_head_tracker_available_changed.borrow_args(
    2,
  )
  let held0 = spatializer.as_spatializer().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, available)
  m_spatializer_on_head_tracker_available_listener__on_head_tracker_available_changed.invoke_void(
    self.0,
    args,
  )
  m_spatializer_on_head_tracker_available_listener__on_head_tracker_available_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn Spatializer_OnHeadTrackerAvailableListener::on_head_tracker_available_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Spatializer_OnHeadTrackerAvailableListener::cast(
  obj : T,
) -> Spatializer_OnHeadTrackerAvailableListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.Spatializer$OnHeadTrackerAvailableListener.onHeadTrackerAvailableChanged`.
pub fn Spatializer_OnHeadTrackerAvailableListener::implement(
  on_head_tracker_available_changed : (Spatializer, Bool) -> Unit raise?,
) -> Spatializer_OnHeadTrackerAvailableListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/Spatializer$OnHeadTrackerAvailableListener"],
    (__sig, __args) => {
      if __sig == "onHeadTrackerAvailableChanged(Landroid/media/Spatializer;Z)V" &&
        __args.length() >= 2 {
        let __a0 : Spatializer = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Spatializer::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Spatializer::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        on_head_tracker_available_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  Spatializer_OnHeadTrackerAvailableListener::from_jobject(__proxy)
}
