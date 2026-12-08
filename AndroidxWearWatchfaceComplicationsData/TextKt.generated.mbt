///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TextKt>
/// java: androidx.wear.watchface.complications.data.TextKt
pub struct TextKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextKt with fn from_jobject(obj) {
  TextKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/TextKt")
}

///|
pub impl Eq for TextKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextKt with Eq::{equal, not_equal}

///|
pub extend TextKt with Hash::{hash_combine, hash}

///|
pub extend TextKt with Show::{output, to_string}

///|
pub impl @debug.Debug for TextKt with fn to_repr(self) {
  @debug.Repr::opaque_("TextKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextKt {
  fn as_text_kt(Self) -> TextKt
}

///|
pub impl IsTextKt for TextKt with fn as_text_kt(self) {
  self
}

///|
pub extend TextKt with IsTextKt::{as_text_kt}

///|
pub impl @JavaLang.IsObject for TextKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextKt with @JavaLang.IsObject::{as_object}

///|
let m_text_kt__as_java_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TextKt", b"asJavaTimeZone", b"(Landroid/icu/util/TimeZone;)Ljava/util/TimeZone;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TextKt#asJavaTimeZone(android.icu.util.TimeZone)>
pub fn[T : @AndroidIcuUtil.IsTimeZone] TextKt::as_java_time_zone(
  receiver : T,
) -> @JavaUtil.TimeZone {
  let value = m_text_kt__as_java_time_zone.invoke_static_obj_obj(
    receiver.as_time_zone().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.TimeZone::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.TimeZone::from_jobject(obj)
  }
}

///|
let m_text_kt__to_api_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TextKt", b"toApiComplicationText",
  b"(Landroid/support/wearable/complications/TimeDependentText;)Landroidx/wear/watchface/complications/data/ComplicationText;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TextKt#toApiComplicationText(android.support.wearable.complications.TimeDependentText)>
pub fn[T : @AndroidSupportWearableComplications.IsTimeDependentText] TextKt::to_api_complication_text(
  receiver : T,
) -> ComplicationText {
  let value = m_text_kt__to_api_complication_text.invoke_static_obj_obj(
    receiver.as_time_dependent_text().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText::from_jobject(obj)
  }
}

///|
let m_text_kt__to_api_complication_text_complication_text_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TextKt", b"toApiComplicationText",
  b"(Landroid/support/wearable/complications/ComplicationText;Z)Landroidx/wear/watchface/complications/data/ComplicationText;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TextKt#toApiComplicationText(android.support.wearable.complications.ComplicationText,%20boolean)>
pub fn[T : @AndroidSupportWearableComplications.IsComplicationText] TextKt::to_api_complication_text_complication_text_bool(
  receiver : T,
  placeholder_aware : Bool,
) -> ComplicationText {
  let args = m_text_kt__to_api_complication_text_complication_text_bool.borrow_args(
    2,
  )
  let held0 = receiver.as_complication_text().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, placeholder_aware)
  let value = m_text_kt__to_api_complication_text_complication_text_bool.invoke_static_obj(
    args,
  )
  m_text_kt__to_api_complication_text_complication_text_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextKt::cast(obj : T) -> TextKt? {
  @JniRuntime.cast(obj.as_jobject())
}
