///|
/// Docs: <https://developer.android.com/reference/java/lang/Override>
/// java: java.lang.Override
pub struct Override(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Override with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Override with fn from_jobject(obj) {
  Override(obj)
}

///|
pub impl @JniRuntime.JavaObject for Override with fn static_class_name() {
  Some(b"java/lang/Override")
}

///|
pub impl Eq for Override with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Override with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Override with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Override with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Override with Eq::{equal, not_equal}

///|
pub extend Override with Hash::{hash_combine, hash}

///|
pub extend Override with Show::{output, to_string}

///|
pub impl @debug.Debug for Override with fn to_repr(self) {
  @debug.Repr::opaque_("Override", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Override with @debug.Debug::{to_repr}

///|
pub(open) trait IsOverride {
  fn as_override(Self) -> Override
}

///|
pub impl IsOverride for Override with fn as_override(self) {
  self
}

///|
pub extend Override with IsOverride::{as_override}

///|
pub impl IsObject for Override with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Override with IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Override with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Override with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] Override::cast(obj : T) -> Override? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.Override.annotationType`.
pub fn Override::implement(
  annotation_type : () -> Class[@JniRuntime.JObject]? raise?,
) -> Override raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Override"], (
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
  Override::from_jobject(__proxy)
}
