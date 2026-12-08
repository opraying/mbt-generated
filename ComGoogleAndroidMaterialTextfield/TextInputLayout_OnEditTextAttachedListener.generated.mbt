///|
/// Callback interface invoked when the view's `EditText` is attached, or from #addOnEditTextAttachedListener(OnEditTextAttachedListener)} if the edit text is already present.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.OnEditTextAttachedListener>
/// java: com.google.android.material.textfield.TextInputLayout$OnEditTextAttachedListener
pub struct TextInputLayout_OnEditTextAttachedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_OnEditTextAttachedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_OnEditTextAttachedListener with fn from_jobject(
  obj,
) {
  TextInputLayout_OnEditTextAttachedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_OnEditTextAttachedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener",
  )
}

///|
pub impl Eq for TextInputLayout_OnEditTextAttachedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TextInputLayout_OnEditTextAttachedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextInputLayout_OnEditTextAttachedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TextInputLayout_OnEditTextAttachedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TextInputLayout_OnEditTextAttachedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTextInputLayout_OnEditTextAttachedListener {
  fn as_text_input_layout_on_edit_text_attached_listener(Self) -> TextInputLayout_OnEditTextAttachedListener
}

///|
pub impl IsTextInputLayout_OnEditTextAttachedListener for TextInputLayout_OnEditTextAttachedListener with fn as_text_input_layout_on_edit_text_attached_listener(
  self,
) {
  self
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with IsTextInputLayout_OnEditTextAttachedListener::{
  as_text_input_layout_on_edit_text_attached_listener,
}

///|
pub impl @JavaLang.IsObject for TextInputLayout_OnEditTextAttachedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextInputLayout_OnEditTextAttachedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_text_input_layout_on_edit_text_attached_listener__on_edit_text_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener",
  b"onEditTextAttached", b"(Lcom/google/android/material/textfield/TextInputLayout;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.OnEditTextAttachedListener#onEditTextAttached(com.google.android.material.textfield.TextInputLayout)>
pub fn[T : IsTextInputLayout] TextInputLayout_OnEditTextAttachedListener::on_edit_text_attached(
  self : TextInputLayout_OnEditTextAttachedListener,
  textInputLayout : T,
) -> Unit {
  m_text_input_layout_on_edit_text_attached_listener__on_edit_text_attached.invoke_void_obj(
    self.0,
    textInputLayout.as_text_input_layout().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextInputLayout_OnEditTextAttachedListener::cast(
  obj : T,
) -> TextInputLayout_OnEditTextAttachedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.textfield.TextInputLayout$OnEditTextAttachedListener.onEditTextAttached`.
pub fn TextInputLayout_OnEditTextAttachedListener::implement(
  on_edit_text_attached : (TextInputLayout) -> Unit raise?,
) -> TextInputLayout_OnEditTextAttachedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onEditTextAttached(Lcom/google/android/material/textfield/TextInputLayout;)V" &&
        __args.length() >= 1 {
        let __a0 : TextInputLayout = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            TextInputLayout::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => TextInputLayout::from_jobject(obj)
        }
        on_edit_text_attached(__a0)
        None
      } else {
        None
      }
    },
  )
  TextInputLayout_OnEditTextAttachedListener::from_jobject(__proxy)
}
