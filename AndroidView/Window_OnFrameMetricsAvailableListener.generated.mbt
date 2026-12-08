///|
/// Callback for clients that want frame timing information for each frame rendered by the Window.
/// Docs: <https://developer.android.com/reference/android/view/Window.OnFrameMetricsAvailableListener>
/// java: android.view.Window$OnFrameMetricsAvailableListener
pub struct Window_OnFrameMetricsAvailableListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Window_OnFrameMetricsAvailableListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Window_OnFrameMetricsAvailableListener with fn from_jobject(
  obj,
) {
  Window_OnFrameMetricsAvailableListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Window_OnFrameMetricsAvailableListener with fn static_class_name() {
  Some(b"android/view/Window$OnFrameMetricsAvailableListener")
}

///|
pub impl Eq for Window_OnFrameMetricsAvailableListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Window_OnFrameMetricsAvailableListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Window_OnFrameMetricsAvailableListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Window_OnFrameMetricsAvailableListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Window_OnFrameMetricsAvailableListener with Eq::{equal, not_equal}

///|
pub extend Window_OnFrameMetricsAvailableListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Window_OnFrameMetricsAvailableListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Window_OnFrameMetricsAvailableListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Window_OnFrameMetricsAvailableListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Window_OnFrameMetricsAvailableListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindow_OnFrameMetricsAvailableListener {
  fn as_window_on_frame_metrics_available_listener(Self) -> Window_OnFrameMetricsAvailableListener
}

///|
pub impl IsWindow_OnFrameMetricsAvailableListener for Window_OnFrameMetricsAvailableListener with fn as_window_on_frame_metrics_available_listener(
  self,
) {
  self
}

///|
pub extend Window_OnFrameMetricsAvailableListener with IsWindow_OnFrameMetricsAvailableListener::{
  as_window_on_frame_metrics_available_listener,
}

///|
pub impl @JavaLang.IsObject for Window_OnFrameMetricsAvailableListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Window_OnFrameMetricsAvailableListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_on_frame_metrics_available_listener__on_frame_metrics_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$OnFrameMetricsAvailableListener", b"onFrameMetricsAvailable",
  b"(Landroid/view/Window;Landroid/view/FrameMetrics;I)V", false,
)

///|
/// Called when information is available for the previously rendered frame.
/// Docs: <https://developer.android.com/reference/android/view/Window.OnFrameMetricsAvailableListener#onFrameMetricsAvailable(android.view.Window,%20android.view.FrameMetrics,%20int)>
pub fn[T0 : IsWindow, T1 : IsFrameMetrics] Window_OnFrameMetricsAvailableListener::on_frame_metrics_available(
  self : Window_OnFrameMetricsAvailableListener,
  window : T0,
  frame_metrics : T1,
  drop_count_since_last_invocation : Int32,
) -> Unit {
  let args = m_window_on_frame_metrics_available_listener__on_frame_metrics_available.borrow_args(
    3,
  )
  let held0 = window.as_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = frame_metrics.as_frame_metrics().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, drop_count_since_last_invocation)
  m_window_on_frame_metrics_available_listener__on_frame_metrics_available.invoke_void(
    self.0,
    args,
  )
  m_window_on_frame_metrics_available_listener__on_frame_metrics_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] Window_OnFrameMetricsAvailableListener::cast(
  obj : T,
) -> Window_OnFrameMetricsAvailableListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.Window$OnFrameMetricsAvailableListener.onFrameMetricsAvailable`.
pub fn Window_OnFrameMetricsAvailableListener::implement(
  on_frame_metrics_available : (Window?, FrameMetrics?, Int32) -> Unit raise?,
) -> Window_OnFrameMetricsAvailableListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/Window$OnFrameMetricsAvailableListener"],
    (__sig, __args) => {
      if __sig ==
        "onFrameMetricsAvailable(Landroid/view/Window;Landroid/view/FrameMetrics;I)V" &&
        __args.length() >= 3 {
        let __a0 : Window? = match __args[0] {
          None => None
          Some(obj) => Some(Window::from_jobject(obj))
        }
        let __a1 : FrameMetrics? = match __args[1] {
          None => None
          Some(obj) => Some(FrameMetrics::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_frame_metrics_available(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  Window_OnFrameMetricsAvailableListener::from_jobject(__proxy)
}
