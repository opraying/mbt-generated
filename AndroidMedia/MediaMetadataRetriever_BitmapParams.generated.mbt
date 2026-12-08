///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever.BitmapParams>
/// java: android.media.MediaMetadataRetriever$BitmapParams
pub struct MediaMetadataRetriever_BitmapParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaMetadataRetriever_BitmapParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadataRetriever_BitmapParams with fn from_jobject(
  obj,
) {
  MediaMetadataRetriever_BitmapParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadataRetriever_BitmapParams with fn static_class_name() {
  Some(b"android/media/MediaMetadataRetriever$BitmapParams")
}

///|
pub impl Eq for MediaMetadataRetriever_BitmapParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaMetadataRetriever_BitmapParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaMetadataRetriever_BitmapParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaMetadataRetriever_BitmapParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaMetadataRetriever_BitmapParams with Eq::{equal, not_equal}

///|
pub extend MediaMetadataRetriever_BitmapParams with Hash::{hash_combine, hash}

///|
pub extend MediaMetadataRetriever_BitmapParams with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaMetadataRetriever_BitmapParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaMetadataRetriever_BitmapParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaMetadataRetriever_BitmapParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaMetadataRetriever_BitmapParams {
  fn as_media_metadata_retriever_bitmap_params(Self) -> MediaMetadataRetriever_BitmapParams
}

///|
pub impl IsMediaMetadataRetriever_BitmapParams for MediaMetadataRetriever_BitmapParams with fn as_media_metadata_retriever_bitmap_params(
  self,
) {
  self
}

///|
pub extend MediaMetadataRetriever_BitmapParams with IsMediaMetadataRetriever_BitmapParams::{
  as_media_metadata_retriever_bitmap_params,
}

///|
pub impl @JavaLang.IsObject for MediaMetadataRetriever_BitmapParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaMetadataRetriever_BitmapParams with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_metadata_retriever_bitmap_params__actual_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever$BitmapParams", b"getActualConfig", b"()Landroid/graphics/Bitmap$Config;",
  false,
)

///|
/// Get the actual bitmap config used to decode the bitmap after the decoding.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever.BitmapParams#getActualConfig()>
pub fn MediaMetadataRetriever_BitmapParams::actual_config(
  self : MediaMetadataRetriever_BitmapParams,
) -> @AndroidGraphics.Bitmap_Config raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever_bitmap_params__actual_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap_Config::from_jobject(obj)
  }
}

///|
pub fn MediaMetadataRetriever_BitmapParams::actual_config_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever_bitmap_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever$BitmapParams", b"<init>", b"()V", false,
)

///|
/// Create a default BitmapParams object.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever.BitmapParams#BitmapParams()>
pub fn MediaMetadataRetriever_BitmapParams::new() -> MediaMetadataRetriever_BitmapParams raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_media_metadata_retriever_bitmap_params__new.invoke_new_0()
  match made {
    Some(obj) => MediaMetadataRetriever_BitmapParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaMetadataRetriever_BitmapParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn MediaMetadataRetriever_BitmapParams::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever_bitmap_params__preferred_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever$BitmapParams", b"getPreferredConfig", b"()Landroid/graphics/Bitmap$Config;",
  false,
)

///|
/// Retrieve the preferred bitmap config in the params.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever.BitmapParams#getPreferredConfig()>
pub fn MediaMetadataRetriever_BitmapParams::preferred_config(
  self : MediaMetadataRetriever_BitmapParams,
) -> @AndroidGraphics.Bitmap_Config raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever_bitmap_params__preferred_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap_Config::from_jobject(obj)
  }
}

///|
pub fn MediaMetadataRetriever_BitmapParams::preferred_config_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever_bitmap_params__set_preferred_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever$BitmapParams", b"setPreferredConfig", b"(Landroid/graphics/Bitmap$Config;)V",
  false,
)

///|
/// Set the preferred bitmap config for the decoder to decode into.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever.BitmapParams#setPreferredConfig(android.graphics.Bitmap.Config)>
pub fn[T : @AndroidGraphics.IsBitmap_Config] MediaMetadataRetriever_BitmapParams::set_preferred_config(
  self : MediaMetadataRetriever_BitmapParams,
  config : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_metadata_retriever_bitmap_params__set_preferred_config.invoke_void_obj(
    self.0,
    config.as_bitmap_config().as_jobject(),
  )
}

///|
pub fn MediaMetadataRetriever_BitmapParams::set_preferred_config_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaMetadataRetriever_BitmapParams::cast(
  obj : T,
) -> MediaMetadataRetriever_BitmapParams? {
  @JniRuntime.cast(obj.as_jobject())
}
