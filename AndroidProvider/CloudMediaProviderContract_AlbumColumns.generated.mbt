///|
/// Constants related to an album item, including `Cursor` column names
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.AlbumColumns>
/// java: android.provider.CloudMediaProviderContract$AlbumColumns
pub struct CloudMediaProviderContract_AlbumColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_AlbumColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_AlbumColumns with fn from_jobject(
  obj,
) {
  CloudMediaProviderContract_AlbumColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProviderContract_AlbumColumns with fn static_class_name() {
  Some(b"android/provider/CloudMediaProviderContract$AlbumColumns")
}

///|
pub impl Eq for CloudMediaProviderContract_AlbumColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProviderContract_AlbumColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProviderContract_AlbumColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProviderContract_AlbumColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProviderContract_AlbumColumns with Eq::{equal, not_equal}

///|
pub extend CloudMediaProviderContract_AlbumColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CloudMediaProviderContract_AlbumColumns with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CloudMediaProviderContract_AlbumColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CloudMediaProviderContract_AlbumColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProviderContract_AlbumColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloudMediaProviderContract_AlbumColumns {
  fn as_cloud_media_provider_contract_album_columns(Self) -> CloudMediaProviderContract_AlbumColumns
}

///|
pub impl IsCloudMediaProviderContract_AlbumColumns for CloudMediaProviderContract_AlbumColumns with fn as_cloud_media_provider_contract_album_columns(
  self,
) {
  self
}

///|
pub extend CloudMediaProviderContract_AlbumColumns with IsCloudMediaProviderContract_AlbumColumns::{
  as_cloud_media_provider_contract_album_columns,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProviderContract_AlbumColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProviderContract_AlbumColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.AlbumColumns#DATE_TAKEN_MILLIS>
pub const CloudMediaProviderContract_AlbumColumns_DATE_TAKEN_MILLIS : String = "date_taken_millis"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.AlbumColumns#DISPLAY_NAME>
pub const CloudMediaProviderContract_AlbumColumns_DISPLAY_NAME : String = "display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.AlbumColumns#ID>
pub const CloudMediaProviderContract_AlbumColumns_ID : String = "id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.AlbumColumns#MEDIA_COUNT>
pub const CloudMediaProviderContract_AlbumColumns_MEDIA_COUNT : String = "album_media_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProviderContract.AlbumColumns#MEDIA_COVER_ID>
pub const CloudMediaProviderContract_AlbumColumns_MEDIA_COVER_ID : String = "album_media_cover_id"

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProviderContract_AlbumColumns::cast(
  obj : T,
) -> CloudMediaProviderContract_AlbumColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
