///|
/// Encapsulates the information describing the format of media data, be it audio or video, as well as optional feature metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat>
/// java: android.media.MediaFormat
pub struct MediaFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaFormat with fn from_jobject(obj) {
  MediaFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaFormat with fn static_class_name() {
  Some(b"android/media/MediaFormat")
}

///|
pub impl Eq for MediaFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaFormat with Eq::{equal, not_equal}

///|
pub extend MediaFormat with Hash::{hash_combine, hash}

///|
pub extend MediaFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaFormat with fn to_repr(self) {
  @debug.Repr::opaque_("MediaFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaFormat {
  fn as_media_format(Self) -> MediaFormat
}

///|
pub impl IsMediaFormat for MediaFormat with fn as_media_format(self) {
  self
}

///|
pub extend MediaFormat with IsMediaFormat::{as_media_format}

///|
pub impl @JavaLang.IsObject for MediaFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaFormat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_RANGE_FULL>
pub const MediaFormat_COLOR_RANGE_FULL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_RANGE_LIMITED>
pub const MediaFormat_COLOR_RANGE_LIMITED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_STANDARD_BT2020>
pub const MediaFormat_COLOR_STANDARD_BT2020 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_STANDARD_BT601_NTSC>
pub const MediaFormat_COLOR_STANDARD_BT601_NTSC : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_STANDARD_BT601_PAL>
pub const MediaFormat_COLOR_STANDARD_BT601_PAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_STANDARD_BT709>
pub const MediaFormat_COLOR_STANDARD_BT709 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_TRANSFER_HLG>
pub const MediaFormat_COLOR_TRANSFER_HLG : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_TRANSFER_LINEAR>
pub const MediaFormat_COLOR_TRANSFER_LINEAR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_TRANSFER_SDR_VIDEO>
pub const MediaFormat_COLOR_TRANSFER_SDR_VIDEO : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#COLOR_TRANSFER_ST2084>
pub const MediaFormat_COLOR_TRANSFER_ST2084 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_ALBUM_MODE>
pub const MediaFormat_KEY_AAC_DRC_ALBUM_MODE : String = "aac-drc-album-mode"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_ATTENUATION_FACTOR>
pub const MediaFormat_KEY_AAC_DRC_ATTENUATION_FACTOR : String = "aac-drc-cut-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_BOOST_FACTOR>
pub const MediaFormat_KEY_AAC_DRC_BOOST_FACTOR : String = "aac-drc-boost-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_EFFECT_TYPE>
pub const MediaFormat_KEY_AAC_DRC_EFFECT_TYPE : String = "aac-drc-effect-type"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_HEAVY_COMPRESSION>
pub const MediaFormat_KEY_AAC_DRC_HEAVY_COMPRESSION : String = "aac-drc-heavy-compression"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_OUTPUT_LOUDNESS>
pub const MediaFormat_KEY_AAC_DRC_OUTPUT_LOUDNESS : String = "aac-drc-output-loudness"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_DRC_TARGET_REFERENCE_LEVEL>
pub const MediaFormat_KEY_AAC_DRC_TARGET_REFERENCE_LEVEL : String = "aac-target-ref-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_ENCODED_TARGET_LEVEL>
pub const MediaFormat_KEY_AAC_ENCODED_TARGET_LEVEL : String = "aac-encoded-target-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_MAX_OUTPUT_CHANNEL_COUNT>
pub const MediaFormat_KEY_AAC_MAX_OUTPUT_CHANNEL_COUNT : String = "aac-max-output-channel_count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_PROFILE>
pub const MediaFormat_KEY_AAC_PROFILE : String = "aac-profile"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AAC_SBR_MODE>
pub const MediaFormat_KEY_AAC_SBR_MODE : String = "aac-sbr-mode"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_ALLOW_FRAME_DROP>
pub const MediaFormat_KEY_ALLOW_FRAME_DROP : String = "allow-frame-drop"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_AUDIO_SESSION_ID>
pub const MediaFormat_KEY_AUDIO_SESSION_ID : String = "audio-session-id"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_BITRATE_MODE>
pub const MediaFormat_KEY_BITRATE_MODE : String = "bitrate-mode"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_BIT_RATE>
pub const MediaFormat_KEY_BIT_RATE : String = "bitrate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_BUFFER_BATCH_MAX_OUTPUT_SIZE>
pub const MediaFormat_KEY_BUFFER_BATCH_MAX_OUTPUT_SIZE : String = "buffer-batch-max-output-size"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_BUFFER_BATCH_THRESHOLD_OUTPUT_SIZE>
pub const MediaFormat_KEY_BUFFER_BATCH_THRESHOLD_OUTPUT_SIZE : String = "buffer-batch-threshold-output-size"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CAPTION_SERVICE_NUMBER>
pub const MediaFormat_KEY_CAPTION_SERVICE_NUMBER : String = "caption-service-number"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CAPTURE_RATE>
pub const MediaFormat_KEY_CAPTURE_RATE : String = "capture-rate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CHANNEL_COUNT>
pub const MediaFormat_KEY_CHANNEL_COUNT : String = "channel-count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CHANNEL_MASK>
pub const MediaFormat_KEY_CHANNEL_MASK : String = "channel-mask"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CODECS_STRING>
pub const MediaFormat_KEY_CODECS_STRING : String = "codecs-string"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_COLOR_FORMAT>
pub const MediaFormat_KEY_COLOR_FORMAT : String = "color-format"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_COLOR_RANGE>
pub const MediaFormat_KEY_COLOR_RANGE : String = "color-range"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_COLOR_STANDARD>
pub const MediaFormat_KEY_COLOR_STANDARD : String = "color-standard"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_COLOR_TRANSFER>
pub const MediaFormat_KEY_COLOR_TRANSFER : String = "color-transfer"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_COLOR_TRANSFER_REQUEST>
pub const MediaFormat_KEY_COLOR_TRANSFER_REQUEST : String = "color-transfer-request"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_COMPLEXITY>
pub const MediaFormat_KEY_COMPLEXITY : String = "complexity"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CREATE_INPUT_SURFACE_SUSPENDED>
pub const MediaFormat_KEY_CREATE_INPUT_SURFACE_SUSPENDED : String = "create-input-buffers-suspended"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CROP_BOTTOM>
pub const MediaFormat_KEY_CROP_BOTTOM : String = "crop-bottom"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CROP_LEFT>
pub const MediaFormat_KEY_CROP_LEFT : String = "crop-left"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CROP_RIGHT>
pub const MediaFormat_KEY_CROP_RIGHT : String = "crop-right"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_CROP_TOP>
pub const MediaFormat_KEY_CROP_TOP : String = "crop-top"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_DURATION>
pub const MediaFormat_KEY_DURATION : String = "durationUs"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_ENCODER_DELAY>
pub const MediaFormat_KEY_ENCODER_DELAY : String = "encoder-delay"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_ENCODER_PADDING>
pub const MediaFormat_KEY_ENCODER_PADDING : String = "encoder-padding"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_FLAC_COMPRESSION_LEVEL>
pub const MediaFormat_KEY_FLAC_COMPRESSION_LEVEL : String = "flac-compression-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_FRAME_RATE>
pub const MediaFormat_KEY_FRAME_RATE : String = "frame-rate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_GRID_COLUMNS>
pub const MediaFormat_KEY_GRID_COLUMNS : String = "grid-cols"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_GRID_ROWS>
pub const MediaFormat_KEY_GRID_ROWS : String = "grid-rows"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_HAPTIC_CHANNEL_COUNT>
pub const MediaFormat_KEY_HAPTIC_CHANNEL_COUNT : String = "haptic-channel-count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_HARDWARE_AV_SYNC_ID>
pub const MediaFormat_KEY_HARDWARE_AV_SYNC_ID : String = "hw-av-sync-id"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_HDR10_PLUS_INFO>
pub const MediaFormat_KEY_HDR10_PLUS_INFO : String = "hdr10-plus-info"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_HDR_STATIC_INFO>
pub const MediaFormat_KEY_HDR_STATIC_INFO : String = "hdr-static-info"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_HEIGHT>
pub const MediaFormat_KEY_HEIGHT : String = "height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_IMPORTANCE>
pub const MediaFormat_KEY_IMPORTANCE : String = "importance"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_INTRA_REFRESH_PERIOD>
pub const MediaFormat_KEY_INTRA_REFRESH_PERIOD : String = "intra-refresh-period"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_IS_ADTS>
pub const MediaFormat_KEY_IS_ADTS : String = "is-adts"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_IS_AUTOSELECT>
pub const MediaFormat_KEY_IS_AUTOSELECT : String = "is-autoselect"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_IS_DEFAULT>
pub const MediaFormat_KEY_IS_DEFAULT : String = "is-default"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_IS_FORCED_SUBTITLE>
pub const MediaFormat_KEY_IS_FORCED_SUBTITLE : String = "is-forced-subtitle"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_I_FRAME_INTERVAL>
pub const MediaFormat_KEY_I_FRAME_INTERVAL : String = "i-frame-interval"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_LANGUAGE>
pub const MediaFormat_KEY_LANGUAGE : String = "language"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_LATENCY>
pub const MediaFormat_KEY_LATENCY : String = "latency"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_LEVEL>
pub const MediaFormat_KEY_LEVEL : String = "level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_LOW_LATENCY>
pub const MediaFormat_KEY_LOW_LATENCY : String = "low-latency"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_B_FRAMES>
pub const MediaFormat_KEY_MAX_B_FRAMES : String = "max-bframes"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_FPS_TO_ENCODER>
pub const MediaFormat_KEY_MAX_FPS_TO_ENCODER : String = "max-fps-to-encoder"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_HEIGHT>
pub const MediaFormat_KEY_MAX_HEIGHT : String = "max-height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_INPUT_SIZE>
pub const MediaFormat_KEY_MAX_INPUT_SIZE : String = "max-input-size"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_OUTPUT_CHANNEL_COUNT>
pub const MediaFormat_KEY_MAX_OUTPUT_CHANNEL_COUNT : String = "max-output-channel-count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_PTS_GAP_TO_ENCODER>
pub const MediaFormat_KEY_MAX_PTS_GAP_TO_ENCODER : String = "max-pts-gap-to-encoder"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MAX_WIDTH>
pub const MediaFormat_KEY_MAX_WIDTH : String = "max-width"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MIME>
pub const MediaFormat_KEY_MIME : String = "mime"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MPEGH_COMPATIBLE_SETS>
pub const MediaFormat_KEY_MPEGH_COMPATIBLE_SETS : String = "mpegh-compatible-sets"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MPEGH_PROFILE_LEVEL_INDICATION>
pub const MediaFormat_KEY_MPEGH_PROFILE_LEVEL_INDICATION : String = "mpegh-profile-level-indication"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_MPEGH_REFERENCE_CHANNEL_LAYOUT>
pub const MediaFormat_KEY_MPEGH_REFERENCE_CHANNEL_LAYOUT : String = "mpegh-reference-channel-layout"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_OPERATING_RATE>
pub const MediaFormat_KEY_OPERATING_RATE : String = "operating-rate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_OUTPUT_REORDER_DEPTH>
pub const MediaFormat_KEY_OUTPUT_REORDER_DEPTH : String = "output-reorder-depth"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PCM_ENCODING>
pub const MediaFormat_KEY_PCM_ENCODING : String = "pcm-encoding"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PICTURE_TYPE>
pub const MediaFormat_KEY_PICTURE_TYPE : String = "picture-type"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PIXEL_ASPECT_RATIO_HEIGHT>
pub const MediaFormat_KEY_PIXEL_ASPECT_RATIO_HEIGHT : String = "sar-height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PIXEL_ASPECT_RATIO_WIDTH>
pub const MediaFormat_KEY_PIXEL_ASPECT_RATIO_WIDTH : String = "sar-width"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PREPEND_HEADER_TO_SYNC_FRAMES>
pub const MediaFormat_KEY_PREPEND_HEADER_TO_SYNC_FRAMES : String = "prepend-sps-pps-to-idr-frames"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PRIORITY>
pub const MediaFormat_KEY_PRIORITY : String = "priority"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PROFILE>
pub const MediaFormat_KEY_PROFILE : String = "profile"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_PUSH_BLANK_BUFFERS_ON_STOP>
pub const MediaFormat_KEY_PUSH_BLANK_BUFFERS_ON_STOP : String = "push-blank-buffers-on-shutdown"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_QUALITY>
pub const MediaFormat_KEY_QUALITY : String = "quality"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_REPEAT_PREVIOUS_FRAME_AFTER>
pub const MediaFormat_KEY_REPEAT_PREVIOUS_FRAME_AFTER : String = "repeat-previous-frame-after"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_ROTATION>
pub const MediaFormat_KEY_ROTATION : String = "rotation-degrees"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_SAMPLE_RATE>
pub const MediaFormat_KEY_SAMPLE_RATE : String = "sample-rate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_SLICE_HEIGHT>
pub const MediaFormat_KEY_SLICE_HEIGHT : String = "slice-height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_SLOW_MOTION_MARKERS>
pub const MediaFormat_KEY_SLOW_MOTION_MARKERS : String = "slow-motion-markers"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_STRIDE>
pub const MediaFormat_KEY_STRIDE : String = "stride"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_TEMPORAL_LAYERING>
pub const MediaFormat_KEY_TEMPORAL_LAYERING : String = "ts-schema"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_TILE_HEIGHT>
pub const MediaFormat_KEY_TILE_HEIGHT : String = "tile-height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_TILE_WIDTH>
pub const MediaFormat_KEY_TILE_WIDTH : String = "tile-width"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_TRACK_ID>
pub const MediaFormat_KEY_TRACK_ID : String = "track-id"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_ENCODING_STATISTICS_LEVEL>
pub const MediaFormat_KEY_VIDEO_ENCODING_STATISTICS_LEVEL : String = "video-encoding-statistics-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_AVERAGE>
pub const MediaFormat_KEY_VIDEO_QP_AVERAGE : String = "video-qp-average"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_B_MAX>
pub const MediaFormat_KEY_VIDEO_QP_B_MAX : String = "video-qp-b-max"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_B_MIN>
pub const MediaFormat_KEY_VIDEO_QP_B_MIN : String = "video-qp-b-min"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_I_MAX>
pub const MediaFormat_KEY_VIDEO_QP_I_MAX : String = "video-qp-i-max"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_I_MIN>
pub const MediaFormat_KEY_VIDEO_QP_I_MIN : String = "video-qp-i-min"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_MAX>
pub const MediaFormat_KEY_VIDEO_QP_MAX : String = "video-qp-max"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_MIN>
pub const MediaFormat_KEY_VIDEO_QP_MIN : String = "video-qp-min"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_P_MAX>
pub const MediaFormat_KEY_VIDEO_QP_P_MAX : String = "video-qp-p-max"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_VIDEO_QP_P_MIN>
pub const MediaFormat_KEY_VIDEO_QP_P_MIN : String = "video-qp-p-min"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#KEY_WIDTH>
pub const MediaFormat_KEY_WIDTH : String = "width"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#LOG_SESSION_ID>
pub const MediaFormat_LOG_SESSION_ID : String = "log-session-id"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AAC>
pub const MediaFormat_MIMETYPE_AUDIO_AAC : String = "audio/mp4a-latm"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AAC_ELD>
pub const MediaFormat_MIMETYPE_AUDIO_AAC_ELD : String = "audio/mp4a.40.39"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AAC_HE_V1>
pub const MediaFormat_MIMETYPE_AUDIO_AAC_HE_V1 : String = "audio/mp4a.40.05"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AAC_HE_V2>
pub const MediaFormat_MIMETYPE_AUDIO_AAC_HE_V2 : String = "audio/mp4a.40.29"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AAC_LC>
pub const MediaFormat_MIMETYPE_AUDIO_AAC_LC : String = "audio/mp4a.40.02"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AAC_XHE>
pub const MediaFormat_MIMETYPE_AUDIO_AAC_XHE : String = "audio/mp4a.40.42"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AC3>
pub const MediaFormat_MIMETYPE_AUDIO_AC3 : String = "audio/ac3"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AC4>
pub const MediaFormat_MIMETYPE_AUDIO_AC4 : String = "audio/ac4"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AMR_NB>
pub const MediaFormat_MIMETYPE_AUDIO_AMR_NB : String = "audio/3gpp"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_AMR_WB>
pub const MediaFormat_MIMETYPE_AUDIO_AMR_WB : String = "audio/amr-wb"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_DOLBY_MAT>
pub const MediaFormat_MIMETYPE_AUDIO_DOLBY_MAT : String = "audio/vnd.dolby.mat"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_DOLBY_TRUEHD>
pub const MediaFormat_MIMETYPE_AUDIO_DOLBY_TRUEHD : String = "audio/vnd.dolby.mlp"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_DRA>
pub const MediaFormat_MIMETYPE_AUDIO_DRA : String = "audio/vnd.dra"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_DTS>
pub const MediaFormat_MIMETYPE_AUDIO_DTS : String = "audio/vnd.dts"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_DTS_HD>
pub const MediaFormat_MIMETYPE_AUDIO_DTS_HD : String = "audio/vnd.dts.hd"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_DTS_UHD>
pub const MediaFormat_MIMETYPE_AUDIO_DTS_UHD : String = "audio/vnd.dts.uhd"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_EAC3>
pub const MediaFormat_MIMETYPE_AUDIO_EAC3 : String = "audio/eac3"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_EAC3_JOC>
pub const MediaFormat_MIMETYPE_AUDIO_EAC3_JOC : String = "audio/eac3-joc"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_FLAC>
pub const MediaFormat_MIMETYPE_AUDIO_FLAC : String = "audio/flac"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_G711_ALAW>
pub const MediaFormat_MIMETYPE_AUDIO_G711_ALAW : String = "audio/g711-alaw"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_G711_MLAW>
pub const MediaFormat_MIMETYPE_AUDIO_G711_MLAW : String = "audio/g711-mlaw"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_IEC61937>
pub const MediaFormat_MIMETYPE_AUDIO_IEC61937 : String = "audio/x-iec61937"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEG>
pub const MediaFormat_MIMETYPE_AUDIO_MPEG : String = "audio/mpeg"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEGH_BL_L3>
pub const MediaFormat_MIMETYPE_AUDIO_MPEGH_BL_L3 : String = "audio/mhm1.03"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEGH_BL_L4>
pub const MediaFormat_MIMETYPE_AUDIO_MPEGH_BL_L4 : String = "audio/mhm1.04"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEGH_LC_L3>
pub const MediaFormat_MIMETYPE_AUDIO_MPEGH_LC_L3 : String = "audio/mhm1.0d"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEGH_LC_L4>
pub const MediaFormat_MIMETYPE_AUDIO_MPEGH_LC_L4 : String = "audio/mhm1.0e"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEGH_MHA1>
pub const MediaFormat_MIMETYPE_AUDIO_MPEGH_MHA1 : String = "audio/mha1"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MPEGH_MHM1>
pub const MediaFormat_MIMETYPE_AUDIO_MPEGH_MHM1 : String = "audio/mhm1"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_MSGSM>
pub const MediaFormat_MIMETYPE_AUDIO_MSGSM : String = "audio/gsm"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_OPUS>
pub const MediaFormat_MIMETYPE_AUDIO_OPUS : String = "audio/opus"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_QCELP>
pub const MediaFormat_MIMETYPE_AUDIO_QCELP : String = "audio/qcelp"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_RAW>
pub const MediaFormat_MIMETYPE_AUDIO_RAW : String = "audio/raw"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_SCRAMBLED>
pub const MediaFormat_MIMETYPE_AUDIO_SCRAMBLED : String = "audio/scrambled"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_AUDIO_VORBIS>
pub const MediaFormat_MIMETYPE_AUDIO_VORBIS : String = "audio/vorbis"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_IMAGE_ANDROID_HEIC>
pub const MediaFormat_MIMETYPE_IMAGE_ANDROID_HEIC : String = "image/vnd.android.heic"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_IMAGE_AVIF>
pub const MediaFormat_MIMETYPE_IMAGE_AVIF : String = "image/avif"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_TEXT_CEA_608>
pub const MediaFormat_MIMETYPE_TEXT_CEA_608 : String = "text/cea-608"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_TEXT_CEA_708>
pub const MediaFormat_MIMETYPE_TEXT_CEA_708 : String = "text/cea-708"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_TEXT_SUBRIP>
pub const MediaFormat_MIMETYPE_TEXT_SUBRIP : String = "application/x-subrip"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_TEXT_VTT>
pub const MediaFormat_MIMETYPE_TEXT_VTT : String = "text/vtt"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_AV1>
pub const MediaFormat_MIMETYPE_VIDEO_AV1 : String = "video/av01"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_AVC>
pub const MediaFormat_MIMETYPE_VIDEO_AVC : String = "video/avc"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_DOLBY_VISION>
pub const MediaFormat_MIMETYPE_VIDEO_DOLBY_VISION : String = "video/dolby-vision"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_H263>
pub const MediaFormat_MIMETYPE_VIDEO_H263 : String = "video/3gpp"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_HEVC>
pub const MediaFormat_MIMETYPE_VIDEO_HEVC : String = "video/hevc"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_MPEG2>
pub const MediaFormat_MIMETYPE_VIDEO_MPEG2 : String = "video/mpeg2"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_MPEG4>
pub const MediaFormat_MIMETYPE_VIDEO_MPEG4 : String = "video/mp4v-es"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_RAW>
pub const MediaFormat_MIMETYPE_VIDEO_RAW : String = "video/raw"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_SCRAMBLED>
pub const MediaFormat_MIMETYPE_VIDEO_SCRAMBLED : String = "video/scrambled"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_VP8>
pub const MediaFormat_MIMETYPE_VIDEO_VP8 : String = "video/x-vnd.on2.vp8"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MIMETYPE_VIDEO_VP9>
pub const MediaFormat_MIMETYPE_VIDEO_VP9 : String = "video/x-vnd.on2.vp9"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#PICTURE_TYPE_B>
pub const MediaFormat_PICTURE_TYPE_B : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#PICTURE_TYPE_I>
pub const MediaFormat_PICTURE_TYPE_I : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#PICTURE_TYPE_P>
pub const MediaFormat_PICTURE_TYPE_P : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#PICTURE_TYPE_UNKNOWN>
pub const MediaFormat_PICTURE_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#TYPE_BYTE_BUFFER>
pub const MediaFormat_TYPE_BYTE_BUFFER : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#TYPE_FLOAT>
pub const MediaFormat_TYPE_FLOAT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#TYPE_INTEGER>
pub const MediaFormat_TYPE_INTEGER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#TYPE_LONG>
pub const MediaFormat_TYPE_LONG : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#TYPE_NULL>
pub const MediaFormat_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#TYPE_STRING>
pub const MediaFormat_TYPE_STRING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#VIDEO_ENCODING_STATISTICS_LEVEL_1>
pub const MediaFormat_VIDEO_ENCODING_STATISTICS_LEVEL_1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#VIDEO_ENCODING_STATISTICS_LEVEL_NONE>
pub const MediaFormat_VIDEO_ENCODING_STATISTICS_LEVEL_NONE : Int32 = 0

///|
let m_media_format__contains_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"containsFeature", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true iff a feature of the given name exists in the format.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#containsFeature(java.lang.String)>
pub fn MediaFormat::contains_feature(
  self : MediaFormat,
  name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__contains_feature.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__contains_feature.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_format__contains_feature.release_args()
  value
}

///|
pub fn MediaFormat::contains_feature_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"containsKey", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true iff a key of the given name exists in the format.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#containsKey(java.lang.String)>
pub fn MediaFormat::contains_key(self : MediaFormat, name : String) -> Bool {
  let args = m_media_format__contains_key.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__contains_key.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_format__contains_key.release_args()
  value
}

///|
let m_media_format__create_audio_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"createAudioFormat", b"(Ljava/lang/String;II)Landroid/media/MediaFormat;",
  true,
)

///|
/// Creates a minimal audio format.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#createAudioFormat(java.lang.String,%20int,%20int)>
pub fn MediaFormat::create_audio_format(
  mime : String,
  sample_rate : Int32,
  channel_count : Int32,
) -> MediaFormat {
  let args = m_media_format__create_audio_format.borrow_args(3)
  args.set_string(0, mime)
  args.set_i32(1, sample_rate)
  args.set_i32(2, channel_count)
  let value = m_media_format__create_audio_format.invoke_static_obj(args)
  args.drop_locals()
  m_media_format__create_audio_format.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_format__create_subtitle_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"createSubtitleFormat", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaFormat;",
  true,
)

///|
/// Creates a minimal subtitle format.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#createSubtitleFormat(java.lang.String,%20java.lang.String)>
pub fn MediaFormat::create_subtitle_format(
  mime : String,
  language : String,
) -> MediaFormat {
  let args = m_media_format__create_subtitle_format.borrow_args(2)
  args.set_string(0, mime)
  args.set_string(1, language)
  let value = m_media_format__create_subtitle_format.invoke_static_obj(args)
  args.drop_locals()
  m_media_format__create_subtitle_format.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_format__create_video_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"createVideoFormat", b"(Ljava/lang/String;II)Landroid/media/MediaFormat;",
  true,
)

///|
/// Creates a minimal video format.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#createVideoFormat(java.lang.String,%20int,%20int)>
pub fn MediaFormat::create_video_format(
  mime : String,
  width : Int32,
  height : Int32,
) -> MediaFormat {
  let args = m_media_format__create_video_format.borrow_args(3)
  args.set_string(0, mime)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let value = m_media_format__create_video_format.invoke_static_obj(args)
  args.drop_locals()
  m_media_format__create_video_format.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_format__features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getFeatures", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `java.util.Set Set` view of the features contained in this MediaFormat.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getFeatures()>
pub fn MediaFormat::features(
  self : MediaFormat,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_format__features.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn MediaFormat::features_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getByteBuffer", b"(Ljava/lang/String;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Returns the value of a ByteBuffer key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getByteBuffer(java.lang.String)>
pub fn MediaFormat::get_byte_buffer(
  self : MediaFormat,
  name : String,
) -> @JavaNio.ByteBuffer? {
  let args = m_media_format__get_byte_buffer.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_byte_buffer.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_format__get_byte_buffer.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_media_format__get_byte_buffer_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getByteBuffer", b"(Ljava/lang/String;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Returns the value of a ByteBuffer key, or the default value if the key is missing.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getByteBuffer(java.lang.String,%20java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] MediaFormat::get_byte_buffer_byte_buffer(
  self : MediaFormat,
  name : String,
  default_value : T,
) -> @JavaNio.ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_byte_buffer_byte_buffer.borrow_args(2)
  args.set_string(0, name)
  let held1 = default_value.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_format__get_byte_buffer_byte_buffer.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_format__get_byte_buffer_byte_buffer.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNio.ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNio.ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn MediaFormat::get_byte_buffer_byte_buffer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_feature_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getFeatureEnabled", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns whether a feature is to be enabled (`true`) or disabled (`false`).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getFeatureEnabled(java.lang.String)>
pub fn MediaFormat::get_feature_enabled(
  self : MediaFormat,
  feature : String,
) -> Bool {
  let args = m_media_format__get_feature_enabled.borrow_args(1)
  args.set_string(0, feature)
  let value = m_media_format__get_feature_enabled.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_format__get_feature_enabled.release_args()
  value
}

///|
let m_media_format__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getFloat", b"(Ljava/lang/String;)F", false,
)

///|
/// Returns the value of a float key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getFloat(java.lang.String)>
pub fn MediaFormat::get_float(self : MediaFormat, name : String) -> Float {
  let args = m_media_format__get_float.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_media_format__get_float.release_args()
  value
}

///|
let m_media_format__get_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getFloat", b"(Ljava/lang/String;F)F", false,
)

///|
/// Returns the value of a float key, or the default value if the key is missing.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getFloat(java.lang.String,%20float)>
pub fn MediaFormat::get_float_float(
  self : MediaFormat,
  name : String,
  default_value : Float,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_float_float.borrow_args(2)
  args.set_string(0, name)
  args.set_f32(1, default_value)
  let value = m_media_format__get_float_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_media_format__get_float_float.release_args()
  value
}

///|
pub fn MediaFormat::get_float_float_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getInteger", b"(Ljava/lang/String;)I", false,
)

///|
/// Returns the value of an integer key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getInteger(java.lang.String)>
pub fn MediaFormat::get_integer(self : MediaFormat, name : String) -> Int32 {
  let args = m_media_format__get_integer.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_integer.invoke_i32(self.0, args)
  args.drop_locals()
  m_media_format__get_integer.release_args()
  value
}

///|
let m_media_format__get_integer_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getInteger", b"(Ljava/lang/String;I)I", false,
)

///|
/// Returns the value of an integer key, or the default value if the key is missing.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getInteger(java.lang.String,%20int)>
pub fn MediaFormat::get_integer_int(
  self : MediaFormat,
  name : String,
  default_value : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_integer_int.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, default_value)
  let value = m_media_format__get_integer_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_media_format__get_integer_int.release_args()
  value
}

///|
pub fn MediaFormat::get_integer_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getLong", b"(Ljava/lang/String;)J", false,
)

