///|
/// A callback that notifies when the chronometer has incremented on its own.
/// Docs: <https://developer.android.com/reference/android/widget/Chronometer.OnChronometerTickListener>
/// java: android.widget.Chronometer$OnChronometerTickListener
pub struct Chronometer_OnChronometerTickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Chronometer_OnChronometerTickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Chronometer_OnChronometerTickListener with fn from_jobject(
  obj,
) {
  Chronometer_OnChronometerTickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Chronometer_OnChronometerTickListener with fn static_class_name() {
  Some(b"android/widget/Chronometer$OnChronometerTickListener")
}

///|
pub impl Eq for Chronometer_OnChronometerTickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Chronometer_OnChronometerTickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Chronometer_OnChronometerTickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Chronometer_OnChronometerTickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Chronometer_OnChronometerTickListener with Eq::{equal, not_equal}

///|
pub extend Chronometer_OnChronometerTickListener with Hash::{hash_combine, hash}

///|
pub extend Chronometer_OnChronometerTickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Chronometer_OnChronometerTickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Chronometer_OnChronometerTickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Chronometer_OnChronometerTickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsChronometer_OnChronometerTickListener {
  fn as_chronometer_on_chronometer_tick_listener(Self) -> Chronometer_OnChronometerTickListener
}

///|
pub impl IsChronometer_OnChronometerTickListener for Chronometer_OnChronometerTickListener with fn as_chronometer_on_chronometer_tick_listener(
  self,
) {
  self
}

///|
pub extend Chronometer_OnChronometerTickListener with IsChronometer_OnChronometerTickListener::{
  as_chronometer_on_chronometer_tick_listener,
}

///|
pub impl @JavaLang.IsObject for Chronometer_OnChronometerTickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Chronometer_OnChronometerTickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_chronometer_on_chronometer_tick_listener__on_chronometer_tick : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Chronometer$OnChronometerTickListener", b"onChronometerTick",
  b"(Landroid/widget/Chronometer;)V", false,
)

///|
/// Notification that the chronometer has changed.
/// Docs: <https://developer.android.com/reference/android/widget/Chronometer.OnChronometerTickListener#onChronometerTick(android.widget.Chronometer)>
pub fn[T : IsChronometer] Chronometer_OnChronometerTickListener::on_chronometer_tick(
  self : Chronometer_OnChronometerTickListener,
  chronometer : T,
) -> Unit {
  m_chronometer_on_chronometer_tick_listener__on_chronometer_tick.invoke_void_obj(
    self.0,
    chronometer.as_chronometer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Chronometer_OnChronometerTickListener::cast(
  obj : T,
) -> Chronometer_OnChronometerTickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.Chronometer$OnChronometerTickListener.onChronometerTick`.
pub fn Chronometer_OnChronometerTickListener::implement(
  on_chronometer_tick : (Chronometer?) -> Unit raise?,
) -> Chronometer_OnChronometerTickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/Chronometer$OnChronometerTickListener"],
    (__sig, __args) => {
      if __sig == "onChronometerTick(Landroid/widget/Chronometer;)V" &&
        __args.length() >= 1 {
        let __a0 : Chronometer? = match __args[0] {
          None => None
          Some(obj) => Some(Chronometer::from_jobject(obj))
        }
        on_chronometer_tick(__a0)
        None
      } else {
        None
      }
    },
  )
  Chronometer_OnChronometerTickListener::from_jobject(__proxy)
}
