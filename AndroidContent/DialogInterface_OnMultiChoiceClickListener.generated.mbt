///|
/// Interface used to allow the creator of a dialog to run some code when an item in a multi-choice dialog is clicked.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnMultiChoiceClickListener>
/// java: android.content.DialogInterface$OnMultiChoiceClickListener
pub struct DialogInterface_OnMultiChoiceClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnMultiChoiceClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnMultiChoiceClickListener with fn from_jobject(
  obj,
) {
  DialogInterface_OnMultiChoiceClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogInterface_OnMultiChoiceClickListener with fn static_class_name() {
  Some(b"android/content/DialogInterface$OnMultiChoiceClickListener")
}

///|
pub impl Eq for DialogInterface_OnMultiChoiceClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DialogInterface_OnMultiChoiceClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogInterface_OnMultiChoiceClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DialogInterface_OnMultiChoiceClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DialogInterface_OnMultiChoiceClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDialogInterface_OnMultiChoiceClickListener {
  fn as_dialog_interface_on_multi_choice_click_listener(Self) -> DialogInterface_OnMultiChoiceClickListener
}

///|
pub impl IsDialogInterface_OnMultiChoiceClickListener for DialogInterface_OnMultiChoiceClickListener with fn as_dialog_interface_on_multi_choice_click_listener(
  self,
) {
  self
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with IsDialogInterface_OnMultiChoiceClickListener::{
  as_dialog_interface_on_multi_choice_click_listener,
}

///|
pub impl @JavaLang.IsObject for DialogInterface_OnMultiChoiceClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogInterface_OnMultiChoiceClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dialog_interface_on_multi_choice_click_listener__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/DialogInterface$OnMultiChoiceClickListener", b"onClick", b"(Landroid/content/DialogInterface;IZ)V",
  false,
)

///|
/// This method will be invoked when an item in the dialog is clicked.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface.OnMultiChoiceClickListener#onClick(android.content.DialogInterface,%20int,%20boolean)>
pub fn[T : IsDialogInterface] DialogInterface_OnMultiChoiceClickListener::on_click(
  self : DialogInterface_OnMultiChoiceClickListener,
  dialog : T,
  which : Int32,
  is_checked : Bool,
) -> Unit {
  let args = m_dialog_interface_on_multi_choice_click_listener__on_click.borrow_args(
    3,
  )
  let held0 = dialog.as_dialog_interface().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, which)
  args.set_bool(2, is_checked)
  m_dialog_interface_on_multi_choice_click_listener__on_click.invoke_void(
    self.0,
    args,
  )
  m_dialog_interface_on_multi_choice_click_listener__on_click.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogInterface_OnMultiChoiceClickListener::cast(
  obj : T,
) -> DialogInterface_OnMultiChoiceClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.DialogInterface$OnMultiChoiceClickListener.onClick`.
pub fn DialogInterface_OnMultiChoiceClickListener::implement(
  on_click : (DialogInterface?, Int32, Bool) -> Unit raise?,
) -> DialogInterface_OnMultiChoiceClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/DialogInterface$OnMultiChoiceClickListener"],
    (__sig, __args) => {
      if __sig == "onClick(Landroid/content/DialogInterface;IZ)V" &&
        __args.length() >= 3 {
        let __a0 : DialogInterface? = match __args[0] {
          None => None
          Some(obj) => Some(DialogInterface::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_bool(__args[2])
        on_click(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  DialogInterface_OnMultiChoiceClickListener::from_jobject(__proxy)
}
