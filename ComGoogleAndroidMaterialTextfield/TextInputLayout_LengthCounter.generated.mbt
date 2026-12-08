///|
/// Interface definition for a length counter.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.LengthCounter>
/// java: com.google.android.material.textfield.TextInputLayout$LengthCounter
pub struct TextInputLayout_LengthCounter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_LengthCounter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_LengthCounter with fn from_jobject(
  obj,
) {
  TextInputLayout_LengthCounter(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_LengthCounter with fn static_class_name() {
  Some(b"com/google/android/material/textfield/TextInputLayout$LengthCounter")
}

///|
pub impl Eq for TextInputLayout_LengthCounter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextInputLayout_LengthCounter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextInputLayout_LengthCounter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextInputLayout_LengthCounter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextInputLayout_LengthCounter with Eq::{equal, not_equal}

///|
pub extend TextInputLayout_LengthCounter with Hash::{hash_combine, hash}

///|
pub extend TextInputLayout_LengthCounter with Show::{output, to_string}

///|
pub impl @debug.Debug for TextInputLayout_LengthCounter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextInputLayout_LengthCounter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextInputLayout_LengthCounter with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextInputLayout_LengthCounter {
  fn as_text_input_layout_length_counter(Self) -> TextInputLayout_LengthCounter
}

///|
pub impl IsTextInputLayout_LengthCounter for TextInputLayout_LengthCounter with fn as_text_input_layout_length_counter(
  self,
) {
  self
}

///|
pub extend TextInputLayout_LengthCounter with IsTextInputLayout_LengthCounter::{
  as_text_input_layout_length_counter,
}

///|
pub impl @JavaLang.IsObject for TextInputLayout_LengthCounter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextInputLayout_LengthCounter with @JavaLang.IsObject::{as_object}

///|
let m_text_input_layout_length_counter__count_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout$LengthCounter", b"countLength",
  b"(Landroid/text/Editable;)I", false,
)

///|
/// Counts the length of the text and returns it.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.LengthCounter#countLength(android.text.Editable)>
pub fn[T : @AndroidText.IsEditable] TextInputLayout_LengthCounter::count_length(
  self : TextInputLayout_LengthCounter,
  text : T?,
) -> Int32 {
  let held0 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_editable().as_jobject()
  }
  let value = m_text_input_layout_length_counter__count_length.invoke_i32_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TextInputLayout_LengthCounter::cast(
  obj : T,
) -> TextInputLayout_LengthCounter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.textfield.TextInputLayout$LengthCounter.countLength`.
pub fn TextInputLayout_LengthCounter::implement(
  count_length : (@AndroidText.Editable?) -> Int32 raise?,
) -> TextInputLayout_LengthCounter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/textfield/TextInputLayout$LengthCounter"],
    (__sig, __args) => {
      if __sig == "countLength(Landroid/text/Editable;)I" &&
        __args.length() >= 1 {
        let __a0 : @AndroidText.Editable? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
        }
        Some(@JniRuntime.box_int(count_length(__a0)))
      } else {
        None
      }
    },
  )
  TextInputLayout_LengthCounter::from_jobject(__proxy)
}
