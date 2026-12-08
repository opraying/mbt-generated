///|
/// DragStartHelper is a utility class for implementing drag and drop support.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper>
/// java: androidx.core.view.DragStartHelper
pub struct DragStartHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DragStartHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DragStartHelper with fn from_jobject(obj) {
  DragStartHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for DragStartHelper with fn static_class_name() {
  Some(b"androidx/core/view/DragStartHelper")
}

///|
pub impl Eq for DragStartHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DragStartHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DragStartHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DragStartHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DragStartHelper with Eq::{equal, not_equal}

///|
pub extend DragStartHelper with Hash::{hash_combine, hash}

///|
pub extend DragStartHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for DragStartHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DragStartHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DragStartHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsDragStartHelper {
  fn as_drag_start_helper(Self) -> DragStartHelper
}

///|
pub impl IsDragStartHelper for DragStartHelper with fn as_drag_start_helper(
  self,
) {
  self
}

///|
pub extend DragStartHelper with IsDragStartHelper::{as_drag_start_helper}

///|
pub impl @JavaLang.IsObject for DragStartHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DragStartHelper with @JavaLang.IsObject::{as_object}

///|
let m_drag_start_helper__attach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper", b"attach", b"()V", false,
)

///|
/// Attach the helper to the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper#attach()>
pub fn DragStartHelper::attach(self : DragStartHelper) -> Unit {
  m_drag_start_helper__attach.invoke_void_0(self.0)
}

///|
let m_drag_start_helper__detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper", b"detach", b"()V", false,
)

///|
/// Detach the helper from the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper#detach()>
pub fn DragStartHelper::detach(self : DragStartHelper) -> Unit {
  m_drag_start_helper__detach.invoke_void_0(self.0)
}

///|
let m_drag_start_helper__get_touch_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper", b"getTouchPosition", b"(Landroid/graphics/Point;)V",
  false,
)

///|
/// Compute the position of the touch event that started the drag operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper#getTouchPosition(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] DragStartHelper::get_touch_position(
  self : DragStartHelper,
  point : T,
) -> Unit {
  m_drag_start_helper__get_touch_position.invoke_void_obj(
    self.0,
    point.as_point().as_jobject(),
  )
}

///|
let m_drag_start_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper", b"<init>", b"(Landroid/view/View;Landroidx/core/view/DragStartHelper$OnDragStartListener;)V",
  false,
)

///|
/// Create a DragStartHelper associated with the specified view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper#DragStartHelper(android.view.View,%20androidx.core.view.DragStartHelper.OnDragStartListener)>
pub fn[T0 : @AndroidView.IsView, T1 : IsDragStartHelper_OnDragStartListener] DragStartHelper::new(
  view : T0,
  listener : T1,
) -> DragStartHelper {
  let args = m_drag_start_helper__new.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_drag_start_helper_on_drag_start_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_drag_start_helper__new.invoke_new(args)
  m_drag_start_helper__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DragStartHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DragStartHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drag_start_helper__on_long_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper", b"onLongClick", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Handle a long click event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper#onLongClick(android.view.View)>
pub fn[T : @AndroidView.IsView] DragStartHelper::on_long_click(
  self : DragStartHelper,
  v : T,
) -> Bool {
  let value = m_drag_start_helper__on_long_click.invoke_bool_obj(
    self.0,
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_drag_start_helper__on_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragStartHelper", b"onTouch", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Handle a touch event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragStartHelper#onTouch(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsMotionEvent] DragStartHelper::on_touch(
  self : DragStartHelper,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_drag_start_helper__on_touch.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_drag_start_helper__on_touch.invoke_bool(self.0, args)
  m_drag_start_helper__on_touch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DragStartHelper::cast(
  obj : T,
) -> DragStartHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
