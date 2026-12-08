///|
/// Interface definition for a callback to be invoked when a touch event is dispatched to this view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnTouchListener>
/// java: android.view.View$OnTouchListener
pub struct View_OnTouchListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnTouchListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnTouchListener with fn from_jobject(
  obj,
) {
  View_OnTouchListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnTouchListener with fn static_class_name() {
  Some(b"android/view/View$OnTouchListener")
}

///|
pub impl Eq for View_OnTouchListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnTouchListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnTouchListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnTouchListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnTouchListener with Eq::{equal, not_equal}

///|
pub extend View_OnTouchListener with Hash::{hash_combine, hash}

///|
pub extend View_OnTouchListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnTouchListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnTouchListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnTouchListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnTouchListener {
  fn as_view_on_touch_listener(Self) -> View_OnTouchListener
}

///|
pub impl IsView_OnTouchListener for View_OnTouchListener with fn as_view_on_touch_listener(
  self,
) {
  self
}

///|
pub extend View_OnTouchListener with IsView_OnTouchListener::{
  as_view_on_touch_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnTouchListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnTouchListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_touch_listener__on_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnTouchListener", b"onTouch", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when a touch event is dispatched to a view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnTouchListener#onTouch(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : IsView, T1 : IsMotionEvent] View_OnTouchListener::on_touch(
  self : View_OnTouchListener,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_view_on_touch_listener__on_touch.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_touch_listener__on_touch.invoke_bool(self.0, args)
  m_view_on_touch_listener__on_touch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnTouchListener::cast(
  obj : T,
) -> View_OnTouchListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnTouchListener.onTouch`.
pub fn View_OnTouchListener::implement(
  on_touch : (View?, MotionEvent?) -> Bool raise?,
) -> View_OnTouchListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnTouchListener"],
    (__sig, __args) => {
      if __sig == "onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : MotionEvent? = match __args[1] {
          None => None
          Some(obj) => Some(MotionEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_touch(__a0, __a1)))
      } else {
        None
      }
    },
  )
  View_OnTouchListener::from_jobject(__proxy)
}
