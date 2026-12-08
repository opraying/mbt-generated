///|
/// Schedule a countdown until a time in the future, with regular notifications on intervals along the way.
/// Docs: <https://developer.android.com/reference/android/os/CountDownTimer>
/// java: android.os.CountDownTimer
pub struct CountDownTimer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CountDownTimer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CountDownTimer with fn from_jobject(obj) {
  CountDownTimer(obj)
}

///|
pub impl @JniRuntime.JavaObject for CountDownTimer with fn static_class_name() {
  Some(b"android/os/CountDownTimer")
}

///|
pub impl Eq for CountDownTimer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CountDownTimer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CountDownTimer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CountDownTimer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CountDownTimer with Eq::{equal, not_equal}

///|
pub extend CountDownTimer with Hash::{hash_combine, hash}

///|
pub extend CountDownTimer with Show::{output, to_string}

///|
pub impl @debug.Debug for CountDownTimer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CountDownTimer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CountDownTimer with @debug.Debug::{to_repr}

///|
pub(open) trait IsCountDownTimer {
  fn as_count_down_timer(Self) -> CountDownTimer
}

///|
pub impl IsCountDownTimer for CountDownTimer with fn as_count_down_timer(self) {
  self
}

///|
pub extend CountDownTimer with IsCountDownTimer::{as_count_down_timer}

///|
pub impl @JavaLang.IsObject for CountDownTimer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CountDownTimer with @JavaLang.IsObject::{as_object}

///|
let m_count_down_timer__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CountDownTimer", b"cancel", b"()V", false,
)

///|
/// Cancel the countdown.
/// Docs: <https://developer.android.com/reference/android/os/CountDownTimer#cancel()>
pub fn CountDownTimer::cancel(self : CountDownTimer) -> Unit {
  m_count_down_timer__cancel.invoke_void_0(self.0)
}

///|
let m_count_down_timer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CountDownTimer", b"<init>", b"(JJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/CountDownTimer#CountDownTimer(long,%20long)>
pub fn CountDownTimer::new(
  millis_in_future : Int64,
  count_down_interval : Int64,
) -> CountDownTimer {
  let args = m_count_down_timer__new.borrow_args(2)
  args.set_i64(0, millis_in_future)
  args.set_i64(1, count_down_interval)
  let made = m_count_down_timer__new.invoke_new(args)
  m_count_down_timer__new.release_args()
  match made {
    Some(obj) => CountDownTimer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CountDownTimer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_count_down_timer__on_finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CountDownTimer", b"onFinish", b"()V", false,
)

///|
/// Callback fired when the time is up.
/// Docs: <https://developer.android.com/reference/android/os/CountDownTimer#onFinish()>
pub fn CountDownTimer::on_finish(self : CountDownTimer) -> Unit {
  m_count_down_timer__on_finish.invoke_void_0(self.0)
}

///|
let m_count_down_timer__on_tick : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CountDownTimer", b"onTick", b"(J)V", false,
)

///|
/// Callback fired on regular interval.
/// Docs: <https://developer.android.com/reference/android/os/CountDownTimer#onTick(long)>
pub fn CountDownTimer::on_tick(
  self : CountDownTimer,
  millis_until_finished : Int64,
) -> Unit {
  m_count_down_timer__on_tick.invoke_void_i64(self.0, millis_until_finished)
}

///|
let m_count_down_timer__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CountDownTimer", b"start", b"()Landroid/os/CountDownTimer;", false,
)

///|
/// Start the countdown.
/// Docs: <https://developer.android.com/reference/android/os/CountDownTimer#start()>
pub fn CountDownTimer::start(self : CountDownTimer) -> CountDownTimer? {
  let value = m_count_down_timer__start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CountDownTimer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CountDownTimer::cast(
  obj : T,
) -> CountDownTimer? {
  @JniRuntime.cast(obj.as_jobject())
}