///|
/// Returns the value of a long key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getLong(java.lang.String)>
pub fn MediaFormat::get_long(self : MediaFormat, name : String) -> Int64 {
  let args = m_media_format__get_long.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_media_format__get_long.release_args()
  value
}

///|
let m_media_format__get_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getLong", b"(Ljava/lang/String;J)J", false,
)

///|
/// Returns the value of a long key, or the default value if the key is missing.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getLong(java.lang.String,%20long)>
pub fn MediaFormat::get_long_long(
  self : MediaFormat,
  name : String,
  default_value : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_long_long.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, default_value)
  let value = m_media_format__get_long_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_media_format__get_long_long.release_args()
  value
}

///|
pub fn MediaFormat::get_long_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getNumber", b"(Ljava/lang/String;)Ljava/lang/Number;",
  false,
)

///|
/// Returns the value of a numeric key.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getNumber(java.lang.String)>
pub fn MediaFormat::get_number(
  self : MediaFormat,
  name : String,
) -> @JavaLang.Number? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_number.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_number.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_format__get_number.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Number::from_jobject(obj))
  }
}

///|
pub fn MediaFormat::get_number_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_number_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getNumber", b"(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;",
  false,
)

///|
/// Returns the value of a numeric key, or the default value if the key is missing.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getNumber(java.lang.String,%20java.lang.Number)>
pub fn[T : @JavaLang.IsNumber] MediaFormat::get_number_number(
  self : MediaFormat,
  name : String,
  default_value : T,
) -> @JavaLang.Number raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_number_number.borrow_args(2)
  args.set_string(0, name)
  let held1 = default_value.as_number().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_format__get_number_number.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_format__get_number_number.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Number::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Number::from_jobject(obj)
  }
}

