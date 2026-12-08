///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiClassifier>
/// java: android.icu.text.BidiClassifier
pub struct BidiClassifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BidiClassifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BidiClassifier with fn from_jobject(obj) {
  BidiClassifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for BidiClassifier with fn static_class_name() {
  Some(b"android/icu/text/BidiClassifier")
}

///|
pub impl Eq for BidiClassifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BidiClassifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BidiClassifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BidiClassifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BidiClassifier with Eq::{equal, not_equal}

///|
pub extend BidiClassifier with Hash::{hash_combine, hash}

///|
pub extend BidiClassifier with Show::{output, to_string}

///|
pub impl @debug.Debug for BidiClassifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BidiClassifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BidiClassifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsBidiClassifier {
  fn as_bidi_classifier(Self) -> BidiClassifier
}

///|
pub impl IsBidiClassifier for BidiClassifier with fn as_bidi_classifier(self) {
  self
}

///|
pub extend BidiClassifier with IsBidiClassifier::{as_bidi_classifier}

///|
pub impl @JavaLang.IsObject for BidiClassifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BidiClassifier with @JavaLang.IsObject::{as_object}

///|
let m_bidi_classifier__classify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiClassifier", b"classify", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiClassifier#classify(int)>
pub fn BidiClassifier::classify(
  self : BidiClassifier,
  c : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_classifier__classify.invoke_i32_i32(self.0, c)
  value
}

///|
pub fn BidiClassifier::classify_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_classifier__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiClassifier", b"getContext", b"()Ljava/lang/Object;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiClassifier#getContext()>
pub fn BidiClassifier::context(
  self : BidiClassifier,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_classifier__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn BidiClassifier::context_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_classifier__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiClassifier", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiClassifier#BidiClassifier(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BidiClassifier::new(
  context : T,
) -> BidiClassifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_bidi_classifier__new.invoke_new_obj(
    context.as_object().as_jobject(),
  )
  match made {
    Some(obj) => BidiClassifier::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BidiClassifier::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BidiClassifier::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_classifier__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiClassifier", b"setContext", b"(Ljava/lang/Object;)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiClassifier#setContext(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BidiClassifier::set_context(
  self : BidiClassifier,
  context : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi_classifier__set_context.invoke_void_obj(
    self.0,
    context.as_object().as_jobject(),
  )
}

///|
pub fn BidiClassifier::set_context_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] BidiClassifier::cast(
  obj : T,
) -> BidiClassifier? {
  @JniRuntime.cast(obj.as_jobject())
}
