///|
/// Helper for accessing features in `android.app.Dialog` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/app/DialogCompat>
/// java: androidx.core.app.DialogCompat
pub struct DialogCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogCompat with fn from_jobject(obj) {
  DialogCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogCompat with fn static_class_name() {
  Some(b"androidx/core/app/DialogCompat")
}

///|
pub impl Eq for DialogCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogCompat with Eq::{equal, not_equal}

///|
pub extend DialogCompat with Hash::{hash_combine, hash}

///|
pub extend DialogCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogCompat with fn to_repr(self) {
  @debug.Repr::opaque_("DialogCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DialogCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogCompat {
  fn as_dialog_compat(Self) -> DialogCompat
}

///|
pub impl IsDialogCompat for DialogCompat with fn as_dialog_compat(self) {
  self
}

///|
pub extend DialogCompat with IsDialogCompat::{as_dialog_compat}

///|
pub impl @JavaLang.IsObject for DialogCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogCompat with @JavaLang.IsObject::{as_object}

///|
let m_dialog_compat__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/DialogCompat", b"requireViewById", b"(Landroid/app/Dialog;I)Landroid/view/View;",
  true,
)

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// Docs: <https://developer.android.com/reference/androidx/core/app/DialogCompat#requireViewById(android.app.Dialog,%20int)>
pub fn[T : @AndroidApp.IsDialog] DialogCompat::require_view_by_id(
  dialog : T,
  id : Int32,
) -> @AndroidView.View {
  let args = m_dialog_compat__require_view_by_id.borrow_args(2)
  let held0 = dialog.as_dialog().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_dialog_compat__require_view_by_id.invoke_static_obj(args)
  m_dialog_compat__require_view_by_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogCompat::cast(obj : T) -> DialogCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
