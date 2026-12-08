///|
/// An implementation of the `WearableLinearLayoutManager.LayoutCallback` aligning the children of the associated `WearableRecyclerView` along a pre-defined vertical curve.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/CurvingLayoutCallback>
/// java: androidx.wear.widget.CurvingLayoutCallback
pub struct CurvingLayoutCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CurvingLayoutCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CurvingLayoutCallback with fn from_jobject(
  obj,
) {
  CurvingLayoutCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CurvingLayoutCallback with fn static_class_name() {
  Some(b"androidx/wear/widget/CurvingLayoutCallback")
}

///|
pub impl Eq for CurvingLayoutCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CurvingLayoutCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CurvingLayoutCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CurvingLayoutCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CurvingLayoutCallback with Eq::{equal, not_equal}

///|
pub extend CurvingLayoutCallback with Hash::{hash_combine, hash}

///|
pub extend CurvingLayoutCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CurvingLayoutCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CurvingLayoutCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CurvingLayoutCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurvingLayoutCallback {
  fn as_curving_layout_callback(Self) -> CurvingLayoutCallback
}

///|
pub impl IsCurvingLayoutCallback for CurvingLayoutCallback with fn as_curving_layout_callback(
  self,
) {
  self
}

///|
pub extend CurvingLayoutCallback with IsCurvingLayoutCallback::{
  as_curving_layout_callback,
}

///|
pub impl IsWearableLinearLayoutManager_LayoutCallback for CurvingLayoutCallback with fn as_wearable_linear_layout_manager_layout_callback(
  self,
) {
  WearableLinearLayoutManager_LayoutCallback::from_jobject(self.0)
}

///|
pub extend CurvingLayoutCallback with IsWearableLinearLayoutManager_LayoutCallback::{
  as_wearable_linear_layout_manager_layout_callback,
}

///|
pub impl @JavaLang.IsObject for CurvingLayoutCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CurvingLayoutCallback with @JavaLang.IsObject::{as_object}

///|
let m_curving_layout_callback__adjust_anchor_offset_xy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/CurvingLayoutCallback", b"adjustAnchorOffsetXY", b"(Landroid/view/View;[F)V",
  false,
)

///|
/// Override this method if you wish to adjust the anchor coordinates for each child view during a layout pass.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/CurvingLayoutCallback#adjustAnchorOffsetXY(android.view.View,%20float[])>
pub fn[T : @AndroidView.IsView] CurvingLayoutCallback::adjust_anchor_offset_xy(
  self : CurvingLayoutCallback,
  child : T,
  anchor_offset_xy : @JniRuntime.JFloatArray,
) -> Unit {
  m_curving_layout_callback__adjust_anchor_offset_xy.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    anchor_offset_xy.as_jobject(),
  )
}

///|
let m_curving_layout_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/CurvingLayoutCallback", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/CurvingLayoutCallback#CurvingLayoutCallback(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CurvingLayoutCallback::new(
  context : T,
) -> CurvingLayoutCallback {
  let made = m_curving_layout_callback__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => CurvingLayoutCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CurvingLayoutCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_curving_layout_callback__on_layout_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/CurvingLayoutCallback", b"onLayoutFinished", b"(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/CurvingLayoutCallback#onLayoutFinished(android.view.View,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxRecyclerviewWidget.IsRecyclerView,
] CurvingLayoutCallback::on_layout_finished(
  self : CurvingLayoutCallback,
  child : T0,
  parent : T1,
) -> Unit {
  m_curving_layout_callback__on_layout_finished.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    parent.as_recycler_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CurvingLayoutCallback::cast(
  obj : T,
) -> CurvingLayoutCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
