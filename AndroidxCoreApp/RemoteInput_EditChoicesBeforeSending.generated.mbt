///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteInput.EditChoicesBeforeSending>
/// java: androidx.core.app.RemoteInput$EditChoicesBeforeSending
pub struct RemoteInput_EditChoicesBeforeSending(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteInput_EditChoicesBeforeSending with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput_EditChoicesBeforeSending with fn from_jobject(
  obj,
) {
  RemoteInput_EditChoicesBeforeSending(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput_EditChoicesBeforeSending with fn static_class_name() {
  Some(b"androidx/core/app/RemoteInput$EditChoicesBeforeSending")
}

///|
pub impl Eq for RemoteInput_EditChoicesBeforeSending with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteInput_EditChoicesBeforeSending with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteInput_EditChoicesBeforeSending with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteInput_EditChoicesBeforeSending with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteInput_EditChoicesBeforeSending with Eq::{equal, not_equal}

///|
pub extend RemoteInput_EditChoicesBeforeSending with Hash::{hash_combine, hash}

///|
pub extend RemoteInput_EditChoicesBeforeSending with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteInput_EditChoicesBeforeSending with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteInput_EditChoicesBeforeSending",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteInput_EditChoicesBeforeSending with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteInput_EditChoicesBeforeSending {
  fn as_remote_input_edit_choices_before_sending(Self) -> RemoteInput_EditChoicesBeforeSending
}

///|
pub impl IsRemoteInput_EditChoicesBeforeSending for RemoteInput_EditChoicesBeforeSending with fn as_remote_input_edit_choices_before_sending(
  self,
) {
  self
}

///|
pub extend RemoteInput_EditChoicesBeforeSending with IsRemoteInput_EditChoicesBeforeSending::{
  as_remote_input_edit_choices_before_sending,
}

///|
pub impl @JavaLang.IsObject for RemoteInput_EditChoicesBeforeSending with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteInput_EditChoicesBeforeSending with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RemoteInput_EditChoicesBeforeSending with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RemoteInput_EditChoicesBeforeSending with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteInput_EditChoicesBeforeSending::cast(
  obj : T,
) -> RemoteInput_EditChoicesBeforeSending? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.RemoteInput$EditChoicesBeforeSending.annotationType`.
pub fn RemoteInput_EditChoicesBeforeSending::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RemoteInput_EditChoicesBeforeSending raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/RemoteInput$EditChoicesBeforeSending"],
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
  RemoteInput_EditChoicesBeforeSending::from_jobject(__proxy)
}
