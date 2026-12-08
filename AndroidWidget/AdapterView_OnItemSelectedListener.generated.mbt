///|
/// Interface definition for a callback to be invoked when an item in this view has been selected.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemSelectedListener>
/// java: android.widget.AdapterView$OnItemSelectedListener
pub struct AdapterView_OnItemSelectedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemSelectedListener with fn from_jobject(
  obj,
) {
  AdapterView_OnItemSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemSelectedListener with fn static_class_name() {
  Some(b"android/widget/AdapterView$OnItemSelectedListener")
}

///|
pub impl Eq for AdapterView_OnItemSelectedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdapterView_OnItemSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdapterView_OnItemSelectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdapterView_OnItemSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdapterView_OnItemSelectedListener with Eq::{equal, not_equal}

///|
pub extend AdapterView_OnItemSelectedListener with Hash::{hash_combine, hash}

///|
pub extend AdapterView_OnItemSelectedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AdapterView_OnItemSelectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AdapterView_OnItemSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdapterView_OnItemSelectedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdapterView_OnItemSelectedListener {
  fn as_adapter_view_on_item_selected_listener(Self) -> AdapterView_OnItemSelectedListener
}

///|
pub impl IsAdapterView_OnItemSelectedListener for AdapterView_OnItemSelectedListener with fn as_adapter_view_on_item_selected_listener(
  self,
) {
  self
}

///|
pub extend AdapterView_OnItemSelectedListener with IsAdapterView_OnItemSelectedListener::{
  as_adapter_view_on_item_selected_listener,
}

///|
pub impl @JavaLang.IsObject for AdapterView_OnItemSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdapterView_OnItemSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_adapter_view_on_item_selected_listener__on_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AdapterView$OnItemSelectedListener", b"onItemSelected", b"(Landroid/widget/AdapterView;Landroid/view/View;IJ)V",
  false,
)

///|
/// Callback method to be invoked when an item in this view has been selected.
/// signature: (Landroid/widget/AdapterView<*>;Landroid/view/View;IJ)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemSelectedListener#onItemSelected(android.widget.AdapterView,%20android.view.View,%20int,%20long)>
pub fn[T0 : IsAdapterView, T1 : @AndroidView.IsView] AdapterView_OnItemSelectedListener::on_item_selected(
  self : AdapterView_OnItemSelectedListener,
  parent : T0,
  view : T1,
  position : Int32,
  id : Int64,
) -> Unit {
  let args = m_adapter_view_on_item_selected_listener__on_item_selected.borrow_args(
    4,
  )
  let held0 = parent.as_adapter_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  m_adapter_view_on_item_selected_listener__on_item_selected.invoke_void(
    self.0,
    args,
  )
  m_adapter_view_on_item_selected_listener__on_item_selected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_adapter_view_on_item_selected_listener__on_nothing_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AdapterView$OnItemSelectedListener", b"onNothingSelected", b"(Landroid/widget/AdapterView;)V",
  false,
)

///|
/// Callback method to be invoked when the selection disappears from this view.
/// signature: (Landroid/widget/AdapterView<*>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemSelectedListener#onNothingSelected(android.widget.AdapterView)>
pub fn[T : IsAdapterView] AdapterView_OnItemSelectedListener::on_nothing_selected(
  self : AdapterView_OnItemSelectedListener,
  parent : T,
) -> Unit {
  m_adapter_view_on_item_selected_listener__on_nothing_selected.invoke_void_obj(
    self.0,
    parent.as_adapter_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdapterView_OnItemSelectedListener::cast(
  obj : T,
) -> AdapterView_OnItemSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}
