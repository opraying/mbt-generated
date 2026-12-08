///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText>
/// java: androidx.wear.watchface.complications.data.PlainComplicationText
pub struct PlainComplicationText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlainComplicationText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlainComplicationText with fn from_jobject(
  obj,
) {
  PlainComplicationText(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlainComplicationText with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/PlainComplicationText")
}

///|
pub impl Eq for PlainComplicationText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlainComplicationText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlainComplicationText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlainComplicationText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlainComplicationText with Eq::{equal, not_equal}

///|
pub extend PlainComplicationText with Hash::{hash_combine, hash}

///|
pub extend PlainComplicationText with Show::{output, to_string}

///|
pub impl @debug.Debug for PlainComplicationText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlainComplicationText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlainComplicationText with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlainComplicationText {
  fn as_plain_complication_text(Self) -> PlainComplicationText
}

///|
pub impl IsPlainComplicationText for PlainComplicationText with fn as_plain_complication_text(
  self,
) {
  self
}

///|
pub extend PlainComplicationText with IsPlainComplicationText::{
  as_plain_complication_text,
}

///|
pub impl IsComplicationText for PlainComplicationText with fn as_complication_text(
  self,
) {
  ComplicationText::from_jobject(self.0)
}

///|
pub extend PlainComplicationText with IsComplicationText::{as_complication_text}

///|
pub impl @JavaLang.IsObject for PlainComplicationText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlainComplicationText with @JavaLang.IsObject::{as_object}

///|
let m_plain_complication_text__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PlainComplicationText::equals(
  self : PlainComplicationText,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_plain_complication_text__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_plain_complication_text__get_next_change_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"getNextChangeTime",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#getNextChangeTime(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] PlainComplicationText::get_next_change_time(
  self : PlainComplicationText,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_plain_complication_text__get_next_change_time.invoke_obj_obj(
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
let m_plain_complication_text__get_text_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"getTextAt",
  b"(Landroid/content/res/Resources;Ljava/time/Instant;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#getTextAt(android.content.res.Resources,%20java.time.Instant)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @JavaTime.IsInstant] PlainComplicationText::get_text_at(
  self : PlainComplicationText,
  resources : T0,
  instant : T1,
) -> @JavaLang.CharSequence {
  let value = m_plain_complication_text__get_text_at.invoke_obj_obj_obj(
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
let m_plain_complication_text__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#hashCode()>
pub fn PlainComplicationText::hash_code(self : PlainComplicationText) -> Int32 {
  let value = m_plain_complication_text__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_plain_complication_text__is_always_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"isAlwaysEmpty",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#isAlwaysEmpty()>
pub fn PlainComplicationText::is_always_empty(
  self : PlainComplicationText,
) -> Bool {
  let value = m_plain_complication_text__is_always_empty.invoke_bool_0(self.0)
  value
}

///|
let m_plain_complication_text__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"isPlaceholder",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#isPlaceholder()>
pub fn PlainComplicationText::is_placeholder(
  self : PlainComplicationText,
) -> Bool {
  let value = m_plain_complication_text__is_placeholder.invoke_bool_0(self.0)
  value
}

///|
let m_plain_complication_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"<init>",
  b"(Landroid/support/wearable/complications/ComplicationText;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#PlainComplicationText(android.support.wearable.complications.ComplicationText)>
pub fn[T : @AndroidSupportWearableComplications.IsComplicationText] PlainComplicationText::new(
  delegate : T,
) -> PlainComplicationText {
  let made = m_plain_complication_text__new.invoke_new_obj(
    delegate.as_complication_text().as_jobject(),
  )
  match made {
    Some(obj) => PlainComplicationText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlainComplicationText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plain_complication_text__returns_same_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"returnsSameText",
  b"(Ljava/time/Instant;Ljava/time/Instant;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#returnsSameText(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] PlainComplicationText::returns_same_text(
  self : PlainComplicationText,
  first_instant : T0,
  second_instant : T1,
) -> Bool {
  let args = m_plain_complication_text__returns_same_text.borrow_args(2)
  let held0 = first_instant.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = second_instant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let value = m_plain_complication_text__returns_same_text.invoke_bool(
    self.0,
    args,
  )
  m_plain_complication_text__returns_same_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_plain_complication_text__time_dependent_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"getTimeDependentText",
  b"()Landroid/support/wearable/complications/TimeDependentText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#getTimeDependentText()>
pub fn PlainComplicationText::time_dependent_text(
  self : PlainComplicationText,
) -> @AndroidSupportWearableComplications.TimeDependentText {
  let value = m_plain_complication_text__time_dependent_text.invoke_obj_0(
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
let m_plain_complication_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#toString()>
pub fn PlainComplicationText::to_string_(
  self : PlainComplicationText,
) -> String {
  let value = m_plain_complication_text__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_plain_complication_text__to_wire_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText", b"toWireComplicationText",
  b"()Landroid/support/wearable/complications/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText#toWireComplicationText()>
pub fn PlainComplicationText::to_wire_complication_text(
  self : PlainComplicationText,
) -> @AndroidSupportWearableComplications.ComplicationText {
  let value = m_plain_complication_text__to_wire_complication_text.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] PlainComplicationText::cast(
  obj : T,
) -> PlainComplicationText? {
  @JniRuntime.cast(obj.as_jobject())
}
