///|
/// Constants related to a media item, including `Cursor` column names
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns>
/// java: android.provider.CloudMediaProviderContract$MediaColumns
pub struct CloudMediaProviderContract_MediaColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_MediaColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_MediaColumns with fn from_jobject(
  obj,
) {
  CloudMediaProviderContract_MediaColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_MediaColumns with fn static_class_name() {
  Some(b"android/provider/CloudMediaProviderContract$MediaColumns")
}

///|
pub impl Eq for CloudMediaProviderContract_MediaColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProviderContract_MediaColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProviderContract_MediaColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProviderContract_MediaColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProviderContract_MediaColumns with Eq::{equal, not_equal}

///|
pub extend CloudMediaProviderContract_MediaColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CloudMediaProviderContract_MediaColumns with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CloudMediaProviderContract_MediaColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CloudMediaProviderContract_MediaColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProviderContract_MediaColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloudMediaProviderContract_MediaColumns {
  fn as_cloud_media_provider_contract_media_columns(Self) -> CloudMediaProviderContract_MediaColumns
}

///|
pub impl IsCloudMediaProviderContract_MediaColumns for CloudMediaProviderContract_MediaColumns with fn as_cloud_media_provider_contract_media_columns(
  self,
) {
  self
}

///|
pub extend CloudMediaProviderContract_MediaColumns with IsCloudMediaProviderContract_MediaColumns::{
  as_cloud_media_provider_contract_media_columns,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProviderContract_MediaColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProviderContract_MediaColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#DATE_TAKEN_MILLIS>
pub const CloudMediaProviderContract_MediaColumns_DATE_TAKEN_MILLIS : String = "date_taken_millis"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#DURATION_MILLIS>
pub const CloudMediaProviderContract_MediaColumns_DURATION_MILLIS : String = "duration_millis"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#HEIGHT>
pub const CloudMediaProviderContract_MediaColumns_HEIGHT : String = "height"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#ID>
pub const CloudMediaProviderContract_MediaColumns_ID : String = "id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#IS_FAVORITE>
pub const CloudMediaProviderContract_MediaColumns_IS_FAVORITE : String = "is_favorite"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#MEDIA_STORE_URI>
pub const CloudMediaProviderContract_MediaColumns_MEDIA_STORE_URI : String = "media_store_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#MIME_TYPE>
pub const CloudMediaProviderContract_MediaColumns_MIME_TYPE : String = "mime_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#ORIENTATION>
pub const CloudMediaProviderContract_MediaColumns_ORIENTATION : String = "orientation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#SIZE_BYTES>
pub const CloudMediaProviderContract_MediaColumns_SIZE_BYTES : String = "size_bytes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#STANDARD_MIME_TYPE_EXTENSION>
pub const CloudMediaProviderContract_MediaColumns_STANDARD_MIME_TYPE_EXTENSION : String = "standard_mime_type_extension"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#STANDARD_MIME_TYPE_EXTENSION_ANIMATED_WEBP>
pub const CloudMediaProviderContract_MediaColumns_STANDARD_MIME_TYPE_EXTENSION_ANIMATED_WEBP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#STANDARD_MIME_TYPE_EXTENSION_GIF>
pub const CloudMediaProviderContract_MediaColumns_STANDARD_MIME_TYPE_EXTENSION_GIF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#STANDARD_MIME_TYPE_EXTENSION_MOTION_PHOTO>
pub const CloudMediaProviderContract_MediaColumns_STANDARD_MIME_TYPE_EXTENSION_MOTION_PHOTO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#STANDARD_MIME_TYPE_EXTENSION_NONE>
pub const CloudMediaProviderContract_MediaColumns_STANDARD_MIME_TYPE_EXTENSION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#SYNC_GENERATION>
pub const CloudMediaProviderContract_MediaColumns_SYNC_GENERATION : String = "sync_generation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.MediaColumns#WIDTH>
pub const CloudMediaProviderContract_MediaColumns_WIDTH : String = "width"

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProviderContract_MediaColumns::cast(
  obj : T,
) -> CloudMediaProviderContract_MediaColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
