///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities.Companion.HdrType>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$MediaCapabilities$Companion$HdrType
pub struct ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType(
    obj,
  )
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Companion$HdrType",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType {
  fn as_activity_result_contracts_pick_visual_media_media_capabilities_companion_hdr_type(
    Self,
  ) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn as_activity_result_contracts_pick_visual_media_media_capabilities_companion_hdr_type(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with IsActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType::{
  as_activity_result_contracts_pick_visual_media_media_capabilities_companion_hdr_type,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$MediaCapabilities$Companion$HdrType.annotationType`.
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Companion$HdrType",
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
  ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion_HdrType::from_jobject(
    __proxy,
  )
}
