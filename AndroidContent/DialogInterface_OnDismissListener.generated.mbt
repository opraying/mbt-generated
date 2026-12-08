///|
/// Interface used to allow the creator of a dialog to run some code when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnDismissListener>
/// java: android.content.DialogInterface$OnDismissListener
pub struct DialogInterface_OnDismissListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnDismissListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnDismissListener with fn from_jobject(
  obj,
) {
  DialogInterface_OnDismissListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnDismissListener with fn static_class_name() {
  Some(b"android/content/DialogInterface$OnDismissListener")
}

///|
pub impl Eq for DialogInterface_OnDismissListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogInterface_OnDismissListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogInterface_OnDismissListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogInterface_OnDismissListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogInterface_OnDismissListener with Eq::{equal, not_equal}

///|
pub extend DialogInterface_OnDismissListener with Hash::{hash_combine, hash}

///|
pub extend DialogInterface_OnDismissListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogInterface_OnDismissListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DialogInterface_OnDismissListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogInterface_OnDismissListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogInterface_OnDismissListener {
  fn as_dialog_interface_on_dismiss_listener(Self) -> DialogInterface_OnDismissListener
}

///|
pub impl IsDialogInterface_OnDismissListener for DialogInterface_OnDismissListener with fn as_dialog_interface_on_dismiss_listener(
  self,
) {
  self
}

///|
pub extend DialogInterface_OnDismissListener with IsDialogInterface_OnDismissListener::{
  as_dialog_interface_on_dismiss_listener,
}

///|
pub impl @JavaLang.IsObject for DialogInterface_OnDismissListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogInterface_OnDismissListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dialog_interface_on_dismiss_listener__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface$OnDismissListener", b"onDismiss", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// This method will be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnDismissListener#onDismiss(android.content.DialogInterface)>
pub fn[T : IsDialogInterface] DialogInterface_OnDismissListener::on_dismiss(
  self : DialogInterface_OnDismissListener,
  dialog : T,
) -> Unit {
  m_dialog_interface_on_dismiss_listener__on_dismiss.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogInterface_OnDismissListener::cast(
  obj : T,
) -> DialogInterface_OnDismissListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface$OnDismissListener.onDismiss`.
pub fn DialogInterface_OnDismissListener::implement(
  on_dismiss : (DialogInterface?) -> Unit raise?,
) -> DialogInterface_OnDismissListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/DialogInterface$OnDismissListener"],
    (__sig, __args) => {
      if __sig == "onDismiss(Landroid/content/DialogInterface;)V" &&
        __args.length() >= 1 {
        let __a0 : DialogInterface? = match __args[0] {
          None => None
          Some(obj) => Some(DialogInterface::from_jobject(obj))
        }
        on_dismiss(__a0)
        None
      } else {
        None
      }
    },
  )
  DialogInterface_OnDismissListener::from_jobject(__proxy)
}
