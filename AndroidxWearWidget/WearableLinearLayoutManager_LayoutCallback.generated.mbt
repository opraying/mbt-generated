///|
/// Callback for interacting with layout passes.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager.LayoutCallback>
/// java: androidx.wear.widget.WearableLinearLayoutManager$LayoutCallback
pub struct WearableLinearLayoutManager_LayoutCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WearableLinearLayoutManager_LayoutCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WearableLinearLayoutManager_LayoutCallback with fn from_jobject(
  obj,
) {
  WearableLinearLayoutManager_LayoutCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WearableLinearLayoutManager_LayoutCallback with fn static_class_name() {
  Some(b"androidx/wear/widget/WearableLinearLayoutManager$LayoutCallback")
}

///|
pub impl Eq for WearableLinearLayoutManager_LayoutCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WearableLinearLayoutManager_LayoutCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WearableLinearLayoutManager_LayoutCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WearableLinearLayoutManager_LayoutCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WearableLinearLayoutManager_LayoutCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWearableLinearLayoutManager_LayoutCallback {
  fn as_wearable_linear_layout_manager_layout_callback(Self) -> WearableLinearLayoutManager_LayoutCallback
}

///|
pub impl IsWearableLinearLayoutManager_LayoutCallback for WearableLinearLayoutManager_LayoutCallback with fn as_wearable_linear_layout_manager_layout_callback(
  self,
) {
  self
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with IsWearableLinearLayoutManager_LayoutCallback::{
  as_wearable_linear_layout_manager_layout_callback,
}

///|
pub impl @JavaLang.IsObject for WearableLinearLayoutManager_LayoutCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WearableLinearLayoutManager_LayoutCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_wearable_linear_layout_manager_layout_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager$LayoutCallback", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager.LayoutCallback#LayoutCallback()>
pub fn WearableLinearLayoutManager_LayoutCallback::new() -> WearableLinearLayoutManager_LayoutCallback {
  let made = m_wearable_linear_layout_manager_layout_callback__new.invoke_new_0()
  match made {
    Some(obj) => WearableLinearLayoutManager_LayoutCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WearableLinearLayoutManager_LayoutCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_wearable_linear_layout_manager_layout_callback__on_layout_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager$LayoutCallback", b"onLayoutFinished",
  b"(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Override this method to implement custom child layout behavior on scroll.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager.LayoutCallback#onLayoutFinished(android.view.View,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxRecyclerviewWidget.IsRecyclerView,
] WearableLinearLayoutManager_LayoutCallback::on_layout_finished(
  self : WearableLinearLayoutManager_LayoutCallback,
  child : T0,
  parent : T1,
) -> Unit {
  m_wearable_linear_layout_manager_layout_callback__on_layout_finished.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    parent.as_recycler_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WearableLinearLayoutManager_LayoutCallback::cast(
  obj : T,
) -> WearableLinearLayoutManager_LayoutCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
