///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.SingleMimeType>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$SingleMimeType
pub struct ActivityResultContracts_PickVisualMedia_SingleMimeType(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_SingleMimeType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$SingleMimeType",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_SingleMimeType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_SingleMimeType {
  fn as_activity_result_contracts_pick_visual_media_single_mime_type(Self) -> ActivityResultContracts_PickVisualMedia_SingleMimeType
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_SingleMimeType for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn as_activity_result_contracts_pick_visual_media_single_mime_type(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with IsActivityResultContracts_PickVisualMedia_SingleMimeType::{
  as_activity_result_contracts_pick_visual_media_single_mime_type,
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_VisualMediaType for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn as_activity_result_contracts_pick_visual_media_visual_media_type(
  self,
) {
  ActivityResultContracts_PickVisualMedia_VisualMediaType::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with IsActivityResultContracts_PickVisualMedia_VisualMediaType::{
  as_activity_result_contracts_pick_visual_media_visual_media_type,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_SingleMimeType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_SingleMimeType with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_pick_visual_media_single_mime_type__mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$SingleMimeType",
  b"getMimeType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.SingleMimeType#getMimeType()>
pub fn ActivityResultContracts_PickVisualMedia_SingleMimeType::mime_type(
  self : ActivityResultContracts_PickVisualMedia_SingleMimeType,
) -> String {
  let value = m_activity_result_contracts_pick_visual_media_single_mime_type__mime_type.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_activity_result_contracts_pick_visual_media_single_mime_type__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$SingleMimeType",
  b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.SingleMimeType#SingleMimeType(java.lang.String)>
pub fn ActivityResultContracts_PickVisualMedia_SingleMimeType::new(
  mime_type : String,
) -> ActivityResultContracts_PickVisualMedia_SingleMimeType {
  let args = m_activity_result_contracts_pick_visual_media_single_mime_type__new.borrow_args(
    1,
  )
  args.set_string(0, mime_type)
  let made = m_activity_result_contracts_pick_visual_media_single_mime_type__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_pick_visual_media_single_mime_type__new.release_args()
  match made {
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_SingleMimeType::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_SingleMimeType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_SingleMimeType::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_SingleMimeType? {
  @JniRuntime.cast(obj.as_jobject())
}
