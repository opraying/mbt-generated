///|
/// Interface definition for a callback to be invoked when a generic motion event is dispatched to this view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnGenericMotionListener>
/// java: android.view.View$OnGenericMotionListener
pub struct View_OnGenericMotionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnGenericMotionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnGenericMotionListener with fn from_jobject(
  obj,
) {
  View_OnGenericMotionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnGenericMotionListener with fn static_class_name() {
  Some(b"android/view/View$OnGenericMotionListener")
}

///|
pub impl Eq for View_OnGenericMotionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnGenericMotionListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnGenericMotionListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnGenericMotionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnGenericMotionListener with Eq::{equal, not_equal}

///|
pub extend View_OnGenericMotionListener with Hash::{hash_combine, hash}

///|
pub extend View_OnGenericMotionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnGenericMotionListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnGenericMotionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnGenericMotionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnGenericMotionListener {
  fn as_view_on_generic_motion_listener(Self) -> View_OnGenericMotionListener
}

///|
pub impl IsView_OnGenericMotionListener for View_OnGenericMotionListener with fn as_view_on_generic_motion_listener(
  self,
) {
  self
}

///|
pub extend View_OnGenericMotionListener with IsView_OnGenericMotionListener::{
  as_view_on_generic_motion_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnGenericMotionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnGenericMotionListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_generic_motion_listener__on_generic_motion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnGenericMotionListener", b"onGenericMotion", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when a generic motion event is dispatched to a view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnGenericMotionListener#onGenericMotion(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : IsView, T1 : IsMotionEvent] View_OnGenericMotionListener::on_generic_motion(
  self : View_OnGenericMotionListener,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_view_on_generic_motion_listener__on_generic_motion.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_generic_motion_listener__on_generic_motion.invoke_bool(
    self.0,
    args,
  )
  m_view_on_generic_motion_listener__on_generic_motion.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnGenericMotionListener::cast(
  obj : T,
) -> View_OnGenericMotionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnGenericMotionListener.onGenericMotion`.
pub fn View_OnGenericMotionListener::implement(
  on_generic_motion : (View?, MotionEvent?) -> Bool raise?,
) -> View_OnGenericMotionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnGenericMotionListener"],
    (__sig, __args) => {
      if __sig ==
        "onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : MotionEvent? = match __args[1] {
          None => None
          Some(obj) => Some(MotionEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_generic_motion(__a0, __a1)))
      } else {
        None
      }
    },
  )
  View_OnGenericMotionListener::from_jobject(__proxy)
}
