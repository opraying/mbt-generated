///|
/// Interface that defines a dialog-type class that can be shown, dismissed, or canceled, and may have buttons that can be clicked.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface>
/// java: android.content.DialogInterface
pub struct DialogInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogInterface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface with fn from_jobject(obj) {
  DialogInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface with fn static_class_name() {
  Some(b"android/content/DialogInterface")
}

///|
pub impl Eq for DialogInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogInterface with Eq::{equal, not_equal}

///|
pub extend DialogInterface with Hash::{hash_combine, hash}

///|
pub extend DialogInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogInterface {
  fn as_dialog_interface(Self) -> DialogInterface
}

///|
pub impl IsDialogInterface for DialogInterface with fn as_dialog_interface(self) {
  self
}

///|
pub extend DialogInterface with IsDialogInterface::{as_dialog_interface}

///|
pub impl @JavaLang.IsObject for DialogInterface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogInterface with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#BUTTON1>
pub const DialogInterface_BUTTON1 : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#BUTTON2>
pub const DialogInterface_BUTTON2 : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#BUTTON3>
pub const DialogInterface_BUTTON3 : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#BUTTON_NEGATIVE>
pub const DialogInterface_BUTTON_NEGATIVE : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#BUTTON_NEUTRAL>
pub const DialogInterface_BUTTON_NEUTRAL : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#BUTTON_POSITIVE>
pub const DialogInterface_BUTTON_POSITIVE : Int32 = -1

///|
let m_dialog_interface__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface", b"cancel", b"()V", false,
)

///|
/// Cancels the dialog, invoking the `OnCancelListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#cancel()>
pub fn DialogInterface::cancel(self : DialogInterface) -> Unit {
  m_dialog_interface__cancel.invoke_void_0(self.0)
}

///|
let m_dialog_interface__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface", b"dismiss", b"()V", false,
)

///|
/// Dismisses the dialog, invoking the `OnDismissListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#dismiss()>
pub fn DialogInterface::dismiss(self : DialogInterface) -> Unit {
  m_dialog_interface__dismiss.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogInterface::cast(
  obj : T,
) -> DialogInterface? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface`.
pub fn DialogInterface::implement(
  cancel? : () -> Unit raise?,
  dismiss? : () -> Unit raise?,
) -> DialogInterface raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/DialogInterface"],
    (__sig, _args) => {
      if __sig == "cancel()V" {
        match cancel {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "dismiss()V" {
        match dismiss {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  DialogInterface::from_jobject(__proxy)
}
