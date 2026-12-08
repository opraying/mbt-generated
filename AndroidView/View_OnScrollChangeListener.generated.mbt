///|
/// Interface definition for a callback to be invoked when the scroll X or Y positions of a view change.
/// Docs: <https://developer.android.com/reference/android/view/View.OnScrollChangeListener>
/// java: android.view.View$OnScrollChangeListener
pub struct View_OnScrollChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnScrollChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnScrollChangeListener with fn from_jobject(
  obj,
) {
  View_OnScrollChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnScrollChangeListener with fn static_class_name() {
  Some(b"android/view/View$OnScrollChangeListener")
}

///|
pub impl Eq for View_OnScrollChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnScrollChangeListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnScrollChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnScrollChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnScrollChangeListener with Eq::{equal, not_equal}

///|
pub extend View_OnScrollChangeListener with Hash::{hash_combine, hash}

///|
pub extend View_OnScrollChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnScrollChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnScrollChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnScrollChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnScrollChangeListener {
  fn as_view_on_scroll_change_listener(Self) -> View_OnScrollChangeListener
}

///|
pub impl IsView_OnScrollChangeListener for View_OnScrollChangeListener with fn as_view_on_scroll_change_listener(
  self,
) {
  self
}

///|
pub extend View_OnScrollChangeListener with IsView_OnScrollChangeListener::{
  as_view_on_scroll_change_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnScrollChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnScrollChangeListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_scroll_change_listener__on_scroll_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnScrollChangeListener", b"onScrollChange", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Called when the scroll position of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View.OnScrollChangeListener#onScrollChange(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : IsView] View_OnScrollChangeListener::on_scroll_change(
  self : View_OnScrollChangeListener,
  v : T,
  scroll_x : Int32,
  scroll_y : Int32,
  old_scroll_x : Int32,
  old_scroll_y : Int32,
) -> Unit {
  let args = m_view_on_scroll_change_listener__on_scroll_change.borrow_args(5)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, scroll_x)
  args.set_i32(2, scroll_y)
  args.set_i32(3, old_scroll_x)
  args.set_i32(4, old_scroll_y)
  m_view_on_scroll_change_listener__on_scroll_change.invoke_void(self.0, args)
  m_view_on_scroll_change_listener__on_scroll_change.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnScrollChangeListener::cast(
  obj : T,
) -> View_OnScrollChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnScrollChangeListener.onScrollChange`.
pub fn View_OnScrollChangeListener::implement(
  on_scroll_change : (View?, Int32, Int32, Int32, Int32) -> Unit raise?,
) -> View_OnScrollChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnScrollChangeListener"],
    (__sig, __args) => {
      if __sig == "onScrollChange(Landroid/view/View;IIII)V" &&
        __args.length() >= 5 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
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
  View_OnScrollChangeListener::from_jobject(__proxy)
}
