///|
/// This represents a timer, a stopwatch, or a countdown to an event.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference>
/// java: androidx.core.app.NotificationCompat$Metric$TimeDifference
pub struct NotificationCompat_Metric_TimeDifference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_TimeDifference with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_TimeDifference with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_TimeDifference(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_TimeDifference with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$TimeDifference")
}

///|
pub impl Eq for NotificationCompat_Metric_TimeDifference with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_TimeDifference with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_TimeDifference with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_TimeDifference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_TimeDifference with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric_TimeDifference with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_Metric_TimeDifference with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_Metric_TimeDifference with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_TimeDifference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_TimeDifference with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric_TimeDifference {
  fn as_notification_compat_metric_time_difference(Self) -> NotificationCompat_Metric_TimeDifference
}

///|
pub impl IsNotificationCompat_Metric_TimeDifference for NotificationCompat_Metric_TimeDifference with fn as_notification_compat_metric_time_difference(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_TimeDifference with IsNotificationCompat_Metric_TimeDifference::{
  as_notification_compat_metric_time_difference,
}

///|
pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_TimeDifference with fn as_notification_compat_metric_metric_value(
  self,
) {
  NotificationCompat_Metric_MetricValue::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_TimeDifference with IsNotificationCompat_Metric_MetricValue::{
  as_notification_compat_metric_metric_value,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_TimeDifference with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_TimeDifference with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#FORMAT_ADAPTIVE>
pub const NotificationCompat_Metric_TimeDifference_FORMAT_ADAPTIVE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#FORMAT_CHRONOMETER>
pub const NotificationCompat_Metric_TimeDifference_FORMAT_CHRONOMETER : Int32 = 2

///|
let m_notification_compat_metric_time_difference__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric_TimeDifference::equals(
  self : NotificationCompat_Metric_TimeDifference,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_time_difference__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_time_difference__for_paused_stopwatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"forPausedStopwatch",
  b"(Ljava/time/Duration;I)Landroidx/core/app/NotificationCompat$Metric$TimeDifference;",
  true,
)

///|
/// Creates a "paused stopwatch" metric, showing the `elapsedTime`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#forPausedStopwatch(java.time.Duration,%20int)>
pub fn[T : @JavaTime.IsDuration] NotificationCompat_Metric_TimeDifference::for_paused_stopwatch(
  elapsed_time : T,
  format : Int32,
) -> NotificationCompat_Metric_TimeDifference {
  let args = m_notification_compat_metric_time_difference__for_paused_stopwatch.borrow_args(
    2,
  )
  let held0 = elapsed_time.as_duration().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let value = m_notification_compat_metric_time_difference__for_paused_stopwatch.invoke_static_obj(
    args,
  )
  m_notification_compat_metric_time_difference__for_paused_stopwatch.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_TimeDifference::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_TimeDifference::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_time_difference__for_paused_timer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"forPausedTimer",
  b"(Ljava/time/Duration;I)Landroidx/core/app/NotificationCompat$Metric$TimeDifference;",
  true,
)

///|
/// Creates a "paused timer" metric, showing the `remainingTime`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#forPausedTimer(java.time.Duration,%20int)>
pub fn[T : @JavaTime.IsDuration] NotificationCompat_Metric_TimeDifference::for_paused_timer(
  remaining_time : T,
  format : Int32,
) -> NotificationCompat_Metric_TimeDifference {
  let args = m_notification_compat_metric_time_difference__for_paused_timer.borrow_args(
    2,
  )
  let held0 = remaining_time.as_duration().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let value = m_notification_compat_metric_time_difference__for_paused_timer.invoke_static_obj(
    args,
  )
  m_notification_compat_metric_time_difference__for_paused_timer.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_TimeDifference::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_TimeDifference::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_time_difference__for_stopwatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"forStopwatch",
  b"(Ljava/time/Instant;I)Landroidx/core/app/NotificationCompat$Metric$TimeDifference;",
  true,
)

///|
/// Creates a "running stopwatch" metric, which will show the time elapsed since `startTime`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#forStopwatch(java.time.Instant,%20int)>
pub fn[T : @JavaTime.IsInstant] NotificationCompat_Metric_TimeDifference::for_stopwatch(
  start_time : T,
  format : Int32,
) -> NotificationCompat_Metric_TimeDifference {
  let args = m_notification_compat_metric_time_difference__for_stopwatch.borrow_args(
    2,
  )
  let held0 = start_time.as_instant().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let value = m_notification_compat_metric_time_difference__for_stopwatch.invoke_static_obj(
    args,
  )
  m_notification_compat_metric_time_difference__for_stopwatch.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_TimeDifference::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_TimeDifference::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_time_difference__for_stopwatch_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"forStopwatch",
  b"(JI)Landroidx/core/app/NotificationCompat$Metric$TimeDifference;", true,
)

///|
/// Creates a "running stopwatch" metric, which will show the time elapsed since `startTime`, specified in the `SystemClock#elapsedRealtime()` frame of reference.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#forStopwatch(long,%20int)>
pub fn NotificationCompat_Metric_TimeDifference::for_stopwatch_long_int(
  start_time : Int64,
  format : Int32,
) -> NotificationCompat_Metric_TimeDifference {
  let args = m_notification_compat_metric_time_difference__for_stopwatch_long_int.borrow_args(
    2,
  )
  args.set_i64(0, start_time)
  args.set_i32(1, format)
  let value = m_notification_compat_metric_time_difference__for_stopwatch_long_int.invoke_static_obj(
    args,
  )
  m_notification_compat_metric_time_difference__for_stopwatch_long_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_TimeDifference::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_TimeDifference::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_time_difference__for_timer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"forTimer", b"(Ljava/time/Instant;I)Landroidx/core/app/NotificationCompat$Metric$TimeDifference;",
  true,
)

///|
/// Creates a "running timer" metric, which will show a countdown to `endTime`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#forTimer(java.time.Instant,%20int)>
pub fn[T : @JavaTime.IsInstant] NotificationCompat_Metric_TimeDifference::for_timer(
  end_time : T,
  format : Int32,
) -> NotificationCompat_Metric_TimeDifference {
  let args = m_notification_compat_metric_time_difference__for_timer.borrow_args(
    2,
  )
  let held0 = end_time.as_instant().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let value = m_notification_compat_metric_time_difference__for_timer.invoke_static_obj(
    args,
  )
  m_notification_compat_metric_time_difference__for_timer.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_TimeDifference::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_TimeDifference::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_time_difference__for_timer_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"forTimer", b"(JI)Landroidx/core/app/NotificationCompat$Metric$TimeDifference;",
  true,
)

///|
/// Creates a "running timer" metric, which will show a countdown to `endTime`, specified in the `SystemClock#elapsedRealtime()` frame of reference.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#forTimer(long,%20int)>
pub fn NotificationCompat_Metric_TimeDifference::for_timer_long_int(
  end_time : Int64,
  format : Int32,
) -> NotificationCompat_Metric_TimeDifference {
  let args = m_notification_compat_metric_time_difference__for_timer_long_int.borrow_args(
    2,
  )
  args.set_i64(0, end_time)
  args.set_i32(1, format)
  let value = m_notification_compat_metric_time_difference__for_timer_long_int.invoke_static_obj(
    args,
  )
  m_notification_compat_metric_time_difference__for_timer_long_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_TimeDifference::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_TimeDifference::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_time_difference__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"getFormat", b"()I",
  false,
)

///|
/// Formatting option for the timer/stopwatch.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#getFormat()>
pub fn NotificationCompat_Metric_TimeDifference::format(
  self : NotificationCompat_Metric_TimeDifference,
) -> Int32 {
  let value = m_notification_compat_metric_time_difference__format.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_time_difference__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#hashCode()>
pub fn NotificationCompat_Metric_TimeDifference::hash_code(
  self : NotificationCompat_Metric_TimeDifference,
) -> Int32 {
  let value = m_notification_compat_metric_time_difference__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_time_difference__is_stopwatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"isStopwatch",
  b"()Z", false,
)

///|
/// Whether this `TimeDifference` value represents a stopwatch -- when running, it counts up from `#getZeroTime()` (or `#getZeroElapsedRealtime()`).
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#isStopwatch()>
pub fn NotificationCompat_Metric_TimeDifference::is_stopwatch(
  self : NotificationCompat_Metric_TimeDifference,
) -> Bool {
  let value = m_notification_compat_metric_time_difference__is_stopwatch.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_time_difference__is_timer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"isTimer", b"()Z",
  false,
)

///|
/// Whether this `TimeDifference` value represents a timer -- when running, it counts down to `#getZeroTime()` (or `#getZeroElapsedRealtime()`).
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#isTimer()>
pub fn NotificationCompat_Metric_TimeDifference::is_timer(
  self : NotificationCompat_Metric_TimeDifference,
) -> Bool {
  let value = m_notification_compat_metric_time_difference__is_timer.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_time_difference__paused_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"getPausedDuration",
  b"()Ljava/time/Duration;", false,
)

///|
/// The fixed time difference, for a paused timer or stopwatch.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#getPausedDuration()>
pub fn NotificationCompat_Metric_TimeDifference::paused_duration(
  self : NotificationCompat_Metric_TimeDifference,
) -> @JavaTime.Duration? {
  let value = m_notification_compat_metric_time_difference__paused_duration.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Duration::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_time_difference__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#toString()>
pub fn NotificationCompat_Metric_TimeDifference::to_string_(
  self : NotificationCompat_Metric_TimeDifference,
) -> String {
  let value = m_notification_compat_metric_time_difference__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_metric_time_difference__zero_elapsed_realtime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"getZeroElapsedRealtime",
  b"()Ljava/lang/Long;", false,
)

///|
/// The elapsed realtime at which the time difference is zero.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#getZeroElapsedRealtime()>
pub fn NotificationCompat_Metric_TimeDifference::zero_elapsed_realtime(
  self : NotificationCompat_Metric_TimeDifference,
) -> @JavaLang.Long? {
  let value = m_notification_compat_metric_time_difference__zero_elapsed_realtime.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_time_difference__zero_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$TimeDifference", b"getZeroTime",
  b"()Ljava/time/Instant;", false,
)

///|
/// The `Instant` at which the time difference is zero.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference#getZeroTime()>
pub fn NotificationCompat_Metric_TimeDifference::zero_time(
  self : NotificationCompat_Metric_TimeDifference,
) -> @JavaTime.Instant? {
  let value = m_notification_compat_metric_time_difference__zero_time.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Instant::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_TimeDifference::cast(
  obj : T,
) -> NotificationCompat_Metric_TimeDifference? {
  @JniRuntime.cast(obj.as_jobject())
}
