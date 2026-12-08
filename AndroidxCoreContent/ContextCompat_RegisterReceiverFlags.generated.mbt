///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat.RegisterReceiverFlags>
/// java: androidx.core.content.ContextCompat$RegisterReceiverFlags
pub struct ContextCompat_RegisterReceiverFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextCompat_RegisterReceiverFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextCompat_RegisterReceiverFlags with fn from_jobject(
  obj,
) {
  ContextCompat_RegisterReceiverFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextCompat_RegisterReceiverFlags with fn static_class_name() {
  Some(b"androidx/core/content/ContextCompat$RegisterReceiverFlags")
}

///|
pub impl Eq for ContextCompat_RegisterReceiverFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextCompat_RegisterReceiverFlags with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextCompat_RegisterReceiverFlags with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextCompat_RegisterReceiverFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextCompat_RegisterReceiverFlags with Eq::{equal, not_equal}

///|
pub extend ContextCompat_RegisterReceiverFlags with Hash::{hash_combine, hash}

///|
pub extend ContextCompat_RegisterReceiverFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextCompat_RegisterReceiverFlags with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContextCompat_RegisterReceiverFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContextCompat_RegisterReceiverFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextCompat_RegisterReceiverFlags {
  fn as_context_compat_register_receiver_flags(Self) -> ContextCompat_RegisterReceiverFlags
}

///|
pub impl IsContextCompat_RegisterReceiverFlags for ContextCompat_RegisterReceiverFlags with fn as_context_compat_register_receiver_flags(
  self,
) {
  self
}

///|
pub extend ContextCompat_RegisterReceiverFlags with IsContextCompat_RegisterReceiverFlags::{
  as_context_compat_register_receiver_flags,
}

///|
pub impl @JavaLang.IsObject for ContextCompat_RegisterReceiverFlags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextCompat_RegisterReceiverFlags with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ContextCompat_RegisterReceiverFlags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ContextCompat_RegisterReceiverFlags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ContextCompat_RegisterReceiverFlags::cast(
  obj : T,
) -> ContextCompat_RegisterReceiverFlags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.content.ContextCompat$RegisterReceiverFlags.annotationType`.
pub fn ContextCompat_RegisterReceiverFlags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ContextCompat_RegisterReceiverFlags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/content/ContextCompat$RegisterReceiverFlags"],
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
  ContextCompat_RegisterReceiverFlags::from_jobject(__proxy)
}
