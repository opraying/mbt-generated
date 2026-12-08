///|
/// Interface definition for a callback to be invoked when the focus state of a view changed.
/// Docs: <https://developer.android.com/reference/android/view/View.OnFocusChangeListener>
/// java: android.view.View$OnFocusChangeListener
pub struct View_OnFocusChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnFocusChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnFocusChangeListener with fn from_jobject(
  obj,
) {
  View_OnFocusChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnFocusChangeListener with fn static_class_name() {
  Some(b"android/view/View$OnFocusChangeListener")
}

///|
pub impl Eq for View_OnFocusChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnFocusChangeListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnFocusChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnFocusChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnFocusChangeListener with Eq::{equal, not_equal}

///|
pub extend View_OnFocusChangeListener with Hash::{hash_combine, hash}

///|
pub extend View_OnFocusChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnFocusChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnFocusChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnFocusChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnFocusChangeListener {
  fn as_view_on_focus_change_listener(Self) -> View_OnFocusChangeListener
}

///|
pub impl IsView_OnFocusChangeListener for View_OnFocusChangeListener with fn as_view_on_focus_change_listener(
  self,
) {
  self
}

///|
pub extend View_OnFocusChangeListener with IsView_OnFocusChangeListener::{
  as_view_on_focus_change_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnFocusChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnFocusChangeListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_focus_change_listener__on_focus_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnFocusChangeListener", b"onFocusChange", b"(Landroid/view/View;Z)V",
  false,
)

///|
/// Called when the focus state of a view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View.OnFocusChangeListener#onFocusChange(android.view.View,%20boolean)>
pub fn[T : IsView] View_OnFocusChangeListener::on_focus_change(
  self : View_OnFocusChangeListener,
  v : T,
  has_focus : Bool,
) -> Unit {
  let args = m_view_on_focus_change_listener__on_focus_change.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, has_focus)
  m_view_on_focus_change_listener__on_focus_change.invoke_void(self.0, args)
  m_view_on_focus_change_listener__on_focus_change.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnFocusChangeListener::cast(
  obj : T,
) -> View_OnFocusChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnFocusChangeListener.onFocusChange`.
pub fn View_OnFocusChangeListener::implement(
  on_focus_change : (View?, Bool) -> Unit raise?,
) -> View_OnFocusChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnFocusChangeListener"],
    (__sig, __args) => {
      if __sig == "onFocusChange(Landroid/view/View;Z)V" && __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        on_focus_change(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  View_OnFocusChangeListener::from_jobject(__proxy)
}
