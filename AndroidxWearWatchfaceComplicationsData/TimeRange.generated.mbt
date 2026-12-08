///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange>
/// java: androidx.wear.watchface.complications.data.TimeRange
pub struct TimeRange(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeRange with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeRange with fn from_jobject(obj) {
  TimeRange(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeRange with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/TimeRange")
}

///|
pub impl Eq for TimeRange with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeRange with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeRange with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeRange with Eq::{equal, not_equal}

///|
pub extend TimeRange with Hash::{hash_combine, hash}

///|
pub extend TimeRange with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeRange with fn to_repr(self) {
  @debug.Repr::opaque_("TimeRange", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeRange {
  fn as_time_range(Self) -> TimeRange
}

///|
pub impl IsTimeRange for TimeRange with fn as_time_range(self) {
  self
}

///|
pub extend TimeRange with IsTimeRange::{as_time_range}

///|
pub impl @JavaLang.IsObject for TimeRange with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeRange with @JavaLang.IsObject::{as_object}

///|
let f_time_range__always : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"ALWAYS", b"Landroidx/wear/watchface/complications/data/TimeRange;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#ALWAYS>
pub fn TimeRange::get_always() -> TimeRange {
  match f_time_range__always.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange::from_jobject(obj)
  }
}

///|
let f_time_range__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"Companion", b"Landroidx/wear/watchface/complications/data/TimeRange$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#Companion>
pub fn TimeRange::get_companion() -> TimeRange_Companion {
  match f_time_range__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeRange_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange_Companion::from_jobject(obj)
  }
}

///|
let m_time_range__after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"after", b"(Ljava/time/Instant;)Landroidx/wear/watchface/complications/data/TimeRange;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#after(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeRange::after(
  start_instant : T,
) -> TimeRange {
  let value = m_time_range__after.invoke_static_obj_obj(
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
let m_time_range__before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"before", b"(Ljava/time/Instant;)Landroidx/wear/watchface/complications/data/TimeRange;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#before(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeRange::before(end_instant : T) -> TimeRange {
  let value = m_time_range__before.invoke_static_obj_obj(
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
let m_time_range__between : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"between", b"(Ljava/time/Instant;Ljava/time/Instant;)Landroidx/wear/watchface/complications/data/TimeRange;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#between(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] TimeRange::between(
  start_instant : T0,
  end_instant : T1,
) -> TimeRange {
  let args = m_time_range__between.borrow_args(2)
  let held0 = start_instant.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = end_instant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_range__between.invoke_static_obj(args)
  m_time_range__between.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange::from_jobject(obj)
  }
}

///|
let m_time_range__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"contains", b"(Ljava/time/Instant;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#contains(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeRange::contains(
  self : TimeRange,
  date_time_millis : T,
) -> Bool {
  let value = m_time_range__contains.invoke_bool_obj(
    self.0,
    date_time_millis.as_instant().as_jobject(),
  )
  value
}

///|
let m_time_range__end_date_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"getEndDateTimeMillis",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#getEndDateTimeMillis()>
pub fn TimeRange::end_date_time_millis(self : TimeRange) -> @JavaTime.Instant {
  let value = m_time_range__end_date_time_millis.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_time_range__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeRange::equals(
  self : TimeRange,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_time_range__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_time_range__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#hashCode()>
pub fn TimeRange::hash_code(self : TimeRange) -> Int32 {
  let value = m_time_range__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_time_range__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"<init>", b"(Ljava/time/Instant;Ljava/time/Instant;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#TimeRange(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] TimeRange::new(
  start_date_time_millis : T0,
  end_date_time_millis : T1,
) -> TimeRange {
  let args = m_time_range__new.borrow_args(2)
  let held0 = start_date_time_millis.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = end_date_time_millis.as_instant().as_jobject()
  args.set_obj(1, held1)
  let made = m_time_range__new.invoke_new(args)
  m_time_range__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimeRange::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_range__start_date_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"getStartDateTimeMillis",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#getStartDateTimeMillis()>
pub fn TimeRange::start_date_time_millis(self : TimeRange) -> @JavaTime.Instant {
  let value = m_time_range__start_date_time_millis.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_time_range__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeRange", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeRange#toString()>
pub fn TimeRange::to_string_(self : TimeRange) -> String {
  let value = m_time_range__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeRange::cast(obj : T) -> TimeRange? {
  @JniRuntime.cast(obj.as_jobject())
}
