///|
/// Parses media container formats and extracts contained media samples and metadata.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser>
/// java: android.media.MediaParser
pub struct MediaParser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser with fn from_jobject(obj) {
  MediaParser(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser with fn static_class_name() {
  Some(b"android/media/MediaParser")
}

///|
pub impl Eq for MediaParser with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser with Eq::{equal, not_equal}

///|
pub extend MediaParser with Hash::{hash_combine, hash}

///|
pub extend MediaParser with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser with fn to_repr(self) {
  @debug.Repr::opaque_("MediaParser", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaParser with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser {
  fn as_media_parser(Self) -> MediaParser
}

///|
pub impl IsMediaParser for MediaParser with fn as_media_parser(self) {
  self
}

///|
pub extend MediaParser with IsMediaParser::{as_media_parser}

///|
pub impl @JavaLang.IsObject for MediaParser with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_ADTS_ENABLE_CBR_SEEKING>
pub const MediaParser_PARAMETER_ADTS_ENABLE_CBR_SEEKING : String = "android.media.mediaparser.adts.enableCbrSeeking"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_AMR_ENABLE_CBR_SEEKING>
pub const MediaParser_PARAMETER_AMR_ENABLE_CBR_SEEKING : String = "android.media.mediaparser.amr.enableCbrSeeking"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_FLAC_DISABLE_ID3>
pub const MediaParser_PARAMETER_FLAC_DISABLE_ID3 : String = "android.media.mediaparser.flac.disableId3"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MATROSKA_DISABLE_CUES_SEEKING>
pub const MediaParser_PARAMETER_MATROSKA_DISABLE_CUES_SEEKING : String = "android.media.mediaparser.matroska.disableCuesSeeking"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MP3_DISABLE_ID3>
pub const MediaParser_PARAMETER_MP3_DISABLE_ID3 : String = "android.media.mediaparser.mp3.disableId3"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MP3_ENABLE_CBR_SEEKING>
pub const MediaParser_PARAMETER_MP3_ENABLE_CBR_SEEKING : String = "android.media.mediaparser.mp3.enableCbrSeeking"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MP3_ENABLE_INDEX_SEEKING>
pub const MediaParser_PARAMETER_MP3_ENABLE_INDEX_SEEKING : String = "android.media.mediaparser.mp3.enableIndexSeeking"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MP4_IGNORE_EDIT_LISTS>
pub const MediaParser_PARAMETER_MP4_IGNORE_EDIT_LISTS : String = "android.media.mediaparser.mp4.ignoreEditLists"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MP4_IGNORE_TFDT_BOX>
pub const MediaParser_PARAMETER_MP4_IGNORE_TFDT_BOX : String = "android.media.mediaparser.mp4.ignoreTfdtBox"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_MP4_TREAT_VIDEO_FRAMES_AS_KEYFRAMES>
pub const MediaParser_PARAMETER_MP4_TREAT_VIDEO_FRAMES_AS_KEYFRAMES : String = "android.media.mediaparser.mp4.treatVideoFramesAsKeyframes"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_ALLOW_NON_IDR_AVC_KEYFRAMES>
pub const MediaParser_PARAMETER_TS_ALLOW_NON_IDR_AVC_KEYFRAMES : String = "android.media.mediaparser.ts.allowNonIdrAvcKeyframes"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_DETECT_ACCESS_UNITS>
pub const MediaParser_PARAMETER_TS_DETECT_ACCESS_UNITS : String = "android.media.mediaparser.ts.ignoreDetectAccessUnits"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_ENABLE_HDMV_DTS_AUDIO_STREAMS>
pub const MediaParser_PARAMETER_TS_ENABLE_HDMV_DTS_AUDIO_STREAMS : String = "android.media.mediaparser.ts.enableHdmvDtsAudioStreams"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_IGNORE_AAC_STREAM>
pub const MediaParser_PARAMETER_TS_IGNORE_AAC_STREAM : String = "android.media.mediaparser.ts.ignoreAacStream"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_IGNORE_AVC_STREAM>
pub const MediaParser_PARAMETER_TS_IGNORE_AVC_STREAM : String = "android.media.mediaparser.ts.ignoreAvcStream"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_IGNORE_SPLICE_INFO_STREAM>
pub const MediaParser_PARAMETER_TS_IGNORE_SPLICE_INFO_STREAM : String = "android.media.mediaparser.ts.ignoreSpliceInfoStream"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARAMETER_TS_MODE>
pub const MediaParser_PARAMETER_TS_MODE : String = "android.media.mediaparser.ts.mode"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_AC3>
pub const MediaParser_PARSER_NAME_AC3 : String = "android.media.mediaparser.Ac3Parser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_AC4>
pub const MediaParser_PARSER_NAME_AC4 : String = "android.media.mediaparser.Ac4Parser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_ADTS>
pub const MediaParser_PARSER_NAME_ADTS : String = "android.media.mediaparser.AdtsParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_AMR>
pub const MediaParser_PARSER_NAME_AMR : String = "android.media.mediaparser.AmrParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_FLAC>
pub const MediaParser_PARSER_NAME_FLAC : String = "android.media.mediaparser.FlacParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_FLV>
pub const MediaParser_PARSER_NAME_FLV : String = "android.media.mediaparser.FlvParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_FMP4>
pub const MediaParser_PARSER_NAME_FMP4 : String = "android.media.mediaparser.FragmentedMp4Parser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_MATROSKA>
pub const MediaParser_PARSER_NAME_MATROSKA : String = "android.media.mediaparser.MatroskaParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_MP3>
pub const MediaParser_PARSER_NAME_MP3 : String = "android.media.mediaparser.Mp3Parser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_MP4>
pub const MediaParser_PARSER_NAME_MP4 : String = "android.media.mediaparser.Mp4Parser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_OGG>
pub const MediaParser_PARSER_NAME_OGG : String = "android.media.mediaparser.OggParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_PS>
pub const MediaParser_PARSER_NAME_PS : String = "android.media.mediaparser.PsParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_TS>
pub const MediaParser_PARSER_NAME_TS : String = "android.media.mediaparser.TsParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_UNKNOWN>
pub const MediaParser_PARSER_NAME_UNKNOWN : String = "android.media.mediaparser.UNKNOWN"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#PARSER_NAME_WAV>
pub const MediaParser_PARSER_NAME_WAV : String = "android.media.mediaparser.WavParser"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#SAMPLE_FLAG_DECODE_ONLY>
pub const MediaParser_SAMPLE_FLAG_DECODE_ONLY : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#SAMPLE_FLAG_ENCRYPTED>
pub const MediaParser_SAMPLE_FLAG_ENCRYPTED : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#SAMPLE_FLAG_HAS_SUPPLEMENTAL_DATA>
pub const MediaParser_SAMPLE_FLAG_HAS_SUPPLEMENTAL_DATA : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#SAMPLE_FLAG_KEY_FRAME>
pub const MediaParser_SAMPLE_FLAG_KEY_FRAME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#SAMPLE_FLAG_LAST_SAMPLE>
pub const MediaParser_SAMPLE_FLAG_LAST_SAMPLE : Int32 = 536870912

///|
let m_media_parser__advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"advance", b"(Landroid/media/MediaParser$SeekableInputReader;)Z",
  false,
)

///|
/// Makes progress in the extraction of the input media stream, unless the end of the input has been reached.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#advance(android.media.MediaParser.SeekableInputReader)>
pub fn[T : IsMediaParser_SeekableInputReader] MediaParser::advance(
  self : MediaParser,
  seekable_input_reader : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser__advance.invoke_bool_obj(
    self.0,
    seekable_input_reader.as_media_parser_seekable_input_reader().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn MediaParser::advance_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"create", b"(Landroid/media/MediaParser$OutputConsumer;[Ljava/lang/String;)Landroid/media/MediaParser;",
  true,
)

///|
/// Creates an instance whose backing parser will be selected by sniffing the content during the first `#advance` call.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#create(android.media.MediaParser.OutputConsumer,%20java.lang.String[])>
pub fn[T : IsMediaParser_OutputConsumer] MediaParser::create(
  output_consumer : T,
  parser_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> MediaParser raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_parser__create.borrow_args(2)
  let held0 = output_consumer.as_media_parser_output_consumer().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser_names.as_jobject()
  args.set_obj(1, held1)
  let value = m_media_parser__create.invoke_static_obj(args)
  m_media_parser__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaParser::from_jobject(obj)
  }
}

///|
pub fn MediaParser::create_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__create_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"createByName", b"(Ljava/lang/String;Landroid/media/MediaParser$OutputConsumer;)Landroid/media/MediaParser;",
  true,
)

///|
/// Creates an instance backed by the parser with the given `name`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#createByName(java.lang.String,%20android.media.MediaParser.OutputConsumer)>
pub fn[T : IsMediaParser_OutputConsumer] MediaParser::create_by_name(
  name : String,
  output_consumer : T,
) -> MediaParser raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_parser__create_by_name.borrow_args(2)
  args.set_string(0, name)
  let held1 = output_consumer.as_media_parser_output_consumer().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_parser__create_by_name.invoke_static_obj(args)
  args.drop_locals()
  m_media_parser__create_by_name.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaParser::from_jobject(obj)
  }
}