///|
pub fn MediaFormat::get_number_number_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of a string key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getString(java.lang.String)>
pub fn MediaFormat::get_string(self : MediaFormat, name : String) -> String? {
  let args = m_media_format__get_string.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_media_format__get_string.release_args()
  value
}

///|
let m_media_format__get_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getString", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of a string key, or the default value if the key is missing.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getString(java.lang.String,%20java.lang.String)>
pub fn MediaFormat::get_string_string(
  self : MediaFormat,
  name : String,
  default_value : String,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_string_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, default_value)
  let value = m_media_format__get_string_string.invoke_string(self.0, args)
  args.drop_locals()
  m_media_format__get_string_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaFormat::get_string_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__get_value_type_for_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getValueTypeForKey", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Returns the value type for a key.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getValueTypeForKey(java.lang.String)>
pub fn MediaFormat::get_value_type_for_key(
  self : MediaFormat,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__get_value_type_for_key.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_format__get_value_type_for_key.invoke_i32(self.0, args)
  args.drop_locals()
  m_media_format__get_value_type_for_key.release_args()
  value
}

///|
pub fn MediaFormat::get_value_type_for_key_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"getKeys", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `java.util.Set Set` view of the keys contained in this MediaFormat.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#getKeys()>
pub fn MediaFormat::keys(
  self : MediaFormat,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_format__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn MediaFormat::keys_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"<init>", b"()V", false,
)

