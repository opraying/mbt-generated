///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities.Builder>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$MediaCapabilities$Builder
pub struct ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Builder",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder {
  fn as_activity_result_contracts_pick_visual_media_media_capabilities_builder(
    Self,
  ) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn as_activity_result_contracts_pick_visual_media_media_capabilities_builder(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with IsActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::{
  as_activity_result_contracts_pick_visual_media_media_capabilities_builder,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_pick_visual_media_media_capabilities_builder__add_supported_hdr_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Builder",
  b"addSupportedHdrType", b"(I)Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities.Builder#addSupportedHdrType(int)>
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::add_supported_hdr_type(
  self : ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder,
  hdr_type : Int32,
) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder {
  let value = m_activity_result_contracts_pick_visual_media_media_capabilities_builder__add_supported_hdr_type.invoke_obj_i32(
    self.0,
    hdr_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_activity_result_contracts_pick_visual_media_media_capabilities_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Builder",
  b"build", b"()Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities.Builder#build()>
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::build(
  self : ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder,
) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities {
  let value = m_activity_result_contracts_pick_visual_media_media_capabilities_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_MediaCapabilities::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_MediaCapabilities::from_jobject(
        obj,
      )
  }
}

///|
let m_activity_result_contracts_pick_visual_media_media_capabilities_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities.Builder#Builder()>
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::new() -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder {
  let made = m_activity_result_contracts_pick_visual_media_media_capabilities_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
