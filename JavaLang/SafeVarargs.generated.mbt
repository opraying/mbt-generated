///|
/// Docs: <https://developer.android.com/reference/java/lang/SafeVarargs>
/// java: java.lang.SafeVarargs
pub struct SafeVarargs(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SafeVarargs with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SafeVarargs with fn from_jobject(obj) {
  SafeVarargs(obj)
}

///|
pub impl @JniRuntime.JavaObject for SafeVarargs with fn static_class_name() {
  Some(b"java/lang/SafeVarargs")
}

///|
pub impl Eq for SafeVarargs with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SafeVarargs with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SafeVarargs with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SafeVarargs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SafeVarargs with Eq::{equal, not_equal}

///|
pub extend SafeVarargs with Hash::{hash_combine, hash}

///|
pub extend SafeVarargs with Show::{output, to_string}

///|
pub impl @debug.Debug for SafeVarargs with fn to_repr(self) {
  @debug.Repr::opaque_("SafeVarargs", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SafeVarargs with @debug.Debug::{to_repr}

///|
pub(open) trait IsSafeVarargs {
  fn as_safe_varargs(Self) -> SafeVarargs
}

///|
pub impl IsSafeVarargs for SafeVarargs with fn as_safe_varargs(self) {
  self
}

///|
pub extend SafeVarargs with IsSafeVarargs::{as_safe_varargs}

///|
pub impl IsObject for SafeVarargs with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend SafeVarargs with IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for SafeVarargs with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend SafeVarargs with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] SafeVarargs::cast(obj : T) -> SafeVarargs? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.SafeVarargs.annotationType`.
pub fn SafeVarargs::implement(
  annotation_type : () -> Class[@JniRuntime.JObject]? raise?,
) -> SafeVarargs raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/SafeVarargs"], (
    __sig,
    _args,
  ) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  SafeVarargs::from_jobject(__proxy)
}
