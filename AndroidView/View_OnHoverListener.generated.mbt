///|
/// Interface definition for a callback to be invoked when a hover event is dispatched to this view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnHoverListener>
/// java: android.view.View$OnHoverListener
pub struct View_OnHoverListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnHoverListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnHoverListener with fn from_jobject(
  obj,
) {
  View_OnHoverListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnHoverListener with fn static_class_name() {
  Some(b"android/view/View$OnHoverListener")
}

///|
pub impl Eq for View_OnHoverListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnHoverListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnHoverListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnHoverListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnHoverListener with Eq::{equal, not_equal}

///|
pub extend View_OnHoverListener with Hash::{hash_combine, hash}

///|
pub extend View_OnHoverListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnHoverListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnHoverListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnHoverListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnHoverListener {
  fn as_view_on_hover_listener(Self) -> View_OnHoverListener
}

///|
pub impl IsView_OnHoverListener for View_OnHoverListener with fn as_view_on_hover_listener(
  self,
) {
  self
}

///|
pub extend View_OnHoverListener with IsView_OnHoverListener::{
  as_view_on_hover_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnHoverListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnHoverListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_hover_listener__on_hover : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnHoverListener", b"onHover", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when a hover event is dispatched to a view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnHoverListener#onHover(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : IsView, T1 : IsMotionEvent] View_OnHoverListener::on_hover(
  self : View_OnHoverListener,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_view_on_hover_listener__on_hover.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_hover_listener__on_hover.invoke_bool(self.0, args)
  m_view_on_hover_listener__on_hover.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnHoverListener::cast(
  obj : T,
) -> View_OnHoverListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnHoverListener.onHover`.
pub fn View_OnHoverListener::implement(
  on_hover : (View?, MotionEvent?) -> Bool raise?,
) -> View_OnHoverListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnHoverListener"],
    (__sig, __args) => {
      if __sig == "onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : MotionEvent? = match __args[1] {
          None => None
          Some(obj) => Some(MotionEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_hover(__a0, __a1)))
      } else {
        None
      }
    },
  )
  View_OnHoverListener::from_jobject(__proxy)
}
