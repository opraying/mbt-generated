///|
/// This class is used to make a sanitized copy of an `Intent`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer>
/// java: androidx.core.content.IntentSanitizer
pub struct IntentSanitizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSanitizer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSanitizer with fn from_jobject(obj) {
  IntentSanitizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSanitizer with fn static_class_name() {
  Some(b"androidx/core/content/IntentSanitizer")
}

///|
pub impl Eq for IntentSanitizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSanitizer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSanitizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSanitizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSanitizer with Eq::{equal, not_equal}

///|
pub extend IntentSanitizer with Hash::{hash_combine, hash}

///|
pub extend IntentSanitizer with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSanitizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSanitizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSanitizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSanitizer {
  fn as_intent_sanitizer(Self) -> IntentSanitizer
}

///|
pub impl IsIntentSanitizer for IntentSanitizer with fn as_intent_sanitizer(self) {
  self
}

///|
pub extend IntentSanitizer with IsIntentSanitizer::{as_intent_sanitizer}

///|
pub impl @JavaLang.IsObject for IntentSanitizer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSanitizer with @JavaLang.IsObject::{as_object}

///|
let m_intent_sanitizer__sanitize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer", b"sanitize", b"(Landroid/content/Intent;Landroidx/core/util/Consumer;)Landroid/content/Intent;",
  false,
)

///|
/// This method sanitizes the given intent.
/// signature: (Landroid/content/Intent;Landroidx/core/util/Consumer<Ljava/lang/String;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer#sanitize(android.content.Intent,%20androidx.core.util.Consumer)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidxCoreUtil.IsConsumer] IntentSanitizer::sanitize(
  self : IntentSanitizer,
  in_ : T0,
  penalty : T1,
) -> @AndroidContent.Intent {
  let value = m_intent_sanitizer__sanitize.invoke_obj_obj_obj(
    self.0,
    in_.as_intent().as_jobject(),
    penalty.as_consumer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer__sanitize_by_filtering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer", b"sanitizeByFiltering", b"(Landroid/content/Intent;)Landroid/content/Intent;",
  false,
)

///|
/// Convenient method for filtering unwanted members from the input intent and log it.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer#sanitizeByFiltering(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] IntentSanitizer::sanitize_by_filtering(
  self : IntentSanitizer,
  in_ : T,
) -> @AndroidContent.Intent {
  let value = m_intent_sanitizer__sanitize_by_filtering.invoke_obj_obj(
    self.0,
    in_.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer__sanitize_by_throwing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer", b"sanitizeByThrowing", b"(Landroid/content/Intent;)Landroid/content/Intent;",
  false,
)

///|
/// Convenient method for throwing a SecurityException when unwanted members of the input intent is encountered.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer#sanitizeByThrowing(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] IntentSanitizer::sanitize_by_throwing(
  self : IntentSanitizer,
  in_ : T,
) -> @AndroidContent.Intent {
  let value = m_intent_sanitizer__sanitize_by_throwing.invoke_obj_obj(
    self.0,
    in_.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSanitizer::cast(
  obj : T,
) -> IntentSanitizer? {
  @JniRuntime.cast(obj.as_jobject())
}
