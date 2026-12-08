///|
/// Interface definition for a callback to be invoked when the layout bounds of a view changes due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View.OnLayoutChangeListener>
/// java: android.view.View$OnLayoutChangeListener
pub struct View_OnLayoutChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnLayoutChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnLayoutChangeListener with fn from_jobject(
  obj,
) {
  View_OnLayoutChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnLayoutChangeListener with fn static_class_name() {
  Some(b"android/view/View$OnLayoutChangeListener")
}

///|
pub impl Eq for View_OnLayoutChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnLayoutChangeListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnLayoutChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnLayoutChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnLayoutChangeListener with Eq::{equal, not_equal}

///|
pub extend View_OnLayoutChangeListener with Hash::{hash_combine, hash}

///|
pub extend View_OnLayoutChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnLayoutChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnLayoutChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnLayoutChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnLayoutChangeListener {
  fn as_view_on_layout_change_listener(Self) -> View_OnLayoutChangeListener
}

///|
pub impl IsView_OnLayoutChangeListener for View_OnLayoutChangeListener with fn as_view_on_layout_change_listener(
  self,
) {
  self
}

///|
pub extend View_OnLayoutChangeListener with IsView_OnLayoutChangeListener::{
  as_view_on_layout_change_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnLayoutChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnLayoutChangeListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_layout_change_listener__on_layout_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnLayoutChangeListener", b"onLayoutChange", b"(Landroid/view/View;IIIIIIII)V",
  false,
)

///|
/// Called when the layout bounds of a view changes due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View.OnLayoutChangeListener#onLayoutChange(android.view.View,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn[T : IsView] View_OnLayoutChangeListener::on_layout_change(
  self : View_OnLayoutChangeListener,
  v : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
  old_left : Int32,
  old_top : Int32,
  old_right : Int32,
  old_bottom : Int32,
) -> Unit {
  let args = m_view_on_layout_change_listener__on_layout_change.borrow_args(9)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  args.set_i32(5, old_left)
  args.set_i32(6, old_top)
  args.set_i32(7, old_right)
  args.set_i32(8, old_bottom)
  m_view_on_layout_change_listener__on_layout_change.invoke_void(self.0, args)
  m_view_on_layout_change_listener__on_layout_change.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnLayoutChangeListener::cast(
  obj : T,
) -> View_OnLayoutChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnLayoutChangeListener.onLayoutChange`.
pub fn View_OnLayoutChangeListener::implement(
  on_layout_change : (
    View?,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
  ) -> Unit raise?,
) -> View_OnLayoutChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnLayoutChangeListener"],
    (__sig, __args) => {
      if __sig == "onLayoutChange(Landroid/view/View;IIIIIIII)V" &&
        __args.length() >= 9 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        let __a4 = @JniRuntime.unbox_int(__args[4])
        let __a5 = @JniRuntime.unbox_int(__args[5])
        let __a6 = @JniRuntime.unbox_int(__args[6])
        let __a7 = @JniRuntime.unbox_int(__args[7])
        let __a8 = @JniRuntime.unbox_int(__args[8])
        on_layout_change(__a0, __a1, __a2, __a3, __a4, __a5, __a6, __a7, __a8)
        None
      } else {
        None
      }
    },
  )
  View_OnLayoutChangeListener::from_jobject(__proxy)
}
