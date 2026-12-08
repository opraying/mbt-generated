///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.BoxBackgroundMode>
/// java: com.google.android.material.textfield.TextInputLayout$BoxBackgroundMode
pub struct TextInputLayout_BoxBackgroundMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_BoxBackgroundMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_BoxBackgroundMode with fn from_jobject(
  obj,
) {
  TextInputLayout_BoxBackgroundMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout_BoxBackgroundMode with fn static_class_name() {
  Some(
    b"com/google/android/material/textfield/TextInputLayout$BoxBackgroundMode",
  )
}

///|
pub impl Eq for TextInputLayout_BoxBackgroundMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextInputLayout_BoxBackgroundMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextInputLayout_BoxBackgroundMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextInputLayout_BoxBackgroundMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextInputLayout_BoxBackgroundMode with Eq::{equal, not_equal}

///|
pub extend TextInputLayout_BoxBackgroundMode with Hash::{hash_combine, hash}

///|
pub extend TextInputLayout_BoxBackgroundMode with Show::{output, to_string}

///|
pub impl @debug.Debug for TextInputLayout_BoxBackgroundMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TextInputLayout_BoxBackgroundMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextInputLayout_BoxBackgroundMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextInputLayout_BoxBackgroundMode {
  fn as_text_input_layout_box_background_mode(Self) -> TextInputLayout_BoxBackgroundMode
}

///|
pub impl IsTextInputLayout_BoxBackgroundMode for TextInputLayout_BoxBackgroundMode with fn as_text_input_layout_box_background_mode(
  self,
) {
  self
}

///|
pub extend TextInputLayout_BoxBackgroundMode with IsTextInputLayout_BoxBackgroundMode::{
  as_text_input_layout_box_background_mode,
}

///|
pub impl @JavaLang.IsObject for TextInputLayout_BoxBackgroundMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextInputLayout_BoxBackgroundMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TextInputLayout_BoxBackgroundMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TextInputLayout_BoxBackgroundMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TextInputLayout_BoxBackgroundMode::cast(
  obj : T,
) -> TextInputLayout_BoxBackgroundMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.textfield.TextInputLayout$BoxBackgroundMode.annotationType`.
pub fn TextInputLayout_BoxBackgroundMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TextInputLayout_BoxBackgroundMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/textfield/TextInputLayout$BoxBackgroundMode"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  TextInputLayout_BoxBackgroundMode::from_jobject(__proxy)
}
