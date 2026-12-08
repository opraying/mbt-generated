///|
/// Receives extracted media sample data and metadata from `MediaParser`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.OutputConsumer>
/// java: android.media.MediaParser$OutputConsumer
pub struct MediaParser_OutputConsumer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_OutputConsumer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_OutputConsumer with fn from_jobject(
  obj,
) {
  MediaParser_OutputConsumer(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_OutputConsumer with fn static_class_name() {
  Some(b"android/media/MediaParser$OutputConsumer")
}

///|
pub impl Eq for MediaParser_OutputConsumer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_OutputConsumer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_OutputConsumer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_OutputConsumer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_OutputConsumer with Eq::{equal, not_equal}

///|
pub extend MediaParser_OutputConsumer with Hash::{hash_combine, hash}

///|
pub extend MediaParser_OutputConsumer with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_OutputConsumer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_OutputConsumer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_OutputConsumer with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_OutputConsumer {
  fn as_media_parser_output_consumer(Self) -> MediaParser_OutputConsumer
}

///|
pub impl IsMediaParser_OutputConsumer for MediaParser_OutputConsumer with fn as_media_parser_output_consumer(
  self,
) {
  self
}

///|
pub extend MediaParser_OutputConsumer with IsMediaParser_OutputConsumer::{
  as_media_parser_output_consumer,
}

///|
pub impl @JavaLang.IsObject for MediaParser_OutputConsumer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_OutputConsumer with @JavaLang.IsObject::{as_object}

///|
let m_media_parser_output_consumer__on_sample_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$OutputConsumer", b"onSampleCompleted", b"(IJIIILandroid/media/MediaCodec$CryptoInfo;)V",
  false,
)

///|
/// Called once all the data of a sample has been passed to `#onSampleDataFound`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.OutputConsumer#onSampleCompleted(int,%20long,%20int,%20int,%20int,%20android.media.MediaCodec.CryptoInfo)>
pub fn[T : IsMediaCodec_CryptoInfo] MediaParser_OutputConsumer::on_sample_completed(
  self : MediaParser_OutputConsumer,
  track_index : Int32,
  time_micros : Int64,
  flags : Int32,
  size : Int32,
  offset : Int32,
  crypto_info : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_parser_output_consumer__on_sample_completed.borrow_args(6)
  args.set_i32(0, track_index)
  args.set_i64(1, time_micros)
  args.set_i32(2, flags)
  args.set_i32(3, size)
  args.set_i32(4, offset)
  let held5 = match crypto_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_codec_crypto_info().as_jobject()
  }
  args.set_obj(5, held5)
  m_media_parser_output_consumer__on_sample_completed.invoke_void(self.0, args)
  m_media_parser_output_consumer__on_sample_completed.release_args()
  @JniRuntime.keepalive(held5)
}

///|
pub fn MediaParser_OutputConsumer::on_sample_completed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_output_consumer__on_sample_data_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$OutputConsumer", b"onSampleDataFound", b"(ILandroid/media/MediaParser$InputReader;)V",
  false,
)

///|
/// Called when sample data is found in the stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.OutputConsumer#onSampleDataFound(int,%20android.media.MediaParser.InputReader)>
pub fn[T : IsMediaParser_InputReader] MediaParser_OutputConsumer::on_sample_data_found(
  self : MediaParser_OutputConsumer,
  track_index : Int32,
  input_reader : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser_output_consumer__on_sample_data_found.invoke_void_i32_obj(
    self.0,
    track_index,
    input_reader.as_media_parser_input_reader().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn MediaParser_OutputConsumer::on_sample_data_found_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_output_consumer__on_seek_map_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$OutputConsumer", b"onSeekMapFound", b"(Landroid/media/MediaParser$SeekMap;)V",
  false,
)

///|
/// Called when a `SeekMap` has been extracted from the stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.OutputConsumer#onSeekMapFound(android.media.MediaParser.SeekMap)>
pub fn[T : IsMediaParser_SeekMap] MediaParser_OutputConsumer::on_seek_map_found(
  self : MediaParser_OutputConsumer,
  seek_map : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser_output_consumer__on_seek_map_found.invoke_void_obj(
    self.0,
    seek_map.as_media_parser_seek_map().as_jobject(),
  )
}

///|
pub fn MediaParser_OutputConsumer::on_seek_map_found_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_output_consumer__on_track_count_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$OutputConsumer", b"onTrackCountFound", b"(I)V", false,
)

