///|
/// Interface to implement for listening to OnTimerFinishedListener#onTimerFinished(CircularProgressLayout)} event.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/CircularProgressLayout.OnTimerFinishedListener>
/// java: androidx.wear.widget.CircularProgressLayout$OnTimerFinishedListener
pub struct CircularProgressLayout_OnTimerFinishedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CircularProgressLayout_OnTimerFinishedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CircularProgressLayout_OnTimerFinishedListener with fn from_jobject(
  obj,
) {
  CircularProgressLayout_OnTimerFinishedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for CircularProgressLayout_OnTimerFinishedListener with fn static_class_name() {
  Some(b"androidx/wear/widget/CircularProgressLayout$OnTimerFinishedListener")
}

///|
pub impl Eq for CircularProgressLayout_OnTimerFinishedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CircularProgressLayout_OnTimerFinishedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CircularProgressLayout_OnTimerFinishedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CircularProgressLayout_OnTimerFinishedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CircularProgressLayout_OnTimerFinishedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCircularProgressLayout_OnTimerFinishedListener {
  fn as_circular_progress_layout_on_timer_finished_listener(Self) -> CircularProgressLayout_OnTimerFinishedListener
}

///|
pub impl IsCircularProgressLayout_OnTimerFinishedListener for CircularProgressLayout_OnTimerFinishedListener with fn as_circular_progress_layout_on_timer_finished_listener(
  self,
) {
  self
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with IsCircularProgressLayout_OnTimerFinishedListener::{
  as_circular_progress_layout_on_timer_finished_listener,
}

///|
pub impl @JavaLang.IsObject for CircularProgressLayout_OnTimerFinishedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CircularProgressLayout_OnTimerFinishedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_circular_progress_layout_on_timer_finished_listener__on_timer_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/CircularProgressLayout$OnTimerFinishedListener", b"onTimerFinished",
  b"(Landroidx/wear/widget/CircularProgressLayout;)V", false,
)

///|
/// Called when the timer started by `#startTimer()` method finishes.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/CircularProgressLayout.OnTimerFinishedListener#onTimerFinished(androidx.wear.widget.CircularProgressLayout)>
pub fn[T : IsCircularProgressLayout] CircularProgressLayout_OnTimerFinishedListener::on_timer_finished(
  self : CircularProgressLayout_OnTimerFinishedListener,
  layout : T,
) -> Unit {
  m_circular_progress_layout_on_timer_finished_listener__on_timer_finished.invoke_void_obj(
    self.0,
    layout.as_circular_progress_layout().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CircularProgressLayout_OnTimerFinishedListener::cast(
  obj : T,
) -> CircularProgressLayout_OnTimerFinishedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.CircularProgressLayout$OnTimerFinishedListener.onTimerFinished`.
pub fn CircularProgressLayout_OnTimerFinishedListener::implement(
  on_timer_finished : (CircularProgressLayout?) -> Unit raise?,
) -> CircularProgressLayout_OnTimerFinishedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/CircularProgressLayout$OnTimerFinishedListener"],
    (__sig, __args) => {
      if __sig ==
        "onTimerFinished(Landroidx/wear/widget/CircularProgressLayout;)V" &&
        __args.length() >= 1 {
        let __a0 : CircularProgressLayout? = match __args[0] {
          None => None
          Some(obj) => Some(CircularProgressLayout::from_jobject(obj))
        }
        on_timer_finished(__a0)
        None
      } else {
        None
      }
    },
  )
  CircularProgressLayout_OnTimerFinishedListener::from_jobject(__proxy)
}
