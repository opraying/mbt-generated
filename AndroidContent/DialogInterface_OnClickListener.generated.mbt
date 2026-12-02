/// Interface used to allow the creator of a dialog to run some code when an item on the dialog is clicked.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnClickListener>
/// java: android.content.DialogInterface$OnClickListener
pub struct DialogInterface_OnClickListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DialogInterface_OnClickListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DialogInterface_OnClickListener with from_jobject(obj) {
  DialogInterface_OnClickListener(obj)
}

pub impl @JniRuntime.JavaObject for DialogInterface_OnClickListener with static_class_name() {
  Some(b"android/content/DialogInterface$OnClickListener")
}

pub impl Eq for DialogInterface_OnClickListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DialogInterface_OnClickListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DialogInterface_OnClickListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DialogInterface_OnClickListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DialogInterface_OnClickListener with Eq::{equal, not_equal}

pub extend DialogInterface_OnClickListener with Hash::{hash_combine, hash}

pub extend DialogInterface_OnClickListener with Show::{output, to_string}

pub impl @debug.Debug for DialogInterface_OnClickListener with to_repr(self) {
  @debug.Repr::opaque_("DialogInterface_OnClickListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend DialogInterface_OnClickListener with @debug.Debug::{to_repr}

pub(open) trait IsDialogInterface_OnClickListener {
  as_dialog_interface_on_click_listener(Self) -> DialogInterface_OnClickListener
}

pub impl IsDialogInterface_OnClickListener for DialogInterface_OnClickListener with as_dialog_interface_on_click_listener(self) {
  self
}

pub extend DialogInterface_OnClickListener with IsDialogInterface_OnClickListener::{as_dialog_interface_on_click_listener}

pub impl @JavaLang.IsObject for DialogInterface_OnClickListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DialogInterface_OnClickListener with @JavaLang.IsObject::{as_object}

let m_dialog_interface_on_click_listener__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/DialogInterface$OnClickListener", b"onClick", b"(Landroid/content/DialogInterface;I)V", false)
/// This method will be invoked when a button in the dialog is clicked.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnClickListener#onClick(android.content.DialogInterface,%20int)>
pub fn[T : IsDialogInterface] DialogInterface_OnClickListener::on_click(self : DialogInterface_OnClickListener, dialog : T, which : Int) -> Unit {
  let args = m_dialog_interface_on_click_listener__on_click.borrow_args(2)
  let held0 = dialog.as_dialog_interface().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, which)
  m_dialog_interface_on_click_listener__on_click.invoke_void(self.0, args)
  m_dialog_interface_on_click_listener__on_click.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] DialogInterface_OnClickListener::cast(obj : T) -> DialogInterface_OnClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface$OnClickListener.onClick`.
pub fn DialogInterface_OnClickListener::implement(on_click : (DialogInterface?, Int) -> Unit raise?) -> DialogInterface_OnClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/content/DialogInterface$OnClickListener"], (__sig, __args) => {
    if __sig == "onClick(Landroid/content/DialogInterface;I)V" && __args.length() >= 2 {
      let __a0 : DialogInterface? = match __args[0] {
        None => None
        Some(obj) => Some(DialogInterface::from_jobject(obj))
      }
      let __a1 = @JniRuntime.unbox_int(__args[1])
      on_click(__a0, __a1)
      None
    } else {
      None
    }
  })
  DialogInterface_OnClickListener::from_jobject(__proxy)
}

