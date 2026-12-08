///|
/// Callback interface invoked when the view's end icon changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.OnEndIconChangedListener>
/// java: com.google.android.material.textfield.TextInputLayout$OnEndIconChangedListener
pub struct TextInputLayout_OnEndIconChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_OnEndIconChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_OnEndIconChangedListener with fn from_jobject(
  obj,
) {
  TextInputLayout_OnEndIconChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_OnEndIconChangedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener",
  )
}

///|
pub impl Eq for TextInputLayout_OnEndIconChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TextInputLayout_OnEndIconChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextInputLayout_OnEndIconChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextInputLayout_OnEndIconChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextInputLayout_OnEndIconChangedListener with Eq::{equal, not_equal}

///|
pub extend TextInputLayout_OnEndIconChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TextInputLayout_OnEndIconChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TextInputLayout_OnEndIconChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TextInputLayout_OnEndIconChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextInputLayout_OnEndIconChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextInputLayout_OnEndIconChangedListener {
  fn as_text_input_layout_on_end_icon_changed_listener(Self) -> TextInputLayout_OnEndIconChangedListener
}

///|
pub impl IsTextInputLayout_OnEndIconChangedListener for TextInputLayout_OnEndIconChangedListener with fn as_text_input_layout_on_end_icon_changed_listener(
  self,
) {
  self
}

///|
pub extend TextInputLayout_OnEndIconChangedListener with IsTextInputLayout_OnEndIconChangedListener::{
  as_text_input_layout_on_end_icon_changed_listener,
}

///|
pub impl @JavaLang.IsObject for TextInputLayout_OnEndIconChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextInputLayout_OnEndIconChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_text_input_layout_on_end_icon_changed_listener__on_end_icon_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener",
  b"onEndIconChanged", b"(Lcom/google/android/material/textfield/TextInputLayout;I)V",
  false,
)

///|
/// Called when the end icon changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.OnEndIconChangedListener#onEndIconChanged(com.google.android.material.textfield.TextInputLayout,%20int)>
pub fn[T : IsTextInputLayout] TextInputLayout_OnEndIconChangedListener::on_end_icon_changed(
  self : TextInputLayout_OnEndIconChangedListener,
  text_input_layout : T,
  previous_icon : Int32,
) -> Unit {
  m_text_input_layout_on_end_icon_changed_listener__on_end_icon_changed.invoke_void_obj_i32(
    self.0,
    text_input_layout.as_text_input_layout().as_jobject(),
    previous_icon,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextInputLayout_OnEndIconChangedListener::cast(
  obj : T,
) -> TextInputLayout_OnEndIconChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.textfield.TextInputLayout$OnEndIconChangedListener.onEndIconChanged`.
pub fn TextInputLayout_OnEndIconChangedListener::implement(
  on_end_icon_changed : (TextInputLayout, Int32) -> Unit raise?,
) -> TextInputLayout_OnEndIconChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onEndIconChanged(Lcom/google/android/material/textfield/TextInputLayout;I)V" &&
        __args.length() >= 2 {
        let __a0 : TextInputLayout = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            TextInputLayout::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => TextInputLayout::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_end_icon_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  TextInputLayout_OnEndIconChangedListener::from_jobject(__proxy)
}