///|
pub fn MediaParser::create_by_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__get_parser_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"getParserNames", b"(Landroid/media/MediaFormat;)Ljava/util/List;",
  true,
)

///|
/// Returns an immutable list with the names of the parsers that are suitable for container formats with the given `MediaFormat`.
/// signature: (Landroid/media/MediaFormat;)Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#getParserNames(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaParser::get_parser_names(
  media_format : T,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser__get_parser_names.invoke_static_obj_obj(
    media_format.as_media_format().as_jobject(),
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
pub fn MediaParser::get_parser_names_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"getLogSessionId", b"()Landroid/media/metrics/LogSessionId;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#getLogSessionId()>
pub fn MediaParser::log_session_id(
  self : MediaParser,
) -> @AndroidMediaMetrics.LogSessionId raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_parser__log_session_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaMetrics.LogSessionId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidMediaMetrics.LogSessionId::from_jobject(obj)
  }
}

///|
pub fn MediaParser::log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_parser__parser_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"getParserName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the backing parser implementation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#getParserName()>
pub fn MediaParser::parser_name(
  self : MediaParser,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser__parser_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaParser::parser_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"release", b"()V", false,
)

///|
/// Releases any acquired resources.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#release()>
pub fn MediaParser::release(
  self : MediaParser,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser__release.invoke_void_0(self.0)
}

