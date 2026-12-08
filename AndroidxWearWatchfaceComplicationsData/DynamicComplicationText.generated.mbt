///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText>
/// java: androidx.wear.watchface.complications.data.DynamicComplicationText
pub struct DynamicComplicationText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicComplicationText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicComplicationText with fn from_jobject(
  obj,
) {
  DynamicComplicationText(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicComplicationText with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/DynamicComplicationText")
}

///|
pub impl Eq for DynamicComplicationText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicComplicationText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicComplicationText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicComplicationText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicComplicationText with Eq::{equal, not_equal}

///|
pub extend DynamicComplicationText with Hash::{hash_combine, hash}

///|
pub extend DynamicComplicationText with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicComplicationText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicComplicationText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicComplicationText with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicComplicationText {
  fn as_dynamic_complication_text(Self) -> DynamicComplicationText
}

///|
pub impl IsDynamicComplicationText for DynamicComplicationText with fn as_dynamic_complication_text(
  self,
) {
  self
}

///|
pub extend DynamicComplicationText with IsDynamicComplicationText::{
  as_dynamic_complication_text,
}

///|
pub impl IsComplicationText for DynamicComplicationText with fn as_complication_text(
  self,
) {
  ComplicationText::from_jobject(self.0)
}

///|
pub extend DynamicComplicationText with IsComplicationText::{
  as_complication_text,
}

///|
pub impl @JavaLang.IsObject for DynamicComplicationText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicComplicationText with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_complication_text__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"getDynamicValue",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#getDynamicValue()>
pub fn DynamicComplicationText::dynamic_value(
  self : DynamicComplicationText,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicString {
  let value = m_dynamic_complication_text__dynamic_value.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicString::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicString::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_complication_text__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DynamicComplicationText::equals(
  self : DynamicComplicationText,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_dynamic_complication_text__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_dynamic_complication_text__fallback_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"getFallbackValue",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#getFallbackValue()>
pub fn DynamicComplicationText::fallback_value(
  self : DynamicComplicationText,
) -> @JavaLang.CharSequence {
  let value = m_dynamic_complication_text__fallback_value.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_dynamic_complication_text__get_next_change_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"getNextChangeTime",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#getNextChangeTime(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] DynamicComplicationText::get_next_change_time(
  self : DynamicComplicationText,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_dynamic_complication_text__get_next_change_time.invoke_obj_obj(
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
let m_dynamic_complication_text__get_text_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"getTextAt",
  b"(Landroid/content/res/Resources;Ljava/time/Instant;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#getTextAt(android.content.res.Resources,%20java.time.Instant)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @JavaTime.IsInstant] DynamicComplicationText::get_text_at(
  self : DynamicComplicationText,
  resources : T0,
  instant : T1,
) -> @JavaLang.CharSequence {
  let value = m_dynamic_complication_text__get_text_at.invoke_obj_obj_obj(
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
let m_dynamic_complication_text__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#hashCode()>
pub fn DynamicComplicationText::hash_code(
  self : DynamicComplicationText,
) -> Int32 {
  let value = m_dynamic_complication_text__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_dynamic_complication_text__is_always_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"isAlwaysEmpty",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#isAlwaysEmpty()>
pub fn DynamicComplicationText::is_always_empty(
  self : DynamicComplicationText,
) -> Bool {
  let value = m_dynamic_complication_text__is_always_empty.invoke_bool_0(self.0)
  value
}

///|
let m_dynamic_complication_text__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"isPlaceholder",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#isPlaceholder()>
pub fn DynamicComplicationText::is_placeholder(
  self : DynamicComplicationText,
) -> Bool {
  let value = m_dynamic_complication_text__is_placeholder.invoke_bool_0(self.0)
  value
}

///|
let m_dynamic_complication_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"<init>",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#DynamicComplicationText(androidx.wear.protolayout.expression.DynamicBuilders.DynamicString,%20java.lang.CharSequence)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicString,
  T1 : @JavaLang.ToCharSequence,
] DynamicComplicationText::new(
  dynamic_value : T0,
  fallback_value : T1,
) -> DynamicComplicationText {
  let args = m_dynamic_complication_text__new.borrow_args(2)
  let held0 = dynamic_value.as_dynamic_builders_dynamic_string().as_jobject()
  args.set_obj(0, held0)
  let held1 = fallback_value.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_dynamic_complication_text__new.invoke_new(args)
  m_dynamic_complication_text__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DynamicComplicationText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicComplicationText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dynamic_complication_text__returns_same_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"returnsSameText",
  b"(Ljava/time/Instant;Ljava/time/Instant;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#returnsSameText(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] DynamicComplicationText::returns_same_text(
  self : DynamicComplicationText,
  first_instant : T0,
  second_instant : T1,
) -> Bool {
  let args = m_dynamic_complication_text__returns_same_text.borrow_args(2)
  let held0 = first_instant.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = second_instant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let value = m_dynamic_complication_text__returns_same_text.invoke_bool(
    self.0,
    args,
  )
  m_dynamic_complication_text__returns_same_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dynamic_complication_text__time_dependent_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"getTimeDependentText",
  b"()Landroid/support/wearable/complications/TimeDependentText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#getTimeDependentText()>
pub fn DynamicComplicationText::time_dependent_text(
  self : DynamicComplicationText,
) -> @AndroidSupportWearableComplications.TimeDependentText {
  let value = m_dynamic_complication_text__time_dependent_text.invoke_obj_0(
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
let m_dynamic_complication_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#toString()>
pub fn DynamicComplicationText::to_string_(
  self : DynamicComplicationText,
) -> String {
  let value = m_dynamic_complication_text__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_dynamic_complication_text__to_wire_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DynamicComplicationText", b"toWireComplicationText",
  b"()Landroid/support/wearable/complications/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DynamicComplicationText#toWireComplicationText()>
pub fn DynamicComplicationText::to_wire_complication_text(
  self : DynamicComplicationText,
) -> @AndroidSupportWearableComplications.ComplicationText {
  let value = m_dynamic_complication_text__to_wire_complication_text.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] DynamicComplicationText::cast(
  obj : T,
) -> DynamicComplicationText? {
  @JniRuntime.cast(obj.as_jobject())
}
