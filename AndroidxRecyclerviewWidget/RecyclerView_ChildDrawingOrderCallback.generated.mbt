/// A callback interface that can be used to alter the drawing order of RecyclerView children.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ChildDrawingOrderCallback>
/// java: androidx.recyclerview.widget.RecyclerView$ChildDrawingOrderCallback
pub struct RecyclerView_ChildDrawingOrderCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerView_ChildDrawingOrderCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerView_ChildDrawingOrderCallback with from_jobject(obj) {
  RecyclerView_ChildDrawingOrderCallback(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerView_ChildDrawingOrderCallback with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback")
}

pub impl Eq for RecyclerView_ChildDrawingOrderCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerView_ChildDrawingOrderCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerView_ChildDrawingOrderCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerView_ChildDrawingOrderCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerView_ChildDrawingOrderCallback with Eq::{equal, not_equal}

pub extend RecyclerView_ChildDrawingOrderCallback with Hash::{hash_combine, hash}

pub extend RecyclerView_ChildDrawingOrderCallback with Show::{output, to_string}

pub impl @debug.Debug for RecyclerView_ChildDrawingOrderCallback with to_repr(self) {
  @debug.Repr::opaque_("RecyclerView_ChildDrawingOrderCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerView_ChildDrawingOrderCallback with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerView_ChildDrawingOrderCallback {
  as_recycler_view_child_drawing_order_callback(Self) -> RecyclerView_ChildDrawingOrderCallback
}

pub impl IsRecyclerView_ChildDrawingOrderCallback for RecyclerView_ChildDrawingOrderCallback with as_recycler_view_child_drawing_order_callback(self) {
  self
}

pub extend RecyclerView_ChildDrawingOrderCallback with IsRecyclerView_ChildDrawingOrderCallback::{as_recycler_view_child_drawing_order_callback}

pub impl @JavaLang.IsObject for RecyclerView_ChildDrawingOrderCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerView_ChildDrawingOrderCallback with @JavaLang.IsObject::{as_object}

let m_recycler_view_child_drawing_order_callback__on_get_child_drawing_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback", b"onGetChildDrawingOrder", b"(II)I", false)
/// Returns the index of the child to draw for this iteration.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ChildDrawingOrderCallback#onGetChildDrawingOrder(int,%20int)>
pub fn RecyclerView_ChildDrawingOrderCallback::on_get_child_drawing_order(self : RecyclerView_ChildDrawingOrderCallback, child_count : Int, i : Int) -> Int {
  let args = m_recycler_view_child_drawing_order_callback__on_get_child_drawing_order.borrow_args(2)
  args.set_i32(0, child_count)
  args.set_i32(1, i)
  let value = m_recycler_view_child_drawing_order_callback__on_get_child_drawing_order.invoke_i32(self.0, args)
  m_recycler_view_child_drawing_order_callback__on_get_child_drawing_order.release_args()
  value
}

pub fn[T : @JniRuntime.JavaObject] RecyclerView_ChildDrawingOrderCallback::cast(obj : T) -> RecyclerView_ChildDrawingOrderCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$ChildDrawingOrderCallback.onGetChildDrawingOrder`.
pub fn RecyclerView_ChildDrawingOrderCallback::implement(on_get_child_drawing_order : (Int, Int) -> Int raise?) -> RecyclerView_ChildDrawingOrderCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback"], (__sig, __args) => {
    if __sig == "onGetChildDrawingOrder(II)I" && __args.length() >= 2 {
      let __a0 = @JniRuntime.unbox_int(__args[0])
      let __a1 = @JniRuntime.unbox_int(__args[1])
      Some(@JniRuntime.box_int(on_get_child_drawing_order(__a0, __a1)))
    } else {
      None
    }
  })
  RecyclerView_ChildDrawingOrderCallback::from_jobject(__proxy)
}

