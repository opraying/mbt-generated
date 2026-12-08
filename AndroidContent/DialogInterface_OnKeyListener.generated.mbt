///|
/// Interface definition for a callback to be invoked when a key event is dispatched to this dialog.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnKeyListener>
/// java: android.content.DialogInterface$OnKeyListener
pub struct DialogInterface_OnKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnKeyListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnKeyListener with fn from_jobject(
  obj,
) {
  DialogInterface_OnKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnKeyListener with fn static_class_name() {
  Some(b"android/content/DialogInterface$OnKeyListener")
}

///|
pub impl Eq for DialogInterface_OnKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogInterface_OnKeyListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogInterface_OnKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogInterface_OnKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogInterface_OnKeyListener with Eq::{equal, not_equal}

///|
pub extend DialogInterface_OnKeyListener with Hash::{hash_combine, hash}

///|
pub extend DialogInterface_OnKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogInterface_OnKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogInterface_OnKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogInterface_OnKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogInterface_OnKeyListener {
  fn as_dialog_interface_on_key_listener(Self) -> DialogInterface_OnKeyListener
}

///|
pub impl IsDialogInterface_OnKeyListener for DialogInterface_OnKeyListener with fn as_dialog_interface_on_key_listener(
  self,
) {
  self
}

///|
pub extend DialogInterface_OnKeyListener with IsDialogInterface_OnKeyListener::{
  as_dialog_interface_on_key_listener,
}

///|
pub impl @JavaLang.IsObject for DialogInterface_OnKeyListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogInterface_OnKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_dialog_interface_on_key_listener__on_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface$OnKeyListener", b"onKey", b"(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a key is dispatched to a dialog.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnKeyListener#onKey(android.content.DialogInterface,%20int,%20android.view.KeyEvent)>
pub fn[T : IsDialogInterface] DialogInterface_OnKeyListener::on_key(
  self : DialogInterface_OnKeyListener,
  dialog : T,
  key_code : Int32,
  event : @JniRuntime.JObject,
) -> Bool {
  let args = m_dialog_interface_on_key_listener__on_key.borrow_args(3)
  let held0 = dialog.as_dialog_interface().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, key_code)
  let held2 = event.as_jobject()
  args.set_obj(2, held2)
  let value = m_dialog_interface_on_key_listener__on_key.invoke_bool(
    self.0,
    args,
  )
  m_dialog_interface_on_key_listener__on_key.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogInterface_OnKeyListener::cast(
  obj : T,
) -> DialogInterface_OnKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface$OnKeyListener.onKey`.
pub fn DialogInterface_OnKeyListener::implement(
  on_key : (DialogInterface?, Int32, @JniRuntime.JObject?) -> Bool raise?,
) -> DialogInterface_OnKeyListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/DialogInterface$OnKeyListener"],
    (__sig, __args) => {
      if __sig ==
        "onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 3 {
        let __a0 : DialogInterface? = match __args[0] {
          None => None
          Some(obj) => Some(DialogInterface::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 : @JniRuntime.JObject? = match __args[2] {
          None => None
          Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_key(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  DialogInterface_OnKeyListener::from_jobject(__proxy)
}
