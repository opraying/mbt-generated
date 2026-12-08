///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Serial>
/// java: java.io.Serial
pub struct Serial(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Serial with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Serial with fn from_jobject(obj) {
  Serial(obj)
}

///|
pub impl @JniRuntime.JavaObject for Serial with fn static_class_name() {
  Some(b"java/io/Serial")
}

///|
pub impl Eq for Serial with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Serial with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Serial with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Serial with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Serial with Eq::{equal, not_equal}

///|
pub extend Serial with Hash::{hash_combine, hash}

///|
pub extend Serial with Show::{output, to_string}

///|
pub impl @debug.Debug for Serial with fn to_repr(self) {
  @debug.Repr::opaque_("Serial", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Serial with @debug.Debug::{to_repr}

///|
pub(open) trait IsSerial {
  fn as_serial(Self) -> Serial
}

///|
pub impl IsSerial for Serial with fn as_serial(self) {
  self
}

///|
pub extend Serial with IsSerial::{as_serial}

///|
pub impl @JavaLang.IsObject for Serial with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Serial with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Serial with fn as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Serial with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] Serial::cast(obj : T) -> Serial? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.Serial.annotationType`.
pub fn Serial::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> Serial raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/Serial"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  Serial::from_jobject(__proxy)
}
