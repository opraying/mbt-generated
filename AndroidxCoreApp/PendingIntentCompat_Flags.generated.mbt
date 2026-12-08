///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat.Flags>
/// java: androidx.core.app.PendingIntentCompat$Flags
pub struct PendingIntentCompat_Flags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PendingIntentCompat_Flags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PendingIntentCompat_Flags with fn from_jobject(
  obj,
) {
  PendingIntentCompat_Flags(obj)
}

///|
pub impl @JniRuntime.JavaObject for PendingIntentCompat_Flags with fn static_class_name() {
  Some(b"androidx/core/app/PendingIntentCompat$Flags")
}

///|
pub impl Eq for PendingIntentCompat_Flags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PendingIntentCompat_Flags with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PendingIntentCompat_Flags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PendingIntentCompat_Flags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PendingIntentCompat_Flags with Eq::{equal, not_equal}

///|
pub extend PendingIntentCompat_Flags with Hash::{hash_combine, hash}

///|
pub extend PendingIntentCompat_Flags with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingIntentCompat_Flags with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingIntentCompat_Flags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PendingIntentCompat_Flags with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingIntentCompat_Flags {
  fn as_pending_intent_compat_flags(Self) -> PendingIntentCompat_Flags
}

///|
pub impl IsPendingIntentCompat_Flags for PendingIntentCompat_Flags with fn as_pending_intent_compat_flags(
  self,
) {
  self
}

///|
pub extend PendingIntentCompat_Flags with IsPendingIntentCompat_Flags::{
  as_pending_intent_compat_flags,
}

///|
pub impl @JavaLang.IsObject for PendingIntentCompat_Flags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PendingIntentCompat_Flags with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for PendingIntentCompat_Flags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend PendingIntentCompat_Flags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingIntentCompat_Flags::cast(
  obj : T,
) -> PendingIntentCompat_Flags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.PendingIntentCompat$Flags.annotationType`.
pub fn PendingIntentCompat_Flags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> PendingIntentCompat_Flags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/PendingIntentCompat$Flags"],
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
  PendingIntentCompat_Flags::from_jobject(__proxy)
}
