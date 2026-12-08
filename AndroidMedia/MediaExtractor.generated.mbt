///|
/// MediaExtractor facilitates extraction of demuxed, typically encoded, media data from a data source.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor>
/// java: android.media.MediaExtractor
pub struct MediaExtractor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaExtractor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaExtractor with fn from_jobject(obj) {
  MediaExtractor(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaExtractor with fn static_class_name() {
  Some(b"android/media/MediaExtractor")
}

///|
pub impl Eq for MediaExtractor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaExtractor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaExtractor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaExtractor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaExtractor with Eq::{equal, not_equal}

///|
pub extend MediaExtractor with Hash::{hash_combine, hash}

///|
pub extend MediaExtractor with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaExtractor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaExtractor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaExtractor with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaExtractor {
  fn as_media_extractor(Self) -> MediaExtractor
}

///|
pub impl IsMediaExtractor for MediaExtractor with fn as_media_extractor(self) {
  self
}

///|
pub extend MediaExtractor with IsMediaExtractor::{as_media_extractor}

///|
pub impl @JavaLang.IsObject for MediaExtractor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaExtractor with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#SAMPLE_FLAG_ENCRYPTED>
pub const MediaExtractor_SAMPLE_FLAG_ENCRYPTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#SAMPLE_FLAG_PARTIAL_FRAME>
pub const MediaExtractor_SAMPLE_FLAG_PARTIAL_FRAME : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#SAMPLE_FLAG_SYNC>
pub const MediaExtractor_SAMPLE_FLAG_SYNC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#SEEK_TO_CLOSEST_SYNC>
pub const MediaExtractor_SEEK_TO_CLOSEST_SYNC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#SEEK_TO_NEXT_SYNC>
pub const MediaExtractor_SEEK_TO_NEXT_SYNC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#SEEK_TO_PREVIOUS_SYNC>
pub const MediaExtractor_SEEK_TO_PREVIOUS_SYNC : Int32 = 0

///|
let m_media_extractor__advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"advance", b"()Z", false,
)

///|
/// Advance to the next sample.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#advance()>
pub fn MediaExtractor::advance(self : MediaExtractor) -> Bool {
  let value = m_media_extractor__advance.invoke_bool_0(self.0)
  value
}

///|
let m_media_extractor__cached_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getCachedDuration", b"()J", false,
)

///|
/// Returns an estimate of how much data is presently cached in memory expressed in microseconds.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getCachedDuration()>
pub fn MediaExtractor::cached_duration(self : MediaExtractor) -> Int64 {
  let value = m_media_extractor__cached_duration.invoke_i64_0(self.0)
  value
}

///|
let m_media_extractor__drm_init_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getDrmInitData", b"()Landroid/media/DrmInitData;",
  false,
)

///|
/// Extract DRM initialization data if it exists
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getDrmInitData()>
pub fn MediaExtractor::drm_init_data(self : MediaExtractor) -> DrmInitData? {
  let value = m_media_extractor__drm_init_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DrmInitData::from_jobject(obj))
  }
}

///|
let m_media_extractor__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#finalize()>
pub fn MediaExtractor::finalize(self : MediaExtractor) -> Unit {
  m_media_extractor__finalize.invoke_void_0(self.0)
}

///|
let m_media_extractor__get_audio_presentations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getAudioPresentations", b"(I)Ljava/util/List;",
  false,
)

///|
/// Get the list of available audio presentations for the track.
/// signature: (I)Ljava/util/List<Landroid/media/AudioPresentation;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getAudioPresentations(int)>
pub fn MediaExtractor::get_audio_presentations(
  self : MediaExtractor,
  track_index : Int32,
) -> @JavaUtil.List[AudioPresentation] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_extractor__get_audio_presentations.invoke_obj_i32(
    self.0,
    track_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaExtractor::get_audio_presentations_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_extractor__get_cas_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getCasInfo", b"(I)Landroid/media/MediaExtractor$CasInfo;",
  false,
)

