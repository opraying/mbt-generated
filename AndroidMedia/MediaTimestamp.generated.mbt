///|
/// An immutable object that represents the linear correlation between the media time and the system time.
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp>
/// java: android.media.MediaTimestamp
pub struct MediaTimestamp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaTimestamp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaTimestamp with fn from_jobject(obj) {
  MediaTimestamp(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaTimestamp with fn static_class_name() {
  Some(b"android/media/MediaTimestamp")
}

///|
pub impl Eq for MediaTimestamp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaTimestamp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaTimestamp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaTimestamp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaTimestamp with Eq::{equal, not_equal}

///|
pub extend MediaTimestamp with Hash::{hash_combine, hash}

///|
pub extend MediaTimestamp with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaTimestamp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaTimestamp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaTimestamp with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaTimestamp {
  fn as_media_timestamp(Self) -> MediaTimestamp
}

///|
pub impl IsMediaTimestamp for MediaTimestamp with fn as_media_timestamp(self) {
  self
}

///|
pub extend MediaTimestamp with IsMediaTimestamp::{as_media_timestamp}

///|
pub impl @JavaLang.IsObject for MediaTimestamp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaTimestamp with @JavaLang.IsObject::{as_object}

///|
let f_media_timestamp__timestamp_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaTimestamp", b"TIMESTAMP_UNKNOWN", b"Landroid/media/MediaTimestamp;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#TIMESTAMP_UNKNOWN>
pub fn MediaTimestamp::get_timestamp_unknown() -> MediaTimestamp? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_media_timestamp__timestamp_unknown.get_static_obj() {
    None => None
    Some(obj) => Some(MediaTimestamp::from_jobject(obj))
  }
}

///|
pub fn MediaTimestamp::timestamp_unknown_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_timestamp__anchor_media_time_us : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"getAnchorMediaTimeUs", b"()J", false,
)

///|
/// Get the media time of the anchor in microseconds.
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#getAnchorMediaTimeUs()>
pub fn MediaTimestamp::anchor_media_time_us(self : MediaTimestamp) -> Int64 {
  let value = m_media_timestamp__anchor_media_time_us.invoke_i64_0(self.0)
  value
}

///|
let m_media_timestamp__anchor_system_nano_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"getAnchorSystemNanoTime", b"()J", false,
)

///|
/// Get the `java.lang.System#nanoTime system time` corresponding to the media time in nanoseconds.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#getAnchorSystemNanoTime()>
pub fn MediaTimestamp::anchor_system_nano_time(
  self : MediaTimestamp,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_timestamp__anchor_system_nano_time.invoke_i64_0(self.0)
  value
}

///|
pub fn MediaTimestamp::anchor_system_nano_time_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_timestamp__anchor_sytem_nano_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"getAnchorSytemNanoTime", b"()J", false,
)

///|
/// Get the `java.lang.System#nanoTime system time` corresponding to the media time in nanoseconds.
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#getAnchorSytemNanoTime()>
pub fn MediaTimestamp::anchor_sytem_nano_time(self : MediaTimestamp) -> Int64 {
  let value = m_media_timestamp__anchor_sytem_nano_time.invoke_i64_0(self.0)
  value
}

///|
let m_media_timestamp__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaTimestamp::equals(
  self : MediaTimestamp,
  obj : T,
) -> Bool {
  let value = m_media_timestamp__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_media_timestamp__media_clock_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"getMediaClockRate", b"()F", false,
)

///|
/// Get the rate of the media clock in relation to the system time.
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#getMediaClockRate()>
pub fn MediaTimestamp::media_clock_rate(self : MediaTimestamp) -> Float {
  let value = m_media_timestamp__media_clock_rate.invoke_f32_0(self.0)
  value
}

///|
let m_media_timestamp__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"<init>", b"(JJF)V", false,
)

///|
/// Constructor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#MediaTimestamp(long,%20long,%20float)>
pub fn MediaTimestamp::new(
  media_time_us : Int64,
  nano_time_ns : Int64,
  clock_rate : Float,
) -> MediaTimestamp raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_timestamp__new.borrow_args(3)
  args.set_i64(0, media_time_us)
  args.set_i64(1, nano_time_ns)
  args.set_f32(2, clock_rate)
  let made = m_media_timestamp__new.invoke_new(args)
  m_media_timestamp__new.release_args()
  match made {
    Some(obj) => MediaTimestamp::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaTimestamp::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaTimestamp::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_timestamp__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaTimestamp", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaTimestamp#toString()>
pub fn MediaTimestamp::to_string_(self : MediaTimestamp) -> String? {
  let value = m_media_timestamp__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaTimestamp::cast(
  obj : T,
) -> MediaTimestamp? {
  @JniRuntime.cast(obj.as_jobject())
}
