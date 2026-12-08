///|
/// Interface definition for a callback to be invoked when an item in this view has been clicked and held.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemLongClickListener>
/// java: android.widget.AdapterView$OnItemLongClickListener
pub struct AdapterView_OnItemLongClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemLongClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemLongClickListener with fn from_jobject(
  obj,
) {
  AdapterView_OnItemLongClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemLongClickListener with fn static_class_name() {
  Some(b"android/widget/AdapterView$OnItemLongClickListener")
}

///|
pub impl Eq for AdapterView_OnItemLongClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdapterView_OnItemLongClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdapterView_OnItemLongClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdapterView_OnItemLongClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdapterView_OnItemLongClickListener with Eq::{equal, not_equal}

///|
pub extend AdapterView_OnItemLongClickListener with Hash::{hash_combine, hash}

///|
pub extend AdapterView_OnItemLongClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AdapterView_OnItemLongClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AdapterView_OnItemLongClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdapterView_OnItemLongClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdapterView_OnItemLongClickListener {
  fn as_adapter_view_on_item_long_click_listener(Self) -> AdapterView_OnItemLongClickListener
}

///|
pub impl IsAdapterView_OnItemLongClickListener for AdapterView_OnItemLongClickListener with fn as_adapter_view_on_item_long_click_listener(
  self,
) {
  self
}

///|
pub extend AdapterView_OnItemLongClickListener with IsAdapterView_OnItemLongClickListener::{
  as_adapter_view_on_item_long_click_listener,
}

///|
pub impl @JavaLang.IsObject for AdapterView_OnItemLongClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdapterView_OnItemLongClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_adapter_view_on_item_long_click_listener__on_item_long_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AdapterView$OnItemLongClickListener", b"onItemLongClick", b"(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z",
  false,
)

///|
/// Callback method to be invoked when an item in this view has been clicked and held.
/// signature: (Landroid/widget/AdapterView<*>;Landroid/view/View;IJ)Z
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemLongClickListener#onItemLongClick(android.widget.AdapterView,%20android.view.View,%20int,%20long)>
pub fn[T0 : IsAdapterView, T1 : @AndroidView.IsView] AdapterView_OnItemLongClickListener::on_item_long_click(
  self : AdapterView_OnItemLongClickListener,
  parent : T0,
  view : T1,
  position : Int32,
  id : Int64,
) -> Bool {
  let args = m_adapter_view_on_item_long_click_listener__on_item_long_click.borrow_args(
    4,
  )
  let held0 = parent.as_adapter_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  let value = m_adapter_view_on_item_long_click_listener__on_item_long_click.invoke_bool(
    self.0,
    args,
  )
  m_adapter_view_on_item_long_click_listener__on_item_long_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AdapterView_OnItemLongClickListener::cast(
  obj : T,
) -> AdapterView_OnItemLongClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AdapterView$OnItemLongClickListener.onItemLongClick`.
pub fn AdapterView_OnItemLongClickListener::implement(
  on_item_long_click : (
    AdapterView[@JniRuntime.JObject]?,
    @AndroidView.View?,
    Int32,
    Int64,
  ) -> Bool raise?,
) -> AdapterView_OnItemLongClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AdapterView$OnItemLongClickListener"],
    (__sig, __args) => {
      if __sig ==
        "onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z" &&
        __args.length() >= 4 {
        let __a0 : AdapterView[@JniRuntime.JObject]? = match __args[0] {
          None => None
          Some(obj) => Some(AdapterView::from_jobject(obj))
        }
        let __a1 : @AndroidView.View? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_long(__args[3])
        Some(@JniRuntime.box_bool(on_item_long_click(__a0, __a1, __a2, __a3)))
      } else {
        None
      }
    },
  )
  AdapterView_OnItemLongClickListener::from_jobject(__proxy)
}
