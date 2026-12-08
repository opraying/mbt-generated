///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ExperimentalProtoLayoutExtensionApi>
/// java: androidx.wear.protolayout.expression.ExperimentalProtoLayoutExtensionApi
pub struct ExperimentalProtoLayoutExtensionApi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalProtoLayoutExtensionApi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalProtoLayoutExtensionApi with fn from_jobject(
  obj,
) {
  ExperimentalProtoLayoutExtensionApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalProtoLayoutExtensionApi with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/ExperimentalProtoLayoutExtensionApi",
  )
}

///|
pub impl Eq for ExperimentalProtoLayoutExtensionApi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalProtoLayoutExtensionApi with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalProtoLayoutExtensionApi with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalProtoLayoutExtensionApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalProtoLayoutExtensionApi with Eq::{equal, not_equal}

///|
pub extend ExperimentalProtoLayoutExtensionApi with Hash::{hash_combine, hash}

///|
pub extend ExperimentalProtoLayoutExtensionApi with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalProtoLayoutExtensionApi with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExperimentalProtoLayoutExtensionApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalProtoLayoutExtensionApi with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalProtoLayoutExtensionApi {
  fn as_experimental_proto_layout_extension_api(Self) -> ExperimentalProtoLayoutExtensionApi
}

///|
pub impl IsExperimentalProtoLayoutExtensionApi for ExperimentalProtoLayoutExtensionApi with fn as_experimental_proto_layout_extension_api(
  self,
) {
  self
}

///|
pub extend ExperimentalProtoLayoutExtensionApi with IsExperimentalProtoLayoutExtensionApi::{
  as_experimental_proto_layout_extension_api,
}

///|
pub impl @JavaLang.IsObject for ExperimentalProtoLayoutExtensionApi with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalProtoLayoutExtensionApi with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalProtoLayoutExtensionApi with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalProtoLayoutExtensionApi with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalProtoLayoutExtensionApi::cast(
  obj : T,
) -> ExperimentalProtoLayoutExtensionApi? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.ExperimentalProtoLayoutExtensionApi.annotationType`.
pub fn ExperimentalProtoLayoutExtensionApi::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalProtoLayoutExtensionApi raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/ExperimentalProtoLayoutExtensionApi",
    ],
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
  ExperimentalProtoLayoutExtensionApi::from_jobject(__proxy)
}