///|
/// Retrieves the information about the conditional access system used to scramble a track.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getCasInfo(int)>
pub fn MediaExtractor::get_cas_info(
  self : MediaExtractor,
  index : Int32,
) -> MediaExtractor_CasInfo? {
  let value = m_media_extractor__get_cas_info.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(MediaExtractor_CasInfo::from_jobject(obj))
  }
}

///|
let m_media_extractor__get_sample_crypto_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getSampleCryptoInfo", b"(Landroid/media/MediaCodec$CryptoInfo;)Z",
  false,
)

///|
/// If the sample flags indicate that the current sample is at least partially encrypted, this call returns relevant information about the structure of the sample data required for decryption.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getSampleCryptoInfo(android.media.MediaCodec.CryptoInfo)>
pub fn[T : IsMediaCodec_CryptoInfo] MediaExtractor::get_sample_crypto_info(
  self : MediaExtractor,
  info : T,
) -> Bool {
  let value = m_media_extractor__get_sample_crypto_info.invoke_bool_obj(
    self.0,
    info.as_media_codec_crypto_info().as_jobject(),
  )
  value
}

///|
let m_media_extractor__get_track_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getTrackFormat", b"(I)Landroid/media/MediaFormat;",
  false,
)

///|
/// Get the track format at the specified index.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getTrackFormat(int)>
pub fn MediaExtractor::get_track_format(
  self : MediaExtractor,
  index : Int32,
) -> MediaFormat {
  let value = m_media_extractor__get_track_format.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_extractor__has_cache_reached_end_of_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"hasCacheReachedEndOfStream", b"()Z", false,
)

///|
/// Returns true iff we are caching data and the cache has reached the end of the data stream (for now, a future seek may of course restart the fetching of data).
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#hasCacheReachedEndOfStream()>
pub fn MediaExtractor::has_cache_reached_end_of_stream(
  self : MediaExtractor,
) -> Bool {
  let value = m_media_extractor__has_cache_reached_end_of_stream.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_extractor__log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getLogSessionId", b"()Landroid/media/metrics/LogSessionId;",
  false,
)

///|
/// Returns the `LogSessionId` for MediaExtractor.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getLogSessionId()>
pub fn MediaExtractor::log_session_id(
  self : MediaExtractor,
) -> @AndroidMediaMetrics.LogSessionId raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_extractor__log_session_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaMetrics.LogSessionId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidMediaMetrics.LogSessionId::from_jobject(obj)
  }
}

///|
pub fn MediaExtractor::log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_extractor__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getMetrics", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Return Metrics data about the current media container.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getMetrics()>
pub fn MediaExtractor::metrics(
  self : MediaExtractor,
) -> @AndroidOs.PersistableBundle? {
  let value = m_media_extractor__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_media_extractor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#MediaExtractor()>
pub fn MediaExtractor::new() -> MediaExtractor {
  let made = m_media_extractor__new.invoke_new_0()
  match made {
    Some(obj) => MediaExtractor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaExtractor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_extractor__pssh_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getPsshInfo", b"()Ljava/util/Map;", false,
)

///|
/// Get the PSSH info if present.
/// signature: ()Ljava/util/Map<Ljava/util/UUID;[B>;
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getPsshInfo()>
pub fn MediaExtractor::pssh_info(
  self : MediaExtractor,
) -> @JavaUtil.Map[@JavaUtil.UUID, @JniRuntime.JObject]? {
  let value = m_media_extractor__pssh_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_media_extractor__read_sample_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"readSampleData", b"(Ljava/nio/ByteBuffer;I)I",
  false,
)

///|
/// Retrieve the current encoded sample and store it in the byte buffer starting at the given offset.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#readSampleData(java.nio.ByteBuffer,%20int)>
pub fn[T : @JavaNio.IsByteBuffer] MediaExtractor::read_sample_data(
  self : MediaExtractor,
  byte_buf : T,
  offset : Int32,
) -> Int32 {
  let value = m_media_extractor__read_sample_data.invoke_i32_obj_i32(
    self.0,
    byte_buf.as_byte_buffer().as_jobject(),
    offset,
  )
  value
}

///|
let m_media_extractor__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"release", b"()V", false,
)

///|
/// Make sure you call this when you're done to free up any resources instead of relying on the garbage collector to do this for you at some point in the future.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#release()>
pub fn MediaExtractor::release(self : MediaExtractor) -> Unit {
  m_media_extractor__release.invoke_void_0(self.0)
}

///|
let m_media_extractor__sample_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getSampleFlags", b"()I", false,
)