///|
pub fn MediaParser::release_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__seek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"seek", b"(Landroid/media/MediaParser$SeekPoint;)V",
  false,
)

///|
/// Seeks within the media container being extracted.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#seek(android.media.MediaParser.SeekPoint)>
pub fn[T : IsMediaParser_SeekPoint] MediaParser::seek(
  self : MediaParser,
  seek_point : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser__seek.invoke_void_obj(
    self.0,
    seek_point.as_media_parser_seek_point().as_jobject(),
  )
}

///|
pub fn MediaParser::seek_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__set_log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"setLogSessionId", b"(Landroid/media/metrics/LogSessionId;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#setLogSessionId(android.media.metrics.LogSessionId)>
pub fn[T : @AndroidMediaMetrics.IsLogSessionId] MediaParser::set_log_session_id(
  self : MediaParser,
  log_session_id : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_parser__set_log_session_id.invoke_void_obj(
    self.0,
    log_session_id.as_log_session_id().as_jobject(),
  )
}

///|
pub fn MediaParser::set_log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_parser__set_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"setParameter", b"(Ljava/lang/String;Ljava/lang/Object;)Landroid/media/MediaParser;",
  false,
)

///|
/// Sets parser-specific parameters which allow customizing behavior.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#setParameter(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaParser::set_parameter(
  self : MediaParser,
  parameter_name : String,
  value : T,
) -> MediaParser raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_parser__set_parameter.borrow_args(2)
  args.set_string(0, parameter_name)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_parser__set_parameter.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_parser__set_parameter.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaParser::from_jobject(obj)
  }
}

///|
pub fn MediaParser::set_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser__supports_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser", b"supportsParameter", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns whether the given `parameterName` is supported by this parser.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser#supportsParameter(java.lang.String)>
pub fn MediaParser::supports_parameter(
  self : MediaParser,
  parameter_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_parser__supports_parameter.borrow_args(1)
  args.set_string(0, parameter_name)
  let value = m_media_parser__supports_parameter.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_parser__supports_parameter.release_args()
  value
}

///|
pub fn MediaParser::supports_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser::cast(obj : T) -> MediaParser? {
  @JniRuntime.cast(obj.as_jobject())
}