///|
/// Creates an empty MediaFormat
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MediaFormat()>
pub fn MediaFormat::new() -> MediaFormat {
  let made = m_media_format__new.invoke_new_0()
  match made {
    Some(obj) => MediaFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_format__new_media_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"<init>", b"(Landroid/media/MediaFormat;)V", false,
)

///|
/// Create a copy of a media format object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#MediaFormat(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaFormat::new_media_format(
  other : T,
) -> MediaFormat raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_media_format__new_media_format.invoke_new_obj(
    other.as_media_format().as_jobject(),
  )
  match made {
    Some(obj) => MediaFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaFormat::new_media_format_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__remove_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"removeFeature", b"(Ljava/lang/String;)V", false,
)

///|
/// Removes a given feature setting if present.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#removeFeature(java.lang.String)>
pub fn MediaFormat::remove_feature(
  self : MediaFormat,
  name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__remove_feature.borrow_args(1)
  args.set_string(0, name)
  m_media_format__remove_feature.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__remove_feature.release_args()
}

///|
pub fn MediaFormat::remove_feature_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__remove_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"removeKey", b"(Ljava/lang/String;)V", false,
)

///|
/// Removes a value of a given key if present.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#removeKey(java.lang.String)>
pub fn MediaFormat::remove_key(
  self : MediaFormat,
  name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_format__remove_key.borrow_args(1)
  args.set_string(0, name)
  m_media_format__remove_key.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__remove_key.release_args()
}

