///|
/// Interface definition for a listener that's invoked when a drag event is dispatched to this view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnDragListener>
/// java: android.view.View$OnDragListener
pub struct View_OnDragListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnDragListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnDragListener with fn from_jobject(
  obj,
) {
  View_OnDragListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnDragListener with fn static_class_name() {
  Some(b"android/view/View$OnDragListener")
}

///|
pub impl Eq for View_OnDragListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnDragListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnDragListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnDragListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnDragListener with Eq::{equal, not_equal}

///|
pub extend View_OnDragListener with Hash::{hash_combine, hash}

///|
pub extend View_OnDragListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnDragListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnDragListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnDragListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnDragListener {
  fn as_view_on_drag_listener(Self) -> View_OnDragListener
}

///|
pub impl IsView_OnDragListener for View_OnDragListener with fn as_view_on_drag_listener(
  self,
) {
  self
}

///|
pub extend View_OnDragListener with IsView_OnDragListener::{
  as_view_on_drag_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnDragListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnDragListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_drag_listener__on_drag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnDragListener", b"onDrag", b"(Landroid/view/View;Landroid/view/DragEvent;)Z",
  false,
)

///|
/// Called when a drag event is dispatched to a view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnDragListener#onDrag(android.view.View,%20android.view.DragEvent)>
pub fn[T0 : IsView, T1 : IsDragEvent] View_OnDragListener::on_drag(
  self : View_OnDragListener,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_view_on_drag_listener__on_drag.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_drag_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_drag_listener__on_drag.invoke_bool(self.0, args)
  m_view_on_drag_listener__on_drag.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnDragListener::cast(
  obj : T,
) -> View_OnDragListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnDragListener.onDrag`.
pub fn View_OnDragListener::implement(
  on_drag : (View?, DragEvent?) -> Bool raise?,
) -> View_OnDragListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnDragListener"],
    (__sig, __args) => {
      if __sig == "onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : DragEvent? = match __args[1] {
          None => None
          Some(obj) => Some(DragEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_drag(__a0, __a1)))
      } else {
        None
      }
    },
  )
  View_OnDragListener::from_jobject(__proxy)
}
