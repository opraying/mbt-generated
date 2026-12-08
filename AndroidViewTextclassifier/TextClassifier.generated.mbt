///|
/// java: android.view.textclassifier.TextClassifier
/// shell: name only
pub struct TextClassifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextClassifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextClassifier with fn from_jobject(obj) {
  TextClassifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextClassifier with fn static_class_name() {
  Some(b"android/view/textclassifier/TextClassifier")
}

///|
pub impl Eq for TextClassifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextClassifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextClassifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextClassifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextClassifier with Eq::{equal, not_equal}

///|
pub extend TextClassifier with Hash::{hash_combine, hash}

///|
pub extend TextClassifier with Show::{output, to_string}

///|
pub impl @debug.Debug for TextClassifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextClassifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextClassifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextClassifier {
  fn as_text_classifier(Self) -> TextClassifier
}

///|
pub impl IsTextClassifier for TextClassifier with fn as_text_classifier(self) {
  self
}

///|
pub extend TextClassifier with IsTextClassifier::{as_text_classifier}
