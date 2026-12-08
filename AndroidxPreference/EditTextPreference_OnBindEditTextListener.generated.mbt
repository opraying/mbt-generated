///|
/// Interface definition for a callback to be invoked when the corresponding dialog view for this preference is bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference.OnBindEditTextListener>
/// java: androidx.preference.EditTextPreference$OnBindEditTextListener
pub struct EditTextPreference_OnBindEditTextListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditTextPreference_OnBindEditTextListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreference_OnBindEditTextListener with fn from_jobject(
  obj,
) {
  EditTextPreference_OnBindEditTextListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreference_OnBindEditTextListener with fn static_class_name() {
  Some(b"androidx/preference/EditTextPreference$OnBindEditTextListener")
}

///|
pub impl Eq for EditTextPreference_OnBindEditTextListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EditTextPreference_OnBindEditTextListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditTextPreference_OnBindEditTextListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditTextPreference_OnBindEditTextListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditTextPreference_OnBindEditTextListener with Eq::{equal, not_equal}

///|
pub extend EditTextPreference_OnBindEditTextListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EditTextPreference_OnBindEditTextListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EditTextPreference_OnBindEditTextListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EditTextPreference_OnBindEditTextListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EditTextPreference_OnBindEditTextListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsEditTextPreference_OnBindEditTextListener {
  fn as_edit_text_preference_on_bind_edit_text_listener(Self) -> EditTextPreference_OnBindEditTextListener
}

///|
pub impl IsEditTextPreference_OnBindEditTextListener for EditTextPreference_OnBindEditTextListener with fn as_edit_text_preference_on_bind_edit_text_listener(
  self,
) {
  self
}

///|
pub extend EditTextPreference_OnBindEditTextListener with IsEditTextPreference_OnBindEditTextListener::{
  as_edit_text_preference_on_bind_edit_text_listener,
}

///|
pub impl @JavaLang.IsObject for EditTextPreference_OnBindEditTextListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditTextPreference_OnBindEditTextListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_edit_text_preference_on_bind_edit_text_listener__on_bind_edit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference$OnBindEditTextListener", b"onBindEditText",
  b"(Landroid/widget/EditText;)V", false,
)

///|
/// Called when the dialog view for this preference has been bound, allowing you to customize the `EditText` displayed in the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference.OnBindEditTextListener#onBindEditText(android.widget.EditText)>
pub fn[T : @AndroidWidget.IsEditText] EditTextPreference_OnBindEditTextListener::on_bind_edit_text(
  self : EditTextPreference_OnBindEditTextListener,
  edit_text : T,
) -> Unit {
  m_edit_text_preference_on_bind_edit_text_listener__on_bind_edit_text.invoke_void_obj(
    self.0,
    edit_text.as_edit_text().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] EditTextPreference_OnBindEditTextListener::cast(
  obj : T,
) -> EditTextPreference_OnBindEditTextListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.EditTextPreference$OnBindEditTextListener.onBindEditText`.
pub fn EditTextPreference_OnBindEditTextListener::implement(
  on_bind_edit_text : (@AndroidWidget.EditText) -> Unit raise?,
) -> EditTextPreference_OnBindEditTextListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/EditTextPreference$OnBindEditTextListener"],
    (__sig, __args) => {
      if __sig == "onBindEditText(Landroid/widget/EditText;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidWidget.EditText = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidWidget.EditText::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidWidget.EditText::from_jobject(obj)
        }
        on_bind_edit_text(__a0)
        None
      } else {
        None
      }
    },
  )
  EditTextPreference_OnBindEditTextListener::from_jobject(__proxy)
}
