///|
/// Interface definition for a callback to be invoked when a drag start gesture is detected.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper.OnDragStartListener>
/// java: androidx.core.view.DragStartHelper$OnDragStartListener
pub struct DragStartHelper_OnDragStartListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DragStartHelper_OnDragStartListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DragStartHelper_OnDragStartListener with fn from_jobject(
  obj,
) {
  DragStartHelper_OnDragStartListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DragStartHelper_OnDragStartListener with fn static_class_name() {
  Some(b"androidx/core/view/DragStartHelper$OnDragStartListener")
}

///|
pub impl Eq for DragStartHelper_OnDragStartListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DragStartHelper_OnDragStartListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DragStartHelper_OnDragStartListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DragStartHelper_OnDragStartListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DragStartHelper_OnDragStartListener with Eq::{equal, not_equal}

///|
pub extend DragStartHelper_OnDragStartListener with Hash::{hash_combine, hash}

///|
pub extend DragStartHelper_OnDragStartListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DragStartHelper_OnDragStartListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DragStartHelper_OnDragStartListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DragStartHelper_OnDragStartListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDragStartHelper_OnDragStartListener {
  fn as_drag_start_helper_on_drag_start_listener(Self) -> DragStartHelper_OnDragStartListener
}

///|
pub impl IsDragStartHelper_OnDragStartListener for DragStartHelper_OnDragStartListener with fn as_drag_start_helper_on_drag_start_listener(
  self,
) {
  self
}

///|
pub extend DragStartHelper_OnDragStartListener with IsDragStartHelper_OnDragStartListener::{
  as_drag_start_helper_on_drag_start_listener,
}

///|
pub impl @JavaLang.IsObject for DragStartHelper_OnDragStartListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DragStartHelper_OnDragStartListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_drag_start_helper_on_drag_start_listener__on_drag_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper$OnDragStartListener", b"onDragStart", b"(Landroid/view/View;Landroidx/core/view/DragStartHelper;)Z",
  false,
)

///|
/// Called when a drag start gesture has been detected.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper.OnDragStartListener#onDragStart(android.view.View,%20androidx.core.view.DragStartHelper)>
pub fn[T0 : @AndroidView.IsView, T1 : IsDragStartHelper] DragStartHelper_OnDragStartListener::on_drag_start(
  self : DragStartHelper_OnDragStartListener,
  v : T0,
  helper : T1,
) -> Bool {
  let args = m_drag_start_helper_on_drag_start_listener__on_drag_start.borrow_args(
    2,
  )
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = helper.as_drag_start_helper().as_jobject()
  args.set_obj(1, held1)
  let value = m_drag_start_helper_on_drag_start_listener__on_drag_start.invoke_bool(
    self.0,
    args,
  )
  m_drag_start_helper_on_drag_start_listener__on_drag_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DragStartHelper_OnDragStartListener::cast(
  obj : T,
) -> DragStartHelper_OnDragStartListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.DragStartHelper$OnDragStartListener.onDragStart`.
pub fn DragStartHelper_OnDragStartListener::implement(
  on_drag_start : (@AndroidView.View?, DragStartHelper?) -> Bool raise?,
) -> DragStartHelper_OnDragStartListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/DragStartHelper$OnDragStartListener"],
    (__sig, __args) => {
      if __sig ==
        "onDragStart(Landroid/view/View;Landroidx/core/view/DragStartHelper;)Z" &&
        __args.length() >= 2 {
        let __a0 : @AndroidView.View? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a1 : DragStartHelper? = match __args[1] {
          None => None
          Some(obj) => Some(DragStartHelper::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_drag_start(__a0, __a1)))
      } else {
        None
      }
    },
  )
  DragStartHelper_OnDragStartListener::from_jobject(__proxy)
}
