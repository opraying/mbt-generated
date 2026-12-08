///|
/// Defines the contract between a cloud media provider and the OS.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract>
/// java: android.provider.CloudMediaProviderContract
pub struct CloudMediaProviderContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract with fn from_jobject(
  obj,
) {
  CloudMediaProviderContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract with fn static_class_name() {
  Some(b"android/provider/CloudMediaProviderContract")
}

///|
pub impl Eq for CloudMediaProviderContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProviderContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProviderContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProviderContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProviderContract with Eq::{equal, not_equal}

///|
pub extend CloudMediaProviderContract with Hash::{hash_combine, hash}

///|
pub extend CloudMediaProviderContract with Show::{output, to_string}

///|
pub impl @debug.Debug for CloudMediaProviderContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CloudMediaProviderContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProviderContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloudMediaProviderContract {
  fn as_cloud_media_provider_contract(Self) -> CloudMediaProviderContract
}

///|
pub impl IsCloudMediaProviderContract for CloudMediaProviderContract with fn as_cloud_media_provider_contract(
  self,
) {
  self
}

///|
pub extend CloudMediaProviderContract with IsCloudMediaProviderContract::{
  as_cloud_media_provider_contract,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProviderContract with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProviderContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_ALBUM_ID>
pub const CloudMediaProviderContract_EXTRA_ALBUM_ID : String = "android.provider.extra.ALBUM_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_LOOPING_PLAYBACK_ENABLED>
pub const CloudMediaProviderContract_EXTRA_LOOPING_PLAYBACK_ENABLED : String = "android.provider.extra.LOOPING_PLAYBACK_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_MEDIA_COLLECTION_ID>
pub const CloudMediaProviderContract_EXTRA_MEDIA_COLLECTION_ID : String = "android.provider.extra.MEDIA_COLLECTION_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_PAGE_SIZE>
pub const CloudMediaProviderContract_EXTRA_PAGE_SIZE : String = "android.provider.extra.PAGE_SIZE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_PAGE_TOKEN>
pub const CloudMediaProviderContract_EXTRA_PAGE_TOKEN : String = "android.provider.extra.PAGE_TOKEN"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_PREVIEW_THUMBNAIL>
pub const CloudMediaProviderContract_EXTRA_PREVIEW_THUMBNAIL : String = "android.provider.extra.PREVIEW_THUMBNAIL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_SURFACE_CONTROLLER_AUDIO_MUTE_ENABLED>
pub const CloudMediaProviderContract_EXTRA_SURFACE_CONTROLLER_AUDIO_MUTE_ENABLED : String = "android.provider.extra.SURFACE_CONTROLLER_AUDIO_MUTE_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#EXTRA_SYNC_GENERATION>
pub const CloudMediaProviderContract_EXTRA_SYNC_GENERATION : String = "android.provider.extra.SYNC_GENERATION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#MANAGE_CLOUD_MEDIA_PROVIDERS_PERMISSION>
pub const CloudMediaProviderContract_MANAGE_CLOUD_MEDIA_PROVIDERS_PERMISSION : String = "com.android.providers.media.permission.MANAGE_CLOUD_MEDIA_PROVIDERS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract#PROVIDER_INTERFACE>
pub const CloudMediaProviderContract_PROVIDER_INTERFACE : String = "android.content.action.CLOUD_MEDIA_PROVIDER"

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProviderContract::cast(
  obj : T,
) -> CloudMediaProviderContract? {
  @JniRuntime.cast(obj.as_jobject())
}