///|
/// Called when the number of tracks is found.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.OutputConsumer#onTrackCountFound(int)>
pub fn MediaParser_OutputConsumer::on_track_count_found(
  self : MediaParser_OutputConsumer,
  number_of_tracks : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser_output_consumer__on_track_count_found.invoke_void_i32(
    self.0,
    number_of_tracks,
  )
}

///|
pub fn MediaParser_OutputConsumer::on_track_count_found_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_output_consumer__on_track_data_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$OutputConsumer", b"onTrackDataFound", b"(ILandroid/media/MediaParser$TrackData;)V",
  false,
)

///|
/// Called when new `TrackData` is found in the stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.OutputConsumer#onTrackDataFound(int,%20android.media.MediaParser.TrackData)>
pub fn[T : IsMediaParser_TrackData] MediaParser_OutputConsumer::on_track_data_found(
  self : MediaParser_OutputConsumer,
  track_index : Int32,
  track_data : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser_output_consumer__on_track_data_found.invoke_void_i32_obj(
    self.0,
    track_index,
    track_data.as_media_parser_track_data().as_jobject(),
  )
}

///|
pub fn MediaParser_OutputConsumer::on_track_data_found_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_OutputConsumer::cast(
  obj : T,
) -> MediaParser_OutputConsumer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaParser$OutputConsumer`.
pub fn MediaParser_OutputConsumer::implement(
  on_seek_map_found? : (MediaParser_SeekMap) -> Unit raise?,
  on_track_count_found? : (Int32) -> Unit raise?,
  on_track_data_found? : (Int32, MediaParser_TrackData) -> Unit raise?,
  on_sample_data_found? : (Int32, MediaParser_InputReader) -> Unit raise?,
  on_sample_completed? : (
    Int32,
    Int64,
    Int32,
    Int32,
    Int32,
    MediaCodec_CryptoInfo?,
  ) -> Unit raise?,
) -> MediaParser_OutputConsumer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaParser$OutputConsumer"],
    (__sig, __args) => {
      if __sig == "onSeekMapFound(Landroid/media/MediaParser$SeekMap;)V" &&
        __args.length() >= 1 {
        match on_seek_map_found {
          None => None
          Some(__cb) => {
            let __a0 : MediaParser_SeekMap = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MediaParser_SeekMap::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MediaParser_SeekMap::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onTrackCountFound(I)V" && __args.length() >= 1 {
        match on_track_count_found {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onTrackDataFound(ILandroid/media/MediaParser$TrackData;)V" &&
        __args.length() >= 2 {
        match on_track_data_found {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : MediaParser_TrackData = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                MediaParser_TrackData::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MediaParser_TrackData::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onSampleDataFound(ILandroid/media/MediaParser$InputReader;)V" &&
        __args.length() >= 2 {
        match on_sample_data_found {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : MediaParser_InputReader = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                MediaParser_InputReader::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MediaParser_InputReader::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onSampleCompleted(IJIIILandroid/media/MediaCodec$CryptoInfo;)V" &&
        __args.length() >= 6 {
        match on_sample_completed {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_long(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            let __a4 = @JniRuntime.unbox_int(__args[4])
            let __a5 : MediaCodec_CryptoInfo? = match __args[5] {
              None => None
              Some(obj) => Some(MediaCodec_CryptoInfo::from_jobject(obj))
            }
            __cb(__a0, __a1, __a2, __a3, __a4, __a5)
            None
          }
        }
      } else {
        None
      }
    },
  )
  MediaParser_OutputConsumer::from_jobject(__proxy)
}
