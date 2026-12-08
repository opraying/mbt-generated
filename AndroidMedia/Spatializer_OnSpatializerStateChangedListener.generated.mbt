///|
/// An interface to be notified of changes to the state of the spatializer effect.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer.OnSpatializerStateChangedListener>
/// java: android.media.Spatializer$OnSpatializerStateChangedListener
pub struct Spatializer_OnSpatializerStateChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spatializer_OnSpatializerStateChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spatializer_OnSpatializerStateChangedListener with fn from_jobject(
  obj,
) {
  Spatializer_OnSpatializerStateChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spatializer_OnSpatializerStateChangedListener with fn static_class_name() {
  Some(b"android/media/Spatializer$OnSpatializerStateChangedListener")
}

///|
pub impl Eq for Spatializer_OnSpatializerStateChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Spatializer_OnSpatializerStateChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spatializer_OnSpatializerStateChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for Spatializer_OnSpatializerStateChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Spatializer_OnSpatializerStateChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSpatializer_OnSpatializerStateChangedListener {
  fn as_spatializer_on_spatializer_state_changed_listener(Self) -> Spatializer_OnSpatializerStateChangedListener
}

///|
pub impl IsSpatializer_OnSpatializerStateChangedListener for Spatializer_OnSpatializerStateChangedListener with fn as_spatializer_on_spatializer_state_changed_listener(
  self,
) {
  self
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with IsSpatializer_OnSpatializerStateChangedListener::{
  as_spatializer_on_spatializer_state_changed_listener,
}

///|
pub impl @JavaLang.IsObject for Spatializer_OnSpatializerStateChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spatializer_OnSpatializerStateChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_spatializer_on_spatializer_state_changed_listener__on_spatializer_available_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Spatializer$OnSpatializerStateChangedListener", b"onSpatializerAvailableChanged",
  b"(Landroid/media/Spatializer;Z)V", false,
)

///|
/// Called when the availability of the spatializer effect changes
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer.OnSpatializerStateChangedListener#onSpatializerAvailableChanged(android.media.Spatializer,%20boolean)>
pub fn[T : IsSpatializer] Spatializer_OnSpatializerStateChangedListener::on_spatializer_available_changed(
  self : Spatializer_OnSpatializerStateChangedListener,
  spat : T,
  available : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let args = m_spatializer_on_spatializer_state_changed_listener__on_spatializer_available_changed.borrow_args(
    2,
  )
  let held0 = spat.as_spatializer().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, available)
  m_spatializer_on_spatializer_state_changed_listener__on_spatializer_available_changed.invoke_void(
    self.0,
    args,
  )
  m_spatializer_on_spatializer_state_changed_listener__on_spatializer_available_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn Spatializer_OnSpatializerStateChangedListener::on_spatializer_available_changed_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_spatializer_on_spatializer_state_changed_listener__on_spatializer_enabled_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Spatializer$OnSpatializerStateChangedListener", b"onSpatializerEnabledChanged",
  b"(Landroid/media/Spatializer;Z)V", false,
)

///|
/// Called when the enabled state of the spatializer effect changes
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer.OnSpatializerStateChangedListener#onSpatializerEnabledChanged(android.media.Spatializer,%20boolean)>
pub fn[T : IsSpatializer] Spatializer_OnSpatializerStateChangedListener::on_spatializer_enabled_changed(
  self : Spatializer_OnSpatializerStateChangedListener,
  spat : T,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let args = m_spatializer_on_spatializer_state_changed_listener__on_spatializer_enabled_changed.borrow_args(
    2,
  )
  let held0 = spat.as_spatializer().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_spatializer_on_spatializer_state_changed_listener__on_spatializer_enabled_changed.invoke_void(
    self.0,
    args,
  )
  m_spatializer_on_spatializer_state_changed_listener__on_spatializer_enabled_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn Spatializer_OnSpatializerStateChangedListener::on_spatializer_enabled_changed_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
pub fn[T : @JniRuntime.JavaObject] Spatializer_OnSpatializerStateChangedListener::cast(
  obj : T,
) -> Spatializer_OnSpatializerStateChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.Spatializer$OnSpatializerStateChangedListener`.
pub fn Spatializer_OnSpatializerStateChangedListener::implement(
  on_spatializer_enabled_changed? : (Spatializer, Bool) -> Unit raise?,
  on_spatializer_available_changed? : (Spatializer, Bool) -> Unit raise?,
) -> Spatializer_OnSpatializerStateChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/Spatializer$OnSpatializerStateChangedListener"],
    (__sig, __args) => {
      if __sig == "onSpatializerEnabledChanged(Landroid/media/Spatializer;Z)V" &&
        __args.length() >= 2 {
        match on_spatializer_enabled_changed {
          None => None
          Some(__cb) => {
            let __a0 : Spatializer = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Spatializer::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Spatializer::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_bool(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onSpatializerAvailableChanged(Landroid/media/Spatializer;Z)V" &&
        __args.length() >= 2 {
        match on_spatializer_available_changed {
          None => None
          Some(__cb) => {
            let __a0 : Spatializer = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Spatializer::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Spatializer::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_bool(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  Spatializer_OnSpatializerStateChangedListener::from_jobject(__proxy)
}
