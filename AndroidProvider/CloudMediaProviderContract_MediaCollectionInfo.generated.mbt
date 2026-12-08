///|
/// Constants related to a media collection
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaCollectionInfo>
/// java: android.provider.CloudMediaProviderContract$MediaCollectionInfo
pub struct CloudMediaProviderContract_MediaCollectionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_MediaCollectionInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_MediaCollectionInfo with fn from_jobject(
  obj,
) {
  CloudMediaProviderContract_MediaCollectionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_MediaCollectionInfo with fn static_class_name() {
  Some(b"android/provider/CloudMediaProviderContract$MediaCollectionInfo")
}

///|
pub impl Eq for CloudMediaProviderContract_MediaCollectionInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProviderContract_MediaCollectionInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProviderContract_MediaCollectionInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with Eq::{
  equal,
  not_equal,
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CloudMediaProviderContract_MediaCollectionInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CloudMediaProviderContract_MediaCollectionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCloudMediaProviderContract_MediaCollectionInfo {
  fn as_cloud_media_provider_contract_media_collection_info(Self) -> CloudMediaProviderContract_MediaCollectionInfo
}

///|
pub impl IsCloudMediaProviderContract_MediaCollectionInfo for CloudMediaProviderContract_MediaCollectionInfo with fn as_cloud_media_provider_contract_media_collection_info(
  self,
) {
  self
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with IsCloudMediaProviderContract_MediaCollectionInfo::{
  as_cloud_media_provider_contract_media_collection_info,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProviderContract_MediaCollectionInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProviderContract_MediaCollectionInfo with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaCollectionInfo#ACCOUNT_CONFIGURATION_INTENT>
pub const CloudMediaProviderContract_MediaCollectionInfo_ACCOUNT_CONFIGURATION_INTENT : String = "account_configuration_intent"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaCollectionInfo#ACCOUNT_NAME>
pub const CloudMediaProviderContract_MediaCollectionInfo_ACCOUNT_NAME : String = "account_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaCollectionInfo#LAST_MEDIA_SYNC_GENERATION>
pub const CloudMediaProviderContract_MediaCollectionInfo_LAST_MEDIA_SYNC_GENERATION : String = "last_media_sync_generation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaCollectionInfo#MEDIA_COLLECTION_ID>
pub const CloudMediaProviderContract_MediaCollectionInfo_MEDIA_COLLECTION_ID : String = "media_collection_id"

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProviderContract_MediaCollectionInfo::cast(
  obj : T,
) -> CloudMediaProviderContract_MediaCollectionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
