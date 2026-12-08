///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText.Builder>
/// java: androidx.wear.watchface.complications.data.PlainComplicationText$Builder
pub struct PlainComplicationText_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlainComplicationText_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlainComplicationText_Builder with fn from_jobject(
  obj,
) {
  PlainComplicationText_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlainComplicationText_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/PlainComplicationText$Builder",
  )
}

///|
pub impl Eq for PlainComplicationText_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlainComplicationText_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlainComplicationText_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlainComplicationText_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlainComplicationText_Builder with Eq::{equal, not_equal}

///|
pub extend PlainComplicationText_Builder with Hash::{hash_combine, hash}

///|
pub extend PlainComplicationText_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PlainComplicationText_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlainComplicationText_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlainComplicationText_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlainComplicationText_Builder {
  fn as_plain_complication_text_builder(Self) -> PlainComplicationText_Builder
}

///|
pub impl IsPlainComplicationText_Builder for PlainComplicationText_Builder with fn as_plain_complication_text_builder(
  self,
) {
  self
}

///|
pub extend PlainComplicationText_Builder with IsPlainComplicationText_Builder::{
  as_plain_complication_text_builder,
}

///|
pub impl @JavaLang.IsObject for PlainComplicationText_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlainComplicationText_Builder with @JavaLang.IsObject::{as_object}

///|
let m_plain_complication_text_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText$Builder", b"build",
  b"()Landroidx/wear/watchface/complications/data/PlainComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText.Builder#build()>
pub fn PlainComplicationText_Builder::build(
  self : PlainComplicationText_Builder,
) -> PlainComplicationText {
  let value = m_plain_complication_text_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PlainComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlainComplicationText::from_jobject(obj)
  }
}

///|
let m_plain_complication_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PlainComplicationText$Builder", b"<init>",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PlainComplicationText.Builder#Builder(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PlainComplicationText_Builder::new(
  text : T,
) -> PlainComplicationText_Builder {
  let made = m_plain_complication_text_builder__new.invoke_new_obj(
    text.to_char_sequence(),
  )
  match made {
    Some(obj) => PlainComplicationText_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlainComplicationText_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlainComplicationText_Builder::cast(
  obj : T,
) -> PlainComplicationText_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
