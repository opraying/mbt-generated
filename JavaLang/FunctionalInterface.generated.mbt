///|
/// Docs: <https://developer.android.com/reference/java/lang/FunctionalInterface>
/// java: java.lang.FunctionalInterface
pub struct FunctionalInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FunctionalInterface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FunctionalInterface with fn from_jobject(
  obj,
) {
  FunctionalInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for FunctionalInterface with fn static_class_name() {
  Some(b"java/lang/FunctionalInterface")
}

///|
pub impl Eq for FunctionalInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FunctionalInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FunctionalInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FunctionalInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FunctionalInterface with Eq::{equal, not_equal}

///|
pub extend FunctionalInterface with Hash::{hash_combine, hash}

///|
pub extend FunctionalInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for FunctionalInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FunctionalInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FunctionalInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunctionalInterface {
  fn as_functional_interface(Self) -> FunctionalInterface
}

///|
pub impl IsFunctionalInterface for FunctionalInterface with fn as_functional_interface(
  self,
) {
  self
}

///|
pub extend FunctionalInterface with IsFunctionalInterface::{
  as_functional_interface,
}

///|
pub impl IsObject for FunctionalInterface with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend FunctionalInterface with IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for FunctionalInterface with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend FunctionalInterface with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] FunctionalInterface::cast(
  obj : T,
) -> FunctionalInterface? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.FunctionalInterface.annotationType`.
pub fn FunctionalInterface::implement(
  annotation_type : () -> Class[@JniRuntime.JObject]? raise?,
) -> FunctionalInterface raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/FunctionalInterface"], (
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
  FunctionalInterface::from_jobject(__proxy)
}
