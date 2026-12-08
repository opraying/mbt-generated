///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputValidation>
/// java: java.io.ObjectInputValidation
pub struct ObjectInputValidation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectInputValidation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectInputValidation with fn from_jobject(
  obj,
) {
  ObjectInputValidation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectInputValidation with fn static_class_name() {
  Some(b"java/io/ObjectInputValidation")
}

///|
pub impl Eq for ObjectInputValidation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectInputValidation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectInputValidation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectInputValidation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectInputValidation with Eq::{equal, not_equal}

///|
pub extend ObjectInputValidation with Hash::{hash_combine, hash}

///|
pub extend ObjectInputValidation with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectInputValidation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectInputValidation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectInputValidation with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectInputValidation {
  fn as_object_input_validation(Self) -> ObjectInputValidation
}

///|
pub impl IsObjectInputValidation for ObjectInputValidation with fn as_object_input_validation(
  self,
) {
  self
}

///|
pub extend ObjectInputValidation with IsObjectInputValidation::{
  as_object_input_validation,
}

///|
pub impl @JavaLang.IsObject for ObjectInputValidation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectInputValidation with @JavaLang.IsObject::{as_object}

///|
let m_object_input_validation__validate_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputValidation", b"validateObject", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputValidation#validateObject()>
pub fn ObjectInputValidation::validate_object(
  self : ObjectInputValidation,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_validation__validate_object.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectInputValidation::cast(
  obj : T,
) -> ObjectInputValidation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.ObjectInputValidation.validateObject`.
pub fn ObjectInputValidation::implement(
  validate_object : () -> Unit raise?,
) -> ObjectInputValidation raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/ObjectInputValidation"], (
    __sig,
    _args,
  ) => {
    if __sig == "validateObject()V" {
      validate_object()
      None
    } else {
      None
    }
  })
  ObjectInputValidation::from_jobject(__proxy)
}
