///|
/// Interface used to allow the creator of a dialog to run some code when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnShowListener>
/// java: android.content.DialogInterface$OnShowListener
pub struct DialogInterface_OnShowListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnShowListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnShowListener with fn from_jobject(
  obj,
) {
  DialogInterface_OnShowListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnShowListener with fn static_class_name() {
  Some(b"android/content/DialogInterface$OnShowListener")
}

///|
pub impl Eq for DialogInterface_OnShowListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogInterface_OnShowListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogInterface_OnShowListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogInterface_OnShowListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogInterface_OnShowListener with Eq::{equal, not_equal}

///|
pub extend DialogInterface_OnShowListener with Hash::{hash_combine, hash}

///|
pub extend DialogInterface_OnShowListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogInterface_OnShowListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogInterface_OnShowListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogInterface_OnShowListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogInterface_OnShowListener {
  fn as_dialog_interface_on_show_listener(Self) -> DialogInterface_OnShowListener
}

///|
pub impl IsDialogInterface_OnShowListener for DialogInterface_OnShowListener with fn as_dialog_interface_on_show_listener(
  self,
) {
  self
}

///|
pub extend DialogInterface_OnShowListener with IsDialogInterface_OnShowListener::{
  as_dialog_interface_on_show_listener,
}

///|
pub impl @JavaLang.IsObject for DialogInterface_OnShowListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogInterface_OnShowListener with @JavaLang.IsObject::{as_object}

///|
let m_dialog_interface_on_show_listener__on_show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface$OnShowListener", b"onShow", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// This method will be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnShowListener#onShow(android.content.DialogInterface)>
pub fn[T : IsDialogInterface] DialogInterface_OnShowListener::on_show(
  self : DialogInterface_OnShowListener,
  dialog : T,
) -> Unit {
  m_dialog_interface_on_show_listener__on_show.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogInterface_OnShowListener::cast(
  obj : T,
) -> DialogInterface_OnShowListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface$OnShowListener.onShow`.
pub fn DialogInterface_OnShowListener::implement(
  on_show : (DialogInterface?) -> Unit raise?,
) -> DialogInterface_OnShowListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/DialogInterface$OnShowListener"],
    (__sig, __args) => {
      if __sig == "onShow(Landroid/content/DialogInterface;)V" &&
        __args.length() >= 1 {
        let __a0 : DialogInterface? = match __args[0] {
          None => None
          Some(obj) => Some(DialogInterface::from_jobject(obj))
        }
        on_show(__a0)
        None
      } else {
        None
      }
    },
  )
  DialogInterface_OnShowListener::from_jobject(__proxy)
}
