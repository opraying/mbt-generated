///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$MediaCapabilities
pub struct ActivityResultContracts_PickVisualMedia_MediaCapabilities(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_MediaCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_MediaCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_MediaCapabilities {
  fn as_activity_result_contracts_pick_visual_media_media_capabilities(Self) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_MediaCapabilities for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn as_activity_result_contracts_pick_visual_media_media_capabilities(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with IsActivityResultContracts_PickVisualMedia_MediaCapabilities::{
  as_activity_result_contracts_pick_visual_media_media_capabilities,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_MediaCapabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_MediaCapabilities with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_pick_visual_media_media_capabilities__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities",
  b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#Companion>
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities::get_companion() -> ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion {
  match
    f_activity_result_contracts_pick_visual_media_media_capabilities__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_MediaCapabilities_Companion::from_jobject(
        obj,
      )
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#TYPE_DOLBY_VISION>
pub const ActivityResultContracts_PickVisualMedia_MediaCapabilities_TYPE_DOLBY_VISION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#TYPE_HDR10>
pub const ActivityResultContracts_PickVisualMedia_MediaCapabilities_TYPE_HDR10 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#TYPE_HDR10_PLUS>
pub const ActivityResultContracts_PickVisualMedia_MediaCapabilities_TYPE_HDR10_PLUS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#TYPE_HLG10>
pub const ActivityResultContracts_PickVisualMedia_MediaCapabilities_TYPE_HLG10 : Int32 = 0

///|
let m_activity_result_contracts_pick_visual_media_media_capabilities__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#MediaCapabilities()>
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities::new() -> ActivityResultContracts_PickVisualMedia_MediaCapabilities {
  let made = m_activity_result_contracts_pick_visual_media_media_capabilities__new.invoke_new_0()
  match made {
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_MediaCapabilities::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_MediaCapabilities::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_pick_visual_media_media_capabilities__supported_hdr_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities",
  b"getSupportedHdrTypes", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.MediaCapabilities#getSupportedHdrTypes()>
pub fn ActivityResultContracts_PickVisualMedia_MediaCapabilities::supported_hdr_types(
  self : ActivityResultContracts_PickVisualMedia_MediaCapabilities,
) -> @JavaUtil.Set[@JavaLang.Integer] {
  let value = m_activity_result_contracts_pick_visual_media_media_capabilities__supported_hdr_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_MediaCapabilities::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_MediaCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
