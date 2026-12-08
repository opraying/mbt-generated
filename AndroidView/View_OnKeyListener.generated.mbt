///|
/// Interface definition for a callback to be invoked when a hardware key event is dispatched to this view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnKeyListener>
/// java: android.view.View$OnKeyListener
pub struct View_OnKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnKeyListener with fn from_jobject(obj) {
  View_OnKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnKeyListener with fn static_class_name() {
  Some(b"android/view/View$OnKeyListener")
}

///|
pub impl Eq for View_OnKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnKeyListener with Eq::{equal, not_equal}

///|
pub extend View_OnKeyListener with Hash::{hash_combine, hash}

///|
pub extend View_OnKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnKeyListener {
  fn as_view_on_key_listener(Self) -> View_OnKeyListener
}

///|
pub impl IsView_OnKeyListener for View_OnKeyListener with fn as_view_on_key_listener(
  self,
) {
  self
}

///|
pub extend View_OnKeyListener with IsView_OnKeyListener::{
  as_view_on_key_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_key_listener__on_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnKeyListener", b"onKey", b"(Landroid/view/View;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a hardware key is dispatched to a view.
/// Docs: <https://developer.android.com/reference/android/view/View.OnKeyListener#onKey(android.view.View,%20int,%20android.view.KeyEvent)>
pub fn[T0 : IsView, T2 : IsKeyEvent] View_OnKeyListener::on_key(
  self : View_OnKeyListener,
  v : T0,
  key_code : Int32,
  event : T2,
) -> Bool {
  let args = m_view_on_key_listener__on_key.borrow_args(3)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, key_code)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_on_key_listener__on_key.invoke_bool(self.0, args)
  m_view_on_key_listener__on_key.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnKeyListener::cast(
  obj : T,
) -> View_OnKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnKeyListener.onKey`.
pub fn View_OnKeyListener::implement(
  on_key : (View?, Int32, KeyEvent?) -> Bool raise?,
) -> View_OnKeyListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnKeyListener"],
    (__sig, __args) => {
      if __sig == "onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 3 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 : KeyEvent? = match __args[2] {
          None => None
          Some(obj) => Some(KeyEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_key(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  View_OnKeyListener::from_jobject(__proxy)
}
