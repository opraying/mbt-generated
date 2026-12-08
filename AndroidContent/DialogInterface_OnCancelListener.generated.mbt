///|
/// Interface used to allow the creator of a dialog to run some code when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnCancelListener>
/// java: android.content.DialogInterface$OnCancelListener
pub struct DialogInterface_OnCancelListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnCancelListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnCancelListener with fn from_jobject(
  obj,
) {
  DialogInterface_OnCancelListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnCancelListener with fn static_class_name() {
  Some(b"android/content/DialogInterface$OnCancelListener")
}

///|
pub impl Eq for DialogInterface_OnCancelListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogInterface_OnCancelListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogInterface_OnCancelListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogInterface_OnCancelListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogInterface_OnCancelListener with Eq::{equal, not_equal}

///|
pub extend DialogInterface_OnCancelListener with Hash::{hash_combine, hash}

///|
pub extend DialogInterface_OnCancelListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogInterface_OnCancelListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogInterface_OnCancelListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogInterface_OnCancelListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogInterface_OnCancelListener {
  fn as_dialog_interface_on_cancel_listener(Self) -> DialogInterface_OnCancelListener
}

///|
pub impl IsDialogInterface_OnCancelListener for DialogInterface_OnCancelListener with fn as_dialog_interface_on_cancel_listener(
  self,
) {
  self
}

///|
pub extend DialogInterface_OnCancelListener with IsDialogInterface_OnCancelListener::{
  as_dialog_interface_on_cancel_listener,
}

///|
pub impl @JavaLang.IsObject for DialogInterface_OnCancelListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogInterface_OnCancelListener with @JavaLang.IsObject::{as_object}

///|
let m_dialog_interface_on_cancel_listener__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface$OnCancelListener", b"onCancel", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// This method will be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnCancelListener#onCancel(android.content.DialogInterface)>
pub fn[T : IsDialogInterface] DialogInterface_OnCancelListener::on_cancel(
  self : DialogInterface_OnCancelListener,
  dialog : T,
) -> Unit {
  m_dialog_interface_on_cancel_listener__on_cancel.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogInterface_OnCancelListener::cast(
  obj : T,
) -> DialogInterface_OnCancelListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface$OnCancelListener.onCancel`.
pub fn DialogInterface_OnCancelListener::implement(
  on_cancel : (DialogInterface?) -> Unit raise?,
) -> DialogInterface_OnCancelListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/DialogInterface$OnCancelListener"],
    (__sig, __args) => {
      if __sig == "onCancel(Landroid/content/DialogInterface;)V" &&
        __args.length() >= 1 {
        let __a0 : DialogInterface? = match __args[0] {
          None => None
          Some(obj) => Some(DialogInterface::from_jobject(obj))
        }
        on_cancel(__a0)
        None
      } else {
        None
      }
    },
  )
  DialogInterface_OnCancelListener::from_jobject(__proxy)
}
