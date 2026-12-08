///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval>
/// java: androidx.wear.watchface.complications.datasource.TimeInterval
pub struct TimeInterval(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeInterval with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeInterval with fn from_jobject(obj) {
  TimeInterval(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeInterval with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/datasource/TimeInterval")
}

///|
pub impl Eq for TimeInterval with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeInterval with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeInterval with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeInterval with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeInterval with Eq::{equal, not_equal}

///|
pub extend TimeInterval with Hash::{hash_combine, hash}

///|
pub extend TimeInterval with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeInterval with fn to_repr(self) {
  @debug.Repr::opaque_("TimeInterval", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeInterval with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeInterval {
  fn as_time_interval(Self) -> TimeInterval
}

///|
pub impl IsTimeInterval for TimeInterval with fn as_time_interval(self) {
  self
}

///|
pub extend TimeInterval with IsTimeInterval::{as_time_interval}

///|
pub impl @JavaLang.IsObject for TimeInterval with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeInterval with @JavaLang.IsObject::{as_object}

///|
let m_time_interval__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"getEnd", b"()Ljava/time/Instant;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#getEnd()>
pub fn TimeInterval::end(self : TimeInterval) -> @JavaTime.Instant {
  let value = m_time_interval__end.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_time_interval__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeInterval::equals(
  self : TimeInterval,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_time_interval__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_time_interval__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#hashCode()>
pub fn TimeInterval::hash_code(self : TimeInterval) -> Int32 {
  let value = m_time_interval__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_time_interval__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"<init>", b"(Ljava/time/Instant;Ljava/time/Instant;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#TimeInterval(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] TimeInterval::new(
  start : T0,
  end : T1,
) -> TimeInterval {
  let args = m_time_interval__new.borrow_args(2)
  let held0 = start.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = end.as_instant().as_jobject()
  args.set_obj(1, held1)
  let made = m_time_interval__new.invoke_new(args)
  m_time_interval__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimeInterval::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeInterval::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_interval__set_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"setEnd", b"(Ljava/time/Instant;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#setEnd(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeInterval::set_end(
  self : TimeInterval,
  arg0 : T,
) -> Unit {
  m_time_interval__set_end.invoke_void_obj(
    self.0,
    arg0.as_instant().as_jobject(),
  )
}

///|
let m_time_interval__set_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"setStart",
  b"(Ljava/time/Instant;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#setStart(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeInterval::set_start(
  self : TimeInterval,
  arg0 : T,
) -> Unit {
  m_time_interval__set_start.invoke_void_obj(
    self.0,
    arg0.as_instant().as_jobject(),
  )
}

///|
let m_time_interval__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"getStart",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#getStart()>
pub fn TimeInterval::start(self : TimeInterval) -> @JavaTime.Instant {
  let value = m_time_interval__start.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_time_interval__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimeInterval", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimeInterval#toString()>
pub fn TimeInterval::to_string_(self : TimeInterval) -> String {
  let value = m_time_interval__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeInterval::cast(obj : T) -> TimeInterval? {
  @JniRuntime.cast(obj.as_jobject())
}
