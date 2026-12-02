/// Listener provided in `androidx.fragment.app.FragmentActivity#setEnterSharedElementCallback(SharedElementCallback)` and `androidx.fragment.app.FragmentActivity#setExitSharedElementCallback(SharedElementCallback)` to
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback>
/// java: androidx.core.app.SharedElementCallback
pub struct SharedElementCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SharedElementCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SharedElementCallback with from_jobject(obj) {
  SharedElementCallback(obj)
}

pub impl @JniRuntime.JavaObject for SharedElementCallback with static_class_name() {
  Some(b"androidx/core/app/SharedElementCallback")
}

pub impl Eq for SharedElementCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SharedElementCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SharedElementCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SharedElementCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SharedElementCallback with Eq::{equal, not_equal}

pub extend SharedElementCallback with Hash::{hash_combine, hash}

pub extend SharedElementCallback with Show::{output, to_string}

pub impl @debug.Debug for SharedElementCallback with to_repr(self) {
  @debug.Repr::opaque_("SharedElementCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend SharedElementCallback with @debug.Debug::{to_repr}

pub(open) trait IsSharedElementCallback {
  as_shared_element_callback(Self) -> SharedElementCallback
}

pub impl IsSharedElementCallback for SharedElementCallback with as_shared_element_callback(self) {
  self
}

pub extend SharedElementCallback with IsSharedElementCallback::{as_shared_element_callback}

pub impl @JavaLang.IsObject for SharedElementCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SharedElementCallback with @JavaLang.IsObject::{as_object}

let m_shared_element_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#SharedElementCallback()>
pub fn SharedElementCallback::new() -> SharedElementCallback {
  let made = m_shared_element_callback__new.invoke_new_0()
  match made {
    Some(obj) => SharedElementCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SharedElementCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_shared_element_callback__on_capture_shared_element_snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onCaptureSharedElementSnapshot", b"(Landroid/view/View;Landroid/graphics/Matrix;Landroid/graphics/RectF;)Landroid/os/Parcelable;", false)
/// Creates a snapshot of a shared element to be used by the remote Activity and reconstituted with `#onCreateSnapshotView(android.content.Context, android.os.Parcelable)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onCaptureSharedElementSnapshot(android.view.View,%20android.graphics.Matrix,%20android.graphics.RectF)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsMatrix, T2 : @AndroidGraphics.IsRectF] SharedElementCallback::on_capture_shared_element_snapshot(self : SharedElementCallback, shared_element : T0, view_to_global_matrix : T1, screen_bounds : T2) -> @AndroidOs.Parcelable? {
  let args = m_shared_element_callback__on_capture_shared_element_snapshot.borrow_args(3)
  let held0 = shared_element.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_to_global_matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let held2 = screen_bounds.as_rect_f().as_jobject()
  args.set_obj(2, held2)
  let value = m_shared_element_callback__on_capture_shared_element_snapshot.invoke_obj(self.0, args)
  m_shared_element_callback__on_capture_shared_element_snapshot.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

let m_shared_element_callback__on_create_snapshot_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onCreateSnapshotView", b"(Landroid/content/Context;Landroid/os/Parcelable;)Landroid/view/View;", false)
/// Reconstitutes a snapshot View from a Parcelable returned in `#onCaptureSharedElementSnapshot(android.view.View, android.graphics.Matrix,` android.graphics.RectF)} to be used in `#onSharedElementStart(java.util.List,` java.util.List,
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onCreateSnapshotView(android.content.Context,%20android.os.Parcelable)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsParcelable] SharedElementCallback::on_create_snapshot_view(self : SharedElementCallback, context : T0, snapshot : T1) -> @AndroidView.View? {
  let args = m_shared_element_callback__on_create_snapshot_view.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = snapshot.as_parcelable().as_jobject()
  args.set_obj(1, held1)
  let value = m_shared_element_callback__on_create_snapshot_view.invoke_obj(self.0, args)
  m_shared_element_callback__on_create_snapshot_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

let m_shared_element_callback__on_map_shared_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onMapSharedElements", b"(Ljava/util/List;Ljava/util/Map;)V", false)
/// Lets the SharedElementCallback adjust the mapping of shared element names to Views.
/// signature: (Ljava/util/List<Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/String;Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onMapSharedElements(java.util.List,%20java.util.Map)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsMap] SharedElementCallback::on_map_shared_elements(self : SharedElementCallback, names : T0, shared_elements : T1) -> Unit {
  let args = m_shared_element_callback__on_map_shared_elements.borrow_args(2)
  let held0 = names.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_elements.as_map().as_jobject()
  args.set_obj(1, held1)
  m_shared_element_callback__on_map_shared_elements.invoke_void(self.0, args)
  m_shared_element_callback__on_map_shared_elements.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_shared_element_callback__on_reject_shared_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onRejectSharedElements", b"(Ljava/util/List;)V", false)
/// Called after `#onMapSharedElements(java.util.List, java.util.Map)` when transferring shared elements in.
/// signature: (Ljava/util/List<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onRejectSharedElements(java.util.List)>
pub fn[T : @JavaUtil.IsList] SharedElementCallback::on_reject_shared_elements(self : SharedElementCallback, rejected_shared_elements : T) -> Unit {
  m_shared_element_callback__on_reject_shared_elements.invoke_void_obj(self.0, rejected_shared_elements.as_list().as_jobject())
}

let m_shared_element_callback__on_shared_element_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onSharedElementEnd", b"(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V", false)
/// In Activity Transitions, onSharedElementEnd is called immediately before capturing the end of the shared element state on enter and reenter transitions and immediately before capturing
/// signature: (Ljava/util/List<Ljava/lang/String;>;Ljava/util/List<Landroid/view/View;>;Ljava/util/List<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onSharedElementEnd(java.util.List,%20java.util.List,%20java.util.List)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList, T2 : @JavaUtil.IsList] SharedElementCallback::on_shared_element_end(self : SharedElementCallback, shared_element_names : T0, shared_elements : T1, shared_element_snapshots : T2) -> Unit {
  let args = m_shared_element_callback__on_shared_element_end.borrow_args(3)
  let held0 = shared_element_names.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_elements.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = shared_element_snapshots.as_list().as_jobject()
  args.set_obj(2, held2)
  m_shared_element_callback__on_shared_element_end.invoke_void(self.0, args)
  m_shared_element_callback__on_shared_element_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_shared_element_callback__on_shared_element_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onSharedElementStart", b"(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V", false)
/// In Activity Transitions, onSharedElementStart is called immediately before capturing the start of the shared element state on enter and reenter transitions and immediately before capturing
/// signature: (Ljava/util/List<Ljava/lang/String;>;Ljava/util/List<Landroid/view/View;>;Ljava/util/List<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onSharedElementStart(java.util.List,%20java.util.List,%20java.util.List)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList, T2 : @JavaUtil.IsList] SharedElementCallback::on_shared_element_start(self : SharedElementCallback, shared_element_names : T0, shared_elements : T1, shared_element_snapshots : T2) -> Unit {
  let args = m_shared_element_callback__on_shared_element_start.borrow_args(3)
  let held0 = shared_element_names.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_elements.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = shared_element_snapshots.as_list().as_jobject()
  args.set_obj(2, held2)
  m_shared_element_callback__on_shared_element_start.invoke_void(self.0, args)
  m_shared_element_callback__on_shared_element_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_shared_element_callback__on_shared_elements_arrived : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/app/SharedElementCallback", b"onSharedElementsArrived", b"(Ljava/util/List;Ljava/util/List;Landroidx/core/app/SharedElementCallback$OnSharedElementsReadyListener;)V", false)
/// Called during an Activity Transition when the shared elements have arrived at the final location and are ready to be transferred.
/// signature: (Ljava/util/List<Ljava/lang/String;>;Ljava/util/List<Landroid/view/View;>;Landroidx/core/app/SharedElementCallback$OnSharedElementsReadyListener;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback#onSharedElementsArrived(java.util.List,%20java.util.List,%20androidx.core.app.SharedElementCallback.OnSharedElementsReadyListener)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList, T2 : IsSharedElementCallback_OnSharedElementsReadyListener] SharedElementCallback::on_shared_elements_arrived(self : SharedElementCallback, shared_element_names : T0, shared_elements : T1, listener : T2) -> Unit {
  let args = m_shared_element_callback__on_shared_elements_arrived.borrow_args(3)
  let held0 = shared_element_names.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_elements.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_shared_element_callback_on_shared_elements_ready_listener().as_jobject()
  args.set_obj(2, held2)
  m_shared_element_callback__on_shared_elements_arrived.invoke_void(self.0, args)
  m_shared_element_callback__on_shared_elements_arrived.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

pub fn[T : @JniRuntime.JavaObject] SharedElementCallback::cast(obj : T) -> SharedElementCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

