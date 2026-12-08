///|
/// Class encapsulating subtitle data, as received through the `MediaPlayer.OnSubtitleDataListener` interface.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SubtitleData>
/// java: android.media.SubtitleData
pub struct SubtitleData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SubtitleData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SubtitleData with fn from_jobject(obj) {
  SubtitleData(obj)
}

///|
pub impl @JniRuntime.JavaObject for SubtitleData with fn static_class_name() {
  Some(b"android/media/SubtitleData")
}

///|
pub impl Eq for SubtitleData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SubtitleData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SubtitleData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SubtitleData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SubtitleData with Eq::{equal, not_equal}

///|
pub extend SubtitleData with Hash::{hash_combine, hash}

///|
pub extend SubtitleData with Show::{output, to_string}

///|
pub impl @debug.Debug for SubtitleData with fn to_repr(self) {
  @debug.Repr::opaque_("SubtitleData", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SubtitleData with @debug.Debug::{to_repr}

///|
pub(open) trait IsSubtitleData {
  fn as_subtitle_data(Self) -> SubtitleData
}

///|
pub impl IsSubtitleData for SubtitleData with fn as_subtitle_data(self) {
  self
}

///|
pub extend SubtitleData with IsSubtitleData::{as_subtitle_data}

///|
pub impl @JavaLang.IsObject for SubtitleData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SubtitleData with @JavaLang.IsObject::{as_object}

///|
let m_subtitle_data__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SubtitleData", b"getData", b"()[B", false,
)

///|
/// Returns the encoded data for the subtitle content.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SubtitleData#getData()>
pub fn SubtitleData::data(
  self : SubtitleData,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_subtitle_data__data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn SubtitleData::data_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_subtitle_data__duration_us : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SubtitleData", b"getDurationUs", b"()J", false,
)

///|
/// Returns the duration in microsecond during which the subtitle should be displayed.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SubtitleData#getDurationUs()>
pub fn SubtitleData::duration_us(
  self : SubtitleData,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_subtitle_data__duration_us.invoke_i64_0(self.0)
  value
}

///|
pub fn SubtitleData::duration_us_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_subtitle_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SubtitleData", b"<init>", b"(IJJ[B)V", false,
)

///|
/// Constructor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SubtitleData#SubtitleData(int,%20long,%20long,%20byte[])>
pub fn SubtitleData::new(
  track_index : Int32,
  start_time_us : Int64,
  duration_us : Int64,
  data : @JniRuntime.JByteArray,
) -> SubtitleData raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_subtitle_data__new.borrow_args(4)
  args.set_i32(0, track_index)
  args.set_i64(1, start_time_us)
  args.set_i64(2, duration_us)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  let made = m_subtitle_data__new.invoke_new(args)
  m_subtitle_data__new.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SubtitleData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SubtitleData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SubtitleData::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_subtitle_data__start_time_us : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SubtitleData", b"getStartTimeUs", b"()J", false,
)

///|
/// Returns the media time at which the subtitle should be displayed, expressed in microseconds.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SubtitleData#getStartTimeUs()>
pub fn SubtitleData::start_time_us(
  self : SubtitleData,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_subtitle_data__start_time_us.invoke_i64_0(self.0)
  value
}

///|
pub fn SubtitleData::start_time_us_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_subtitle_data__track_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SubtitleData", b"getTrackIndex", b"()I", false,
)

///|
/// Returns the index of the media player track which contains this subtitle data.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SubtitleData#getTrackIndex()>
pub fn SubtitleData::track_index(
  self : SubtitleData,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_subtitle_data__track_index.invoke_i32_0(self.0)
  value
}

///|
pub fn SubtitleData::track_index_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] SubtitleData::cast(obj : T) -> SubtitleData? {
  @JniRuntime.cast(obj.as_jobject())
}
