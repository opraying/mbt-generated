///|
/// Class that embodies one timed metadata access unit, including a time stamp, and raw uninterpreted byte-array extracted directly from the container.
/// Docs: <https://developer.android.com/reference/android/media/TimedMetaData>
/// java: android.media.TimedMetaData
pub struct TimedMetaData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimedMetaData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimedMetaData with fn from_jobject(obj) {
  TimedMetaData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimedMetaData with fn static_class_name() {
  Some(b"android/media/TimedMetaData")
}

///|
pub impl Eq for TimedMetaData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimedMetaData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimedMetaData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimedMetaData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimedMetaData with Eq::{equal, not_equal}

///|
pub extend TimedMetaData with Hash::{hash_combine, hash}

///|
pub extend TimedMetaData with Show::{output, to_string}

///|
pub impl @debug.Debug for TimedMetaData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimedMetaData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimedMetaData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimedMetaData {
  fn as_timed_meta_data(Self) -> TimedMetaData
}

///|
pub impl IsTimedMetaData for TimedMetaData with fn as_timed_meta_data(self) {
  self
}

///|
pub extend TimedMetaData with IsTimedMetaData::{as_timed_meta_data}

///|
pub impl @JavaLang.IsObject for TimedMetaData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimedMetaData with @JavaLang.IsObject::{as_object}

///|
let m_timed_meta_data__meta_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/TimedMetaData", b"getMetaData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/TimedMetaData#getMetaData()>
pub fn TimedMetaData::meta_data(
  self : TimedMetaData,
) -> @JniRuntime.JByteArray? {
  let value = m_timed_meta_data__meta_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_timed_meta_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/TimedMetaData", b"<init>", b"(J[B)V", false,
)

///|
/// Constructor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/TimedMetaData#TimedMetaData(long,%20byte[])>
pub fn TimedMetaData::new(
  timestamp_us : Int64,
  meta_data : @JniRuntime.JByteArray,
) -> TimedMetaData raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_timed_meta_data__new.borrow_args(2)
  args.set_i64(0, timestamp_us)
  let held1 = meta_data.as_jobject()
  args.set_obj(1, held1)
  let made = m_timed_meta_data__new.invoke_new(args)
  m_timed_meta_data__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimedMetaData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimedMetaData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TimedMetaData::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_timed_meta_data__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/TimedMetaData", b"getTimestamp", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/TimedMetaData#getTimestamp()>
pub fn TimedMetaData::timestamp(self : TimedMetaData) -> Int64 {
  let value = m_timed_meta_data__timestamp.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TimedMetaData::cast(
  obj : T,
) -> TimedMetaData? {
  @JniRuntime.cast(obj.as_jobject())
}
