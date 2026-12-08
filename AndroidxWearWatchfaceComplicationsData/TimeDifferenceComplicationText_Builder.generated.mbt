///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder>
/// java: androidx.wear.watchface.complications.data.TimeDifferenceComplicationText$Builder
pub struct TimeDifferenceComplicationText_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceComplicationText_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceComplicationText_Builder with fn from_jobject(
  obj,
) {
  TimeDifferenceComplicationText_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceComplicationText_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  )
}

///|
pub impl Eq for TimeDifferenceComplicationText_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TimeDifferenceComplicationText_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeDifferenceComplicationText_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeDifferenceComplicationText_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeDifferenceComplicationText_Builder with Eq::{equal, not_equal}

///|
pub extend TimeDifferenceComplicationText_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TimeDifferenceComplicationText_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeDifferenceComplicationText_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimeDifferenceComplicationText_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeDifferenceComplicationText_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeDifferenceComplicationText_Builder {
  fn as_time_difference_complication_text_builder(Self) -> TimeDifferenceComplicationText_Builder
}

///|
pub impl IsTimeDifferenceComplicationText_Builder for TimeDifferenceComplicationText_Builder with fn as_time_difference_complication_text_builder(
  self,
) {
  self
}

///|
pub extend TimeDifferenceComplicationText_Builder with IsTimeDifferenceComplicationText_Builder::{
  as_time_difference_complication_text_builder,
}

///|
pub impl @JavaLang.IsObject for TimeDifferenceComplicationText_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeDifferenceComplicationText_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_time_difference_complication_text_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/TimeDifferenceComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder#build()>
pub fn TimeDifferenceComplicationText_Builder::build(
  self : TimeDifferenceComplicationText_Builder,
) -> TimeDifferenceComplicationText {
  let value = m_time_difference_complication_text_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeDifferenceComplicationText::from_jobject(obj)
  }
}

///|
let m_time_difference_complication_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  b"<init>", b"(Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;Landroidx/wear/watchface/complications/data/CountDownTimeReference;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder#Builder(androidx.wear.watchface.complications.data.TimeDifferenceStyle,%20androidx.wear.watchface.complications.data.CountDownTimeReference)>
pub fn[T0 : IsTimeDifferenceStyle, T1 : IsCountDownTimeReference] TimeDifferenceComplicationText_Builder::new(
  style : T0,
  count_down_time_reference : T1,
) -> TimeDifferenceComplicationText_Builder {
  let args = m_time_difference_complication_text_builder__new.borrow_args(2)
  let held0 = style.as_time_difference_style().as_jobject()
  args.set_obj(0, held0)
  let held1 = count_down_time_reference
    .as_count_down_time_reference()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_time_difference_complication_text_builder__new.invoke_new(args)
  m_time_difference_complication_text_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimeDifferenceComplicationText_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_time_difference_complication_text_builder__new_count_up_time_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  b"<init>", b"(Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;Landroidx/wear/watchface/complications/data/CountUpTimeReference;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder#Builder(androidx.wear.watchface.complications.data.TimeDifferenceStyle,%20androidx.wear.watchface.complications.data.CountUpTimeReference)>
pub fn[T0 : IsTimeDifferenceStyle, T1 : IsCountUpTimeReference] TimeDifferenceComplicationText_Builder::new_count_up_time_reference(
  style : T0,
  count_up_time_reference : T1,
) -> TimeDifferenceComplicationText_Builder {
  let args = m_time_difference_complication_text_builder__new_count_up_time_reference.borrow_args(
    2,
  )
  let held0 = style.as_time_difference_style().as_jobject()
  args.set_obj(0, held0)
  let held1 = count_up_time_reference.as_count_up_time_reference().as_jobject()
  args.set_obj(1, held1)
  let made = m_time_difference_complication_text_builder__new_count_up_time_reference.invoke_new(
    args,
  )
  m_time_difference_complication_text_builder__new_count_up_time_reference.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimeDifferenceComplicationText_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_time_difference_complication_text_builder__set_display_as_now : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  b"setDisplayAsNow", b"(Z)Landroidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder#setDisplayAsNow(boolean)>
pub fn TimeDifferenceComplicationText_Builder::set_display_as_now(
  self : TimeDifferenceComplicationText_Builder,
  display_as_now : Bool,
) -> TimeDifferenceComplicationText_Builder {
  let args = m_time_difference_complication_text_builder__set_display_as_now.borrow_args(
    1,
  )
  args.set_bool(0, display_as_now)
  let value = m_time_difference_complication_text_builder__set_display_as_now.invoke_obj(
    self.0,
    args,
  )
  m_time_difference_complication_text_builder__set_display_as_now.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeDifferenceComplicationText_Builder::from_jobject(obj)
  }
}

///|
let m_time_difference_complication_text_builder__set_minimum_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  b"setMinimumTimeUnit", b"(Ljava/util/concurrent/TimeUnit;)Landroidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder#setMinimumTimeUnit(java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] TimeDifferenceComplicationText_Builder::set_minimum_time_unit(
  self : TimeDifferenceComplicationText_Builder,
  minimum_unit : T?,
) -> TimeDifferenceComplicationText_Builder {
  let held0 = match minimum_unit {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_unit().as_jobject()
  }
  let value = m_time_difference_complication_text_builder__set_minimum_time_unit.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeDifferenceComplicationText_Builder::from_jobject(obj)
  }
}

///|
let m_time_difference_complication_text_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder",
  b"setText", b"(Ljava/lang/CharSequence;)Landroidx/wear/watchface/complications/data/TimeDifferenceComplicationText$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceComplicationText.Builder#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TimeDifferenceComplicationText_Builder::set_text(
  self : TimeDifferenceComplicationText_Builder,
  text : T,
) -> TimeDifferenceComplicationText_Builder {
  let value = m_time_difference_complication_text_builder__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeDifferenceComplicationText_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeDifferenceComplicationText_Builder::cast(
  obj : T,
) -> TimeDifferenceComplicationText_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
