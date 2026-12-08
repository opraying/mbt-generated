///|
/// Interface definition for a callback to be invoked when a captured pointer event is being dispatched this view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnCapturedPointerListener>
/// java: android.view.View$OnCapturedPointerListener
pub struct View_OnCapturedPointerListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnCapturedPointerListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnCapturedPointerListener with fn from_jobject(
  obj,
) {
  View_OnCapturedPointerListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnCapturedPointerListener with fn static_class_name() {
  Some(b"android/view/View$OnCapturedPointerListener")
}

///|
pub impl Eq for View_OnCapturedPointerListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnCapturedPointerListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnCapturedPointerListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnCapturedPointerListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnCapturedPointerListener with Eq::{equal, not_equal}

///|
pub extend View_OnCapturedPointerListener with Hash::{hash_combine, hash}

///|
pub extend View_OnCapturedPointerListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnCapturedPointerListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnCapturedPointerListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnCapturedPointerListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnCapturedPointerListener {
  fn as_view_on_captured_pointer_listener(Self) -> View_OnCapturedPointerListener
}

///|
pub impl IsView_OnCapturedPointerListener for View_OnCapturedPointerListener with fn as_view_on_captured_pointer_listener(
  self,
) {
  self
}

///|
pub extend View_OnCapturedPointerListener with IsView_OnCapturedPointerListener::{
  as_view_on_captured_pointer_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnCapturedPointerListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnCapturedPointerListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_captured_pointer_listener__on_captured_pointer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnCapturedPointerListener", b"onCapturedPointer", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when a captured pointer event is dispatched to a view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnCapturedPointerListener#onCapturedPointer(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : IsView, T1 : IsMotionEvent] View_OnCapturedPointerListener::on_captured_pointer(
  self : View_OnCapturedPointerListener,
  view : T0,
  event : T1,
) -> Bool {
  let args = m_view_on_captured_pointer_listener__on_captured_pointer.borrow_args(
    2,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_captured_pointer_listener__on_captured_pointer.invoke_bool(
    self.0,
    args,
  )
  m_view_on_captured_pointer_listener__on_captured_pointer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnCapturedPointerListener::cast(
  obj : T,
) -> View_OnCapturedPointerListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnCapturedPointerListener.onCapturedPointer`.
pub fn View_OnCapturedPointerListener::implement(
  on_captured_pointer : (View?, MotionEvent?) -> Bool raise?,
) -> View_OnCapturedPointerListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnCapturedPointerListener"],
    (__sig, __args) => {
      if __sig ==
        "onCapturedPointer(Landroid/view/View;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : MotionEvent? = match __args[1] {
          None => None
          Some(obj) => Some(MotionEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_captured_pointer(__a0, __a1)))
      } else {
        None
      }
    },
  )
  View_OnCapturedPointerListener::from_jobject(__proxy)
}
