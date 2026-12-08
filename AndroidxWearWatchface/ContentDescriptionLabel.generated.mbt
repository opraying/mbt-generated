///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel>
/// java: androidx.wear.watchface.ContentDescriptionLabel
pub struct ContentDescriptionLabel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with fn from_jobject(
  obj,
) {
  ContentDescriptionLabel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with fn static_class_name() {
  Some(b"androidx/wear/watchface/ContentDescriptionLabel")
}

///|
pub impl Eq for ContentDescriptionLabel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentDescriptionLabel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentDescriptionLabel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentDescriptionLabel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentDescriptionLabel with Eq::{equal, not_equal}

///|
pub extend ContentDescriptionLabel with Hash::{hash_combine, hash}

///|
pub extend ContentDescriptionLabel with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentDescriptionLabel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentDescriptionLabel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentDescriptionLabel with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentDescriptionLabel {
  fn as_content_description_label(Self) -> ContentDescriptionLabel
}

///|
pub impl IsContentDescriptionLabel for ContentDescriptionLabel with fn as_content_description_label(
  self,
) {
  self
}

///|
pub extend ContentDescriptionLabel with IsContentDescriptionLabel::{
  as_content_description_label,
}

///|
pub impl @JavaLang.IsObject for ContentDescriptionLabel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentDescriptionLabel with @JavaLang.IsObject::{as_object}

///|
let m_content_description_label__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"getBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#getBounds()>
pub fn ContentDescriptionLabel::bounds(
  self : ContentDescriptionLabel,
) -> @AndroidGraphics.Rect {
  let value = m_content_description_label__bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_content_description_label__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContentDescriptionLabel::equals(
  self : ContentDescriptionLabel,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_content_description_label__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_content_description_label__get_text_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"getTextAt", b"(Landroid/content/res/Resources;Ljava/time/Instant;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#getTextAt(android.content.res.Resources,%20java.time.Instant)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @JavaTime.IsInstant] ContentDescriptionLabel::get_text_at(
  self : ContentDescriptionLabel,
  resources : T0,
  instant : T1,
) -> @JavaLang.CharSequence {
  let value = m_content_description_label__get_text_at.invoke_obj_obj_obj(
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
let m_content_description_label__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#hashCode()>
pub fn ContentDescriptionLabel::hash_code(
  self : ContentDescriptionLabel,
) -> Int32 {
  let value = m_content_description_label__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_content_description_label__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"<init>", b"(Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/graphics/Rect;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#ContentDescriptionLabel(androidx.wear.watchface.complications.data.ComplicationText,%20android.graphics.Rect,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidxWearWatchfaceComplicationsData.IsComplicationText,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidApp.IsPendingIntent,
] ContentDescriptionLabel::new(
  text : T0,
  bounds : T1,
  tap_action : T2?,
) -> ContentDescriptionLabel {
  let args = m_content_description_label__new.borrow_args(3)
  let held0 = text.as_complication_text().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_content_description_label__new.invoke_new(args)
  m_content_description_label__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ContentDescriptionLabel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentDescriptionLabel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_description_label__tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"getTapAction", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#getTapAction()>
pub fn ContentDescriptionLabel::tap_action(
  self : ContentDescriptionLabel,
) -> @AndroidApp.PendingIntent? {
  let value = m_content_description_label__tap_action.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_content_description_label__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ContentDescriptionLabel", b"getText", b"()Landroidx/wear/watchface/complications/data/ComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ContentDescriptionLabel#getText()>
pub fn ContentDescriptionLabel::text(
  self : ContentDescriptionLabel,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationText {
  let value = m_content_description_label__text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplicationsData.ComplicationText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplicationsData.ComplicationText::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentDescriptionLabel::cast(
  obj : T,
) -> ContentDescriptionLabel? {
  @JniRuntime.cast(obj.as_jobject())
}
