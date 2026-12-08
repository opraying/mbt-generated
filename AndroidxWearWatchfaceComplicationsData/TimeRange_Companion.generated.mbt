///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange.Companion>
/// java: androidx.wear.watchface.complications.data.TimeRange$Companion
pub struct TimeRange_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeRange_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeRange_Companion with fn from_jobject(
  obj,
) {
  TimeRange_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeRange_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/TimeRange$Companion")
}

///|
pub impl Eq for TimeRange_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeRange_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeRange_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeRange_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeRange_Companion with Eq::{equal, not_equal}

///|
pub extend TimeRange_Companion with Hash::{hash_combine, hash}

///|
pub extend TimeRange_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeRange_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeRange_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeRange_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeRange_Companion {
  fn as_time_range_companion(Self) -> TimeRange_Companion
}

///|
pub impl IsTimeRange_Companion for TimeRange_Companion with fn as_time_range_companion(
  self,
) {
  self
}

///|
pub extend TimeRange_Companion with IsTimeRange_Companion::{
  as_time_range_companion,
}

///|
pub impl @JavaLang.IsObject for TimeRange_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeRange_Companion with @JavaLang.IsObject::{as_object}

///|
let m_time_range_companion__after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange$Companion", b"after", b"(Ljava/time/Instant;)Landroidx/wear/watchface/complications/data/TimeRange;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange.Companion#after(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeRange_Companion::after(
  self : TimeRange_Companion,
  start_instant : T,
) -> TimeRange {
  let value = m_time_range_companion__after.invoke_obj_obj(
    self.0,
    start_instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange::from_jobject(obj)
  }
}

///|
let m_time_range_companion__before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange$Companion", b"before", b"(Ljava/time/Instant;)Landroidx/wear/watchface/complications/data/TimeRange;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange.Companion#before(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeRange_Companion::before(
  self : TimeRange_Companion,
  end_instant : T,
) -> TimeRange {
  let value = m_time_range_companion__before.invoke_obj_obj(
    self.0,
    end_instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange::from_jobject(obj)
  }
}

///|
let m_time_range_companion__between : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange$Companion", b"between",
  b"(Ljava/time/Instant;Ljava/time/Instant;)Landroidx/wear/watchface/complications/data/TimeRange;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange.Companion#between(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] TimeRange_Companion::between(
  self : TimeRange_Companion,
  start_instant : T0,
  end_instant : T1,
) -> TimeRange {
  let value = m_time_range_companion__between.invoke_obj_obj_obj(
    self.0,
    start_instant.as_instant().as_jobject(),
    end_instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeRange_Companion::cast(
  obj : T,
) -> TimeRange_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
