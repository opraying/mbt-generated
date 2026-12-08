///|
/// Interface definition for a callback to be invoked when an item in this AdapterView has been clicked.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemClickListener>
/// java: android.widget.AdapterView$OnItemClickListener
pub struct AdapterView_OnItemClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemClickListener with fn from_jobject(
  obj,
) {
  AdapterView_OnItemClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_OnItemClickListener with fn static_class_name() {
  Some(b"android/widget/AdapterView$OnItemClickListener")
}

///|
pub impl Eq for AdapterView_OnItemClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdapterView_OnItemClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdapterView_OnItemClickListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdapterView_OnItemClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdapterView_OnItemClickListener with Eq::{equal, not_equal}

///|
pub extend AdapterView_OnItemClickListener with Hash::{hash_combine, hash}

///|
pub extend AdapterView_OnItemClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AdapterView_OnItemClickListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdapterView_OnItemClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdapterView_OnItemClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdapterView_OnItemClickListener {
  fn as_adapter_view_on_item_click_listener(Self) -> AdapterView_OnItemClickListener
}

///|
pub impl IsAdapterView_OnItemClickListener for AdapterView_OnItemClickListener with fn as_adapter_view_on_item_click_listener(
  self,
) {
  self
}

///|
pub extend AdapterView_OnItemClickListener with IsAdapterView_OnItemClickListener::{
  as_adapter_view_on_item_click_listener,
}

///|
pub impl @JavaLang.IsObject for AdapterView_OnItemClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdapterView_OnItemClickListener with @JavaLang.IsObject::{as_object}

///|
let m_adapter_view_on_item_click_listener__on_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AdapterView$OnItemClickListener", b"onItemClick", b"(Landroid/widget/AdapterView;Landroid/view/View;IJ)V",
  false,
)

///|
/// Callback method to be invoked when an item in this AdapterView has been clicked.
/// signature: (Landroid/widget/AdapterView<*>;Landroid/view/View;IJ)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.OnItemClickListener#onItemClick(android.widget.AdapterView,%20android.view.View,%20int,%20long)>
pub fn[T0 : IsAdapterView, T1 : @AndroidView.IsView] AdapterView_OnItemClickListener::on_item_click(
  self : AdapterView_OnItemClickListener,
  parent : T0,
  view : T1,
  position : Int32,
  id : Int64,
) -> Unit {
  let args = m_adapter_view_on_item_click_listener__on_item_click.borrow_args(4)
  let held0 = parent.as_adapter_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  m_adapter_view_on_item_click_listener__on_item_click.invoke_void(self.0, args)
  m_adapter_view_on_item_click_listener__on_item_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] AdapterView_OnItemClickListener::cast(
  obj : T,
) -> AdapterView_OnItemClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AdapterView$OnItemClickListener.onItemClick`.
pub fn AdapterView_OnItemClickListener::implement(
  on_item_click : (
    AdapterView[@JniRuntime.JObject]?,
    @AndroidView.View?,
    Int32,
    Int64,
  ) -> Unit raise?,
) -> AdapterView_OnItemClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AdapterView$OnItemClickListener"],
    (__sig, __args) => {
      if __sig ==
        "onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V" &&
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
        on_item_click(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  AdapterView_OnItemClickListener::from_jobject(__proxy)
}
