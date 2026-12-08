///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat.AutoSizeTextType>
/// java: androidx.core.widget.TextViewCompat$AutoSizeTextType
pub struct TextViewCompat_AutoSizeTextType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextViewCompat_AutoSizeTextType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextViewCompat_AutoSizeTextType with fn from_jobject(
  obj,
) {
  TextViewCompat_AutoSizeTextType(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextViewCompat_AutoSizeTextType with fn static_class_name() {
  Some(b"androidx/core/widget/TextViewCompat$AutoSizeTextType")
}

///|
pub impl Eq for TextViewCompat_AutoSizeTextType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextViewCompat_AutoSizeTextType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextViewCompat_AutoSizeTextType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextViewCompat_AutoSizeTextType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextViewCompat_AutoSizeTextType with Eq::{equal, not_equal}

///|
pub extend TextViewCompat_AutoSizeTextType with Hash::{hash_combine, hash}

///|
pub extend TextViewCompat_AutoSizeTextType with Show::{output, to_string}

///|
pub impl @debug.Debug for TextViewCompat_AutoSizeTextType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextViewCompat_AutoSizeTextType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextViewCompat_AutoSizeTextType with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextViewCompat_AutoSizeTextType {
  fn as_text_view_compat_auto_size_text_type(Self) -> TextViewCompat_AutoSizeTextType
}

///|
pub impl IsTextViewCompat_AutoSizeTextType for TextViewCompat_AutoSizeTextType with fn as_text_view_compat_auto_size_text_type(
  self,
) {
  self
}

///|
pub extend TextViewCompat_AutoSizeTextType with IsTextViewCompat_AutoSizeTextType::{
  as_text_view_compat_auto_size_text_type,
}

///|
pub impl @JavaLang.IsObject for TextViewCompat_AutoSizeTextType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextViewCompat_AutoSizeTextType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TextViewCompat_AutoSizeTextType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TextViewCompat_AutoSizeTextType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TextViewCompat_AutoSizeTextType::cast(
  obj : T,
) -> TextViewCompat_AutoSizeTextType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.TextViewCompat$AutoSizeTextType.annotationType`.
pub fn TextViewCompat_AutoSizeTextType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TextViewCompat_AutoSizeTextType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/TextViewCompat$AutoSizeTextType"],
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
  TextViewCompat_AutoSizeTextType::from_jobject(__proxy)
}
