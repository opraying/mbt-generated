///|
/// Interface definition for a callback to be invoked when the scroll X or Y positions of a view change.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView.OnScrollChangeListener>
/// java: androidx.core.widget.NestedScrollView$OnScrollChangeListener
pub struct NestedScrollView_OnScrollChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NestedScrollView_OnScrollChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollView_OnScrollChangeListener with fn from_jobject(
  obj,
) {
  NestedScrollView_OnScrollChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollView_OnScrollChangeListener with fn static_class_name() {
  Some(b"androidx/core/widget/NestedScrollView$OnScrollChangeListener")
}

///|
pub impl Eq for NestedScrollView_OnScrollChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NestedScrollView_OnScrollChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NestedScrollView_OnScrollChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NestedScrollView_OnScrollChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NestedScrollView_OnScrollChangeListener with Eq::{equal, not_equal}

///|
pub extend NestedScrollView_OnScrollChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NestedScrollView_OnScrollChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NestedScrollView_OnScrollChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NestedScrollView_OnScrollChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NestedScrollView_OnScrollChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNestedScrollView_OnScrollChangeListener {
  fn as_nested_scroll_view_on_scroll_change_listener(Self) -> NestedScrollView_OnScrollChangeListener
}

///|
pub impl IsNestedScrollView_OnScrollChangeListener for NestedScrollView_OnScrollChangeListener with fn as_nested_scroll_view_on_scroll_change_listener(
  self,
) {
  self
}

///|
pub extend NestedScrollView_OnScrollChangeListener with IsNestedScrollView_OnScrollChangeListener::{
  as_nested_scroll_view_on_scroll_change_listener,
}

///|
pub impl @JavaLang.IsObject for NestedScrollView_OnScrollChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NestedScrollView_OnScrollChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_nested_scroll_view_on_scroll_change_listener__on_scroll_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView$OnScrollChangeListener", b"onScrollChange",
  b"(Landroidx/core/widget/NestedScrollView;IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView.OnScrollChangeListener#onScrollChange(androidx.core.widget.NestedScrollView,%20int,%20int,%20int,%20int)>
pub fn[T : IsNestedScrollView] NestedScrollView_OnScrollChangeListener::on_scroll_change(
  self : NestedScrollView_OnScrollChangeListener,
  v : T,
  scrollX : Int32,
  scrollY : Int32,
  oldScrollX : Int32,
  oldScrollY : Int32,
) -> Unit {
  let args = m_nested_scroll_view_on_scroll_change_listener__on_scroll_change.borrow_args(
    5,
  )
  let held0 = v.as_nested_scroll_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, scrollX)
  args.set_i32(2, scrollY)
  args.set_i32(3, oldScrollX)
  args.set_i32(4, oldScrollY)
  m_nested_scroll_view_on_scroll_change_listener__on_scroll_change.invoke_void(
    self.0,
    args,
  )
  m_nested_scroll_view_on_scroll_change_listener__on_scroll_change.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] NestedScrollView_OnScrollChangeListener::cast(
  obj : T,
) -> NestedScrollView_OnScrollChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.NestedScrollView$OnScrollChangeListener.onScrollChange`.
pub fn NestedScrollView_OnScrollChangeListener::implement(
  on_scroll_change : (NestedScrollView?, Int32, Int32, Int32, Int32) -> Unit raise?,
) -> NestedScrollView_OnScrollChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/NestedScrollView$OnScrollChangeListener"],
    (__sig, __args) => {
      if __sig == "onScrollChange(Landroidx/core/widget/NestedScrollView;IIII)V" &&
        __args.length() >= 5 {
        let __a0 : NestedScrollView? = match __args[0] {
          None => None
          Some(obj) => Some(NestedScrollView::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        let __a4 = @JniRuntime.unbox_int(__args[4])
        on_scroll_change(__a0, __a1, __a2, __a3, __a4)
        None
      } else {
        None
      }
    },
  )
  NestedScrollView_OnScrollChangeListener::from_jobject(__proxy)
}