///|
pub fn MediaFormat::remove_key_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_format__set_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"setByteBuffer", b"(Ljava/lang/String;Ljava/nio/ByteBuffer;)V",
  false,
)

///|
/// Sets the value of a ByteBuffer key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#setByteBuffer(java.lang.String,%20java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] MediaFormat::set_byte_buffer(
  self : MediaFormat,
  name : String,
  bytes : T?,
) -> Unit {
  let args = m_media_format__set_byte_buffer.borrow_args(2)
  args.set_string(0, name)
  let held1 = match bytes {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_byte_buffer().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_format__set_byte_buffer.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__set_byte_buffer.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_format__set_feature_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"setFeatureEnabled", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Sets whether a feature is to be enabled (`true`) or disabled (`false`).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#setFeatureEnabled(java.lang.String,%20boolean)>
pub fn MediaFormat::set_feature_enabled(
  self : MediaFormat,
  feature : String,
  enabled : Bool,
) -> Unit {
  let args = m_media_format__set_feature_enabled.borrow_args(2)
  args.set_string(0, feature)
  args.set_bool(1, enabled)
  m_media_format__set_feature_enabled.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__set_feature_enabled.release_args()
}

///|
let m_media_format__set_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"setFloat", b"(Ljava/lang/String;F)V", false,
)

///|
/// Sets the value of a float key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#setFloat(java.lang.String,%20float)>
pub fn MediaFormat::set_float(
  self : MediaFormat,
  name : String,
  value : Float,
) -> Unit {
  let args = m_media_format__set_float.borrow_args(2)
  args.set_string(0, name)
  args.set_f32(1, value)
  m_media_format__set_float.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__set_float.release_args()
}

///|
let m_media_format__set_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"setInteger", b"(Ljava/lang/String;I)V", false,
)

