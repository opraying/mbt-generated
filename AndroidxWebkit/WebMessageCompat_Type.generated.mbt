///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat.Type>
/// java: androidx.webkit.WebMessageCompat$Type
pub struct WebMessageCompat_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebMessageCompat_Type with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebMessageCompat_Type with fn from_jobject(
  obj,
) {
  WebMessageCompat_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebMessageCompat_Type with fn static_class_name() {
  Some(b"androidx/webkit/WebMessageCompat$Type")
}

///|
pub impl Eq for WebMessageCompat_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebMessageCompat_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebMessageCompat_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebMessageCompat_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebMessageCompat_Type with Eq::{equal, not_equal}

///|
pub extend WebMessageCompat_Type with Hash::{hash_combine, hash}

///|
pub extend WebMessageCompat_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for WebMessageCompat_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebMessageCompat_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebMessageCompat_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebMessageCompat_Type {
  fn as_web_message_compat_type(Self) -> WebMessageCompat_Type
}

///|
pub impl IsWebMessageCompat_Type for WebMessageCompat_Type with fn as_web_message_compat_type(
  self,
) {
  self
}

///|
pub extend WebMessageCompat_Type with IsWebMessageCompat_Type::{
  as_web_message_compat_type,
}

///|
pub impl @JavaLang.IsObject for WebMessageCompat_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebMessageCompat_Type with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebMessageCompat_Type with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebMessageCompat_Type with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebMessageCompat_Type::cast(
  obj : T,
) -> WebMessageCompat_Type? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebMessageCompat$Type.annotationType`.
pub fn WebMessageCompat_Type::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebMessageCompat_Type raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebMessageCompat$Type"],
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
  WebMessageCompat_Type::from_jobject(__proxy)
}