///|
/// Returns the current sample's flags.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getSampleFlags()>
pub fn MediaExtractor::sample_flags(self : MediaExtractor) -> Int32 {
  let value = m_media_extractor__sample_flags.invoke_i32_0(self.0)
  value
}

///|
let m_media_extractor__sample_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getSampleSize", b"()J", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getSampleSize()>
pub fn MediaExtractor::sample_size(
  self : MediaExtractor,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_extractor__sample_size.invoke_i64_0(self.0)
  value
}

///|
pub fn MediaExtractor::sample_size_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_extractor__sample_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getSampleTime", b"()J", false,
)

///|
/// Returns the current sample's presentation time in microseconds.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getSampleTime()>
pub fn MediaExtractor::sample_time(self : MediaExtractor) -> Int64 {
  let value = m_media_extractor__sample_time.invoke_i64_0(self.0)
  value
}

///|
let m_media_extractor__sample_track_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getSampleTrackIndex", b"()I", false,
)

///|
/// Returns the track index the current sample originates from (or -1 if no more samples are available)
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getSampleTrackIndex()>
pub fn MediaExtractor::sample_track_index(self : MediaExtractor) -> Int32 {
  let value = m_media_extractor__sample_track_index.invoke_i32_0(self.0)
  value
}

///|
let m_media_extractor__seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"seekTo", b"(JI)V", false,
)

///|
/// All selected tracks seek near the requested time according to the specified mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#seekTo(long,%20int)>
pub fn MediaExtractor::seek_to(
  self : MediaExtractor,
  time_us : Int64,
  mode : Int32,
) -> Unit {
  let args = m_media_extractor__seek_to.borrow_args(2)
  args.set_i64(0, time_us)
  args.set_i32(1, mode)
  m_media_extractor__seek_to.invoke_void(self.0, args)
  m_media_extractor__seek_to.release_args()
}

///|
let m_media_extractor__select_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"selectTrack", b"(I)V", false,
)

///|
/// Subsequent calls to `#readSampleData`, `#getSampleTrackIndex` and `#getSampleTime` only retrieve information for the subset of tracks selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#selectTrack(int)>
pub fn MediaExtractor::select_track(
  self : MediaExtractor,
  index : Int32,
) -> Unit {
  m_media_extractor__select_track.invoke_void_i32(self.0, index)
}

///|
let m_media_extractor__set_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Sets the data source (FileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaExtractor::set_data_source(
  self : MediaExtractor,
  fd : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_extractor__set_data_source.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_data_source_asset_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Landroid/content/res/AssetFileDescriptor;)V",
  false,
)

///|
/// Sets the data source (AssetFileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(android.content.res.AssetFileDescriptor)>
pub fn[T : @AndroidContentRes.IsAssetFileDescriptor] MediaExtractor::set_data_source_asset_file_descriptor(
  self : MediaExtractor,
  afd : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_extractor__set_data_source_asset_file_descriptor.invoke_void_obj(
    self.0,
    afd.as_asset_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_data_source_context_uri_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V",
  false,
)

///|
/// Sets the data source as a content Uri.
/// signature: (Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(android.content.Context,%20android.net.Uri,%20java.util.Map)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T2 : @JavaUtil.IsMap,
] MediaExtractor::set_data_source_context_uri_map(
  self : MediaExtractor,
  context : T0,
  uri : T1,
  headers : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_extractor__set_data_source_context_uri_map.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match headers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(2, held2)
  m_media_extractor__set_data_source_context_uri_map.invoke_void(self.0, args)
  m_media_extractor__set_data_source_context_uri_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_data_source_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Ljava/io/FileDescriptor;JJ)V",
  false,
)

