///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime>
/// java: androidx.wear.watchface.MockTime
pub struct MockTime(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MockTime with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MockTime with fn from_jobject(obj) {
  MockTime(obj)
}

///|
pub impl @JniRuntime.JavaObject for MockTime with fn static_class_name() {
  Some(b"androidx/wear/watchface/MockTime")
}

///|
pub impl Eq for MockTime with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MockTime with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MockTime with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MockTime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MockTime with Eq::{equal, not_equal}

///|
pub extend MockTime with Hash::{hash_combine, hash}

///|
pub extend MockTime with Show::{output, to_string}

///|
pub impl @debug.Debug for MockTime with fn to_repr(self) {
  @debug.Repr::opaque_("MockTime", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MockTime with @debug.Debug::{to_repr}

///|
pub(open) trait IsMockTime {
  fn as_mock_time(Self) -> MockTime
}

///|
pub impl IsMockTime for MockTime with fn as_mock_time(self) {
  self
}

///|
pub extend MockTime with IsMockTime::{as_mock_time}

///|
pub impl @JavaLang.IsObject for MockTime with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MockTime with @JavaLang.IsObject::{as_object}

///|
let m_mock_time__apply_mock_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"applyMockTime", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#applyMockTime(long)>
pub fn MockTime::apply_mock_time(self : MockTime, time_millis : Int64) -> Int64 {
  let args = m_mock_time__apply_mock_time.borrow_args(1)
  args.set_i64(0, time_millis)
  let value = m_mock_time__apply_mock_time.invoke_i64(self.0, args)
  m_mock_time__apply_mock_time.release_args()
  value
}

///|
let m_mock_time__max_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"getMaxTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#getMaxTime()>
pub fn MockTime::max_time(self : MockTime) -> Int64 {
  let value = m_mock_time__max_time.invoke_i64_0(self.0)
  value
}

///|
let m_mock_time__min_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"getMinTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#getMinTime()>
pub fn MockTime::min_time(self : MockTime) -> Int64 {
  let value = m_mock_time__min_time.invoke_i64_0(self.0)
  value
}

///|
let m_mock_time__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"<init>", b"(DJJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#MockTime(double,%20long,%20long)>
pub fn MockTime::new(
  speed : Double,
  min_time : Int64,
  max_time : Int64,
) -> MockTime {
  let args = m_mock_time__new.borrow_args(3)
  args.set_f64(0, speed)
  args.set_i64(1, min_time)
  args.set_i64(2, max_time)
  let made = m_mock_time__new.invoke_new(args)
  m_mock_time__new.release_args()
  match made {
    Some(obj) => MockTime::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MockTime::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mock_time__set_max_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"setMaxTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#setMaxTime(long)>
pub fn MockTime::set_max_time(self : MockTime, arg0 : Int64) -> Unit {
  m_mock_time__set_max_time.invoke_void_i64(self.0, arg0)
}

///|
let m_mock_time__set_min_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"setMinTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#setMinTime(long)>
pub fn MockTime::set_min_time(self : MockTime, arg0 : Int64) -> Unit {
  m_mock_time__set_min_time.invoke_void_i64(self.0, arg0)
}

///|
let m_mock_time__set_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"setSpeed", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#setSpeed(double)>
pub fn MockTime::set_speed(self : MockTime, arg0 : Double) -> Unit {
  m_mock_time__set_speed.invoke_void_f64(self.0, arg0)
}

///|
let m_mock_time__speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MockTime", b"getSpeed", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MockTime#getSpeed()>
pub fn MockTime::speed(self : MockTime) -> Double {
  let value = m_mock_time__speed.invoke_f64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MockTime::cast(obj : T) -> MockTime? {
  @JniRuntime.cast(obj.as_jobject())
}
