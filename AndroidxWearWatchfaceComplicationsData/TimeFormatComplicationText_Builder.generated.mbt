///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatComplicationText.Builder>
/// java: androidx.wear.watchface.complications.data.TimeFormatComplicationText$Builder
pub struct TimeFormatComplicationText_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeFormatComplicationText_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeFormatComplicationText_Builder with fn from_jobject(
  obj,
) {
  TimeFormatComplicationText_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeFormatComplicationText_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder",
  )
}

///|
pub impl Eq for TimeFormatComplicationText_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeFormatComplicationText_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeFormatComplicationText_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeFormatComplicationText_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeFormatComplicationText_Builder with Eq::{equal, not_equal}

///|
pub extend TimeFormatComplicationText_Builder with Hash::{hash_combine, hash}

///|
pub extend TimeFormatComplicationText_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeFormatComplicationText_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimeFormatComplicationText_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeFormatComplicationText_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeFormatComplicationText_Builder {
  fn as_time_format_complication_text_builder(Self) -> TimeFormatComplicationText_Builder
}

///|
pub impl IsTimeFormatComplicationText_Builder for TimeFormatComplicationText_Builder with fn as_time_format_complication_text_builder(
  self,
) {
  self
}

///|
pub extend TimeFormatComplicationText_Builder with IsTimeFormatComplicationText_Builder::{
  as_time_format_complication_text_builder,
}

///|
pub impl @JavaLang.IsObject for TimeFormatComplicationText_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeFormatComplicationText_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_time_format_complication_text_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/TimeFormatComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatComplicationText.Builder#build()>
pub fn TimeFormatComplicationText_Builder::build(
  self : TimeFormatComplicationText_Builder,
) -> TimeFormatComplicationText {
  let value = m_time_format_complication_text_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeFormatComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeFormatComplicationText::from_jobject(obj)
  }
}

///|
let m_time_format_complication_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder",
  b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatComplicationText.Builder#Builder(java.lang.String)>
pub fn TimeFormatComplicationText_Builder::new(
  format : String,
) -> TimeFormatComplicationText_Builder {
  let args = m_time_format_complication_text_builder__new.borrow_args(1)
  args.set_string(0, format)
  let made = m_time_format_complication_text_builder__new.invoke_new(args)
  args.drop_locals()
  m_time_format_complication_text_builder__new.release_args()
  match made {
    Some(obj) => TimeFormatComplicationText_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeFormatComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_time_format_complication_text_builder__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder",
  b"setStyle", b"(Landroidx/wear/watchface/complications/data/TimeFormatStyle;)Landroidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatComplicationText.Builder#setStyle(androidx.wear.watchface.complications.data.TimeFormatStyle)>
pub fn[T : IsTimeFormatStyle] TimeFormatComplicationText_Builder::set_style(
  self : TimeFormatComplicationText_Builder,
  style : T,
) -> TimeFormatComplicationText_Builder {
  let value = m_time_format_complication_text_builder__set_style.invoke_obj_obj(
    self.0,
    style.as_time_format_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeFormatComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeFormatComplicationText_Builder::from_jobject(obj)
  }
}

///|
let m_time_format_complication_text_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder",
  b"setText", b"(Ljava/lang/CharSequence;)Landroidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatComplicationText.Builder#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TimeFormatComplicationText_Builder::set_text(
  self : TimeFormatComplicationText_Builder,
  text : T,
) -> TimeFormatComplicationText_Builder {
  let value = m_time_format_complication_text_builder__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeFormatComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeFormatComplicationText_Builder::from_jobject(obj)
  }
}

///|
let m_time_format_complication_text_builder__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder",
  b"setTimeZone", b"(Landroid/icu/util/TimeZone;)Landroidx/wear/watchface/complications/data/TimeFormatComplicationText$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatComplicationText.Builder#setTimeZone(android.icu.util.TimeZone)>
pub fn[T : @AndroidIcuUtil.IsTimeZone] TimeFormatComplicationText_Builder::set_time_zone(
  self : TimeFormatComplicationText_Builder,
  time_zone : T,
) -> TimeFormatComplicationText_Builder {
  let value = m_time_format_complication_text_builder__set_time_zone.invoke_obj_obj(
    self.0,
    time_zone.as_time_zone().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeFormatComplicationText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeFormatComplicationText_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeFormatComplicationText_Builder::cast(
  obj : T,
) -> TimeFormatComplicationText_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