///|
/// Sets the data source (FileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(java.io.FileDescriptor,%20long,%20long)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaExtractor::set_data_source_long_long(
  self : MediaExtractor,
  fd : T,
  offset : Int64,
  length : Int64,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_extractor__set_data_source_long_long.borrow_args(3)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, offset)
  args.set_i64(2, length)
  m_media_extractor__set_data_source_long_long.invoke_void(self.0, args)
  m_media_extractor__set_data_source_long_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_data_source_media_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Landroid/media/MediaDataSource;)V",
  false,
)

///|
/// Sets the data source (MediaDataSource) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(android.media.MediaDataSource)>
pub fn[T : IsMediaDataSource] MediaExtractor::set_data_source_media_data_source(
  self : MediaExtractor,
  data_source : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_extractor__set_data_source_media_data_source.invoke_void_obj(
    self.0,
    data_source.as_media_data_source().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_data_source_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the data source (file-path or http URL) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(java.lang.String)>
pub fn MediaExtractor::set_data_source_string(
  self : MediaExtractor,
  path : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_extractor__set_data_source_string.borrow_args(1)
  args.set_string(0, path)
  m_media_extractor__set_data_source_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_extractor__set_data_source_string.release_args()
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_data_source_string_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setDataSource", b"(Ljava/lang/String;Ljava/util/Map;)V",
  false,
)

///|
/// Sets the data source (file-path or http URL) to use.
/// signature: (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setDataSource(java.lang.String,%20java.util.Map)>
pub fn[T : @JavaUtil.IsMap] MediaExtractor::set_data_source_string_map(
  self : MediaExtractor,
  path : String,
  headers : T?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_extractor__set_data_source_string_map.borrow_args(2)
  args.set_string(0, path)
  let held1 = match headers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_extractor__set_data_source_string_map.invoke_void(self.0, args)
  args.drop_locals()
  m_media_extractor__set_data_source_string_map.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_media_extractor__set_log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setLogSessionId", b"(Landroid/media/metrics/LogSessionId;)V",
  false,
)

///|
/// Sets the `LogSessionId` for MediaExtractor.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setLogSessionId(android.media.metrics.LogSessionId)>
pub fn[T : @AndroidMediaMetrics.IsLogSessionId] MediaExtractor::set_log_session_id(
  self : MediaExtractor,
  log_session_id : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_extractor__set_log_session_id.invoke_void_obj(
    self.0,
    log_session_id.as_log_session_id().as_jobject(),
  )
}

///|
pub fn MediaExtractor::set_log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_extractor__set_media_cas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"setMediaCas", b"(Landroid/media/MediaCas;)V",
  false,
)

///|
/// Sets the MediaCas instance to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#setMediaCas(android.media.MediaCas)>
pub fn[T : IsMediaCas] MediaExtractor::set_media_cas(
  self : MediaExtractor,
  media_cas : T,
) -> Unit {
  m_media_extractor__set_media_cas.invoke_void_obj(
    self.0,
    media_cas.as_media_cas().as_jobject(),
  )
}

///|
let m_media_extractor__track_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"getTrackCount", b"()I", false,
)

///|
/// Count the number of tracks found in the data source.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#getTrackCount()>
pub fn MediaExtractor::track_count(self : MediaExtractor) -> Int32 {
  let value = m_media_extractor__track_count.invoke_i32_0(self.0)
  value
}

///|
let m_media_extractor__unselect_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor", b"unselectTrack", b"(I)V", false,
)

///|
/// Subsequent calls to `#readSampleData`, `#getSampleTrackIndex` and `#getSampleTime` only retrieve information for the subset of tracks selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor#unselectTrack(int)>
pub fn MediaExtractor::unselect_track(
  self : MediaExtractor,
  index : Int32,
) -> Unit {
  m_media_extractor__unselect_track.invoke_void_i32(self.0, index)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaExtractor::cast(
  obj : T,
) -> MediaExtractor? {
  @JniRuntime.cast(obj.as_jobject())
}
