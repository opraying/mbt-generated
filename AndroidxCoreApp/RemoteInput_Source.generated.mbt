///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteInput.Source>
/// java: androidx.core.app.RemoteInput$Source
pub struct RemoteInput_Source(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteInput_Source with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput_Source with fn from_jobject(obj) {
  RemoteInput_Source(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput_Source with fn static_class_name() {
  Some(b"androidx/core/app/RemoteInput$Source")
}

///|
pub impl Eq for RemoteInput_Source with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteInput_Source with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteInput_Source with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteInput_Source with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteInput_Source with Eq::{equal, not_equal}

///|
pub extend RemoteInput_Source with Hash::{hash_combine, hash}

///|
pub extend RemoteInput_Source with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteInput_Source with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteInput_Source",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteInput_Source with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteInput_Source {
  fn as_remote_input_source(Self) -> RemoteInput_Source
}

///|
pub impl IsRemoteInput_Source for RemoteInput_Source with fn as_remote_input_source(
  self,
) {
  self
}

///|
pub extend RemoteInput_Source with IsRemoteInput_Source::{
  as_remote_input_source,
}

///|
pub impl @JavaLang.IsObject for RemoteInput_Source with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteInput_Source with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RemoteInput_Source with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RemoteInput_Source with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteInput_Source::cast(
  obj : T,
) -> RemoteInput_Source? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.RemoteInput$Source.annotationType`.
pub fn RemoteInput_Source::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RemoteInput_Source raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/RemoteInput$Source"],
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
  RemoteInput_Source::from_jobject(__proxy)
}
