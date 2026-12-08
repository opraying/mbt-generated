///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText>
/// java: androidx.wear.watchface.complications.data.TimeDifferenceComplicationText
pub struct TimeDifferenceComplicationText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceComplicationText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceComplicationText with fn from_jobject(
  obj,
) {
  TimeDifferenceComplicationText(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceComplicationText with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText",
  )
}

///|
pub impl Eq for TimeDifferenceComplicationText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeDifferenceComplicationText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeDifferenceComplicationText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeDifferenceComplicationText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeDifferenceComplicationText with Eq::{equal, not_equal}

///|
pub extend TimeDifferenceComplicationText with Hash::{hash_combine, hash}

///|
pub extend TimeDifferenceComplicationText with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeDifferenceComplicationText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeDifferenceComplicationText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeDifferenceComplicationText with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeDifferenceComplicationText {
  fn as_time_difference_complication_text(Self) -> TimeDifferenceComplicationText
}

///|
pub impl IsTimeDifferenceComplicationText for TimeDifferenceComplicationText with fn as_time_difference_complication_text(
  self,
) {
  self
}

///|
pub extend TimeDifferenceComplicationText with IsTimeDifferenceComplicationText::{
  as_time_difference_complication_text,
}

///|
pub impl IsComplicationText for TimeDifferenceComplicationText with fn as_complication_text(
  self,
) {
  ComplicationText::from_jobject(self.0)
}

///|
pub extend TimeDifferenceComplicationText with IsComplicationText::{
  as_complication_text,
}

///|
pub impl @JavaLang.IsObject for TimeDifferenceComplicationText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeDifferenceComplicationText with @JavaLang.IsObject::{as_object}

///|
let m_time_difference_complication_text__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeDifferenceComplicationText::equals(
  self : TimeDifferenceComplicationText,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_time_difference_complication_text__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_time_difference_complication_text__get_next_change_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"getNextChangeTime",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#getNextChangeTime(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TimeDifferenceComplicationText::get_next_change_time(
  self : TimeDifferenceComplicationText,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_time_difference_complication_text__get_next_change_time.invoke_obj_obj(
    self.0,
    after_instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_time_difference_complication_text__get_text_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"getTextAt",
  b"(Landroid/content/res/Resources;Ljava/time/Instant;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#getTextAt(android.content.res.Resources,%20java.time.Instant)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @JavaTime.IsInstant] TimeDifferenceComplicationText::get_text_at(
  self : TimeDifferenceComplicationText,
  resources : T0,
  instant : T1,
) -> @JavaLang.CharSequence {
  let value = m_time_difference_complication_text__get_text_at.invoke_obj_obj_obj(
    self.0,
    resources.as_resources().as_jobject(),
    instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_time_difference_complication_text__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#hashCode()>
pub fn TimeDifferenceComplicationText::hash_code(
  self : TimeDifferenceComplicationText,
) -> Int32 {
  let value = m_time_difference_complication_text__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_time_difference_complication_text__is_always_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"isAlwaysEmpty",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#isAlwaysEmpty()>
pub fn TimeDifferenceComplicationText::is_always_empty(
  self : TimeDifferenceComplicationText,
) -> Bool {
  let value = m_time_difference_complication_text__is_always_empty.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_time_difference_complication_text__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"isPlaceholder",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#isPlaceholder()>
pub fn TimeDifferenceComplicationText::is_placeholder(
  self : TimeDifferenceComplicationText,
) -> Bool {
  let value = m_time_difference_complication_text__is_placeholder.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_time_difference_complication_text__minimum_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"getMinimumTimeUnit",
  b"()Ljava/util/concurrent/TimeUnit;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#getMinimumTimeUnit()>
pub fn TimeDifferenceComplicationText::minimum_time_unit(
  self : TimeDifferenceComplicationText,
) -> @JavaUtilConcurrent.TimeUnit? {
  let value = m_time_difference_complication_text__minimum_time_unit.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.TimeUnit::from_jobject(obj))
  }
}

///|
let m_time_difference_complication_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"<init>",
  b"(Landroid/support/wearable/complications/ComplicationText;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#TimeDifferenceComplicationText(android.support.wearable.complications.ComplicationText)>
pub fn[T : @AndroidSupportWearableComplications.IsComplicationText] TimeDifferenceComplicationText::new(
  delegate : T,
) -> TimeDifferenceComplicationText {
  let made = m_time_difference_complication_text__new.invoke_new_obj(
    delegate.as_complication_text().as_jobject(),
  )
  match made {
    Some(obj) => TimeDifferenceComplicationText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_difference_complication_text__returns_same_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"returnsSameText",
  b"(Ljava/time/Instant;Ljava/time/Instant;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#returnsSameText(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] TimeDifferenceComplicationText::returns_same_text(
  self : TimeDifferenceComplicationText,
  first_instant : T0,
  second_instant : T1,
) -> Bool {
  let args = m_time_difference_complication_text__returns_same_text.borrow_args(
    2,
  )
  let held0 = first_instant.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = second_instant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_difference_complication_text__returns_same_text.invoke_bool(
    self.0,
    args,
  )
  m_time_difference_complication_text__returns_same_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_difference_complication_text__time_dependent_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"getTimeDependentText",
  b"()Landroid/support/wearable/complications/TimeDependentText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#getTimeDependentText()>
pub fn TimeDifferenceComplicationText::time_dependent_text(
  self : TimeDifferenceComplicationText,
) -> @AndroidSupportWearableComplications.TimeDependentText {
  let value = m_time_difference_complication_text__time_dependent_text.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.TimeDependentText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.TimeDependentText::from_jobject(obj)
  }
}

///|
let m_time_difference_complication_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#toString()>
pub fn TimeDifferenceComplicationText::to_string_(
  self : TimeDifferenceComplicationText,
) -> String {
  let value = m_time_difference_complication_text__to_string_.invoke_string_0(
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
let m_time_difference_complication_text__to_wire_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText", b"toWireComplicationText",
  b"()Landroid/support/wearable/complications/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText#toWireComplicationText()>
pub fn TimeDifferenceComplicationText::to_wire_complication_text(
  self : TimeDifferenceComplicationText,
) -> @AndroidSupportWearableComplications.ComplicationText {
  let value = m_time_difference_complication_text__to_wire_complication_text.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.ComplicationText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.ComplicationText::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeDifferenceComplicationText::cast(
  obj : T,
) -> TimeDifferenceComplicationText? {
  @JniRuntime.cast(obj.as_jobject())
}