///|
/// Sets the value of an integer key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#setInteger(java.lang.String,%20int)>
pub fn MediaFormat::set_integer(
  self : MediaFormat,
  name : String,
  value : Int32,
) -> Unit {
  let args = m_media_format__set_integer.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, value)
  m_media_format__set_integer.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__set_integer.release_args()
}

///|
let m_media_format__set_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"setLong", b"(Ljava/lang/String;J)V", false,
)

///|
/// Sets the value of a long key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#setLong(java.lang.String,%20long)>
pub fn MediaFormat::set_long(
  self : MediaFormat,
  name : String,
  value : Int64,
) -> Unit {
  let args = m_media_format__set_long.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, value)
  m_media_format__set_long.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__set_long.release_args()
}

///|
let m_media_format__set_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"setString", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets the value of a string key.
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#setString(java.lang.String,%20java.lang.String)>
pub fn MediaFormat::set_string(
  self : MediaFormat,
  name : String,
  value : String?,
) -> Unit {
  let args = m_media_format__set_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string_opt(1, value)
  m_media_format__set_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_format__set_string.release_args()
}

///|
let m_media_format__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat#toString()>
pub fn MediaFormat::to_string_(self : MediaFormat) -> String {
  let value = m_media_format__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaFormat::cast(obj : T) -> MediaFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
