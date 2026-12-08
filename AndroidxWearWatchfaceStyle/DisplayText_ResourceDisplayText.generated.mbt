///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText>
/// java: androidx.wear.watchface.style.DisplayText$ResourceDisplayText
pub struct DisplayText_ResourceDisplayText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayText_ResourceDisplayText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayText_ResourceDisplayText with fn from_jobject(
  obj,
) {
  DisplayText_ResourceDisplayText(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayText_ResourceDisplayText with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/DisplayText$ResourceDisplayText")
}

///|
pub impl Eq for DisplayText_ResourceDisplayText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayText_ResourceDisplayText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayText_ResourceDisplayText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayText_ResourceDisplayText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayText_ResourceDisplayText with Eq::{equal, not_equal}

///|
pub extend DisplayText_ResourceDisplayText with Hash::{hash_combine, hash}

///|
pub extend DisplayText_ResourceDisplayText with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayText_ResourceDisplayText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayText_ResourceDisplayText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayText_ResourceDisplayText with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayText_ResourceDisplayText {
  fn as_display_text_resource_display_text(Self) -> DisplayText_ResourceDisplayText
}

///|
pub impl IsDisplayText_ResourceDisplayText for DisplayText_ResourceDisplayText with fn as_display_text_resource_display_text(
  self,
) {
  self
}

///|
pub extend DisplayText_ResourceDisplayText with IsDisplayText_ResourceDisplayText::{
  as_display_text_resource_display_text,
}

///|
pub impl IsDisplayText for DisplayText_ResourceDisplayText with fn as_display_text(
  self,
) {
  DisplayText::from_jobject(self.0)
}

///|
pub extend DisplayText_ResourceDisplayText with IsDisplayText::{as_display_text}

///|
pub impl @JavaLang.IsObject for DisplayText_ResourceDisplayText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayText_ResourceDisplayText with @JavaLang.IsObject::{as_object}

///|
let m_display_text_resource_display_text__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayText", b"getId", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText#getId()>
pub fn DisplayText_ResourceDisplayText::id(
  self : DisplayText_ResourceDisplayText,
) -> Int32 {
  let value = m_display_text_resource_display_text__id.invoke_i32_0(self.0)
  value
}

///|
let m_display_text_resource_display_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayText", b"<init>", b"(Landroid/content/res/Resources;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText#ResourceDisplayText(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] DisplayText_ResourceDisplayText::new(
  resources : T,
  id : Int32,
) -> DisplayText_ResourceDisplayText {
  let args = m_display_text_resource_display_text__new.borrow_args(2)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let made = m_display_text_resource_display_text__new.invoke_new(args)
  m_display_text_resource_display_text__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DisplayText_ResourceDisplayText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayText_ResourceDisplayText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_display_text_resource_display_text__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayText", b"getResources",
  b"()Landroid/content/res/Resources;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText#getResources()>
pub fn DisplayText_ResourceDisplayText::resources(
  self : DisplayText_ResourceDisplayText,
) -> @AndroidContentRes.Resources {
  let value = m_display_text_resource_display_text__resources.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_display_text_resource_display_text__to_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayText", b"toCharSequence",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText#toCharSequence()>
pub fn DisplayText_ResourceDisplayText::to_char_sequence(
  self : DisplayText_ResourceDisplayText,
) -> String {
  let value = m_display_text_resource_display_text__to_char_sequence.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DisplayText_ResourceDisplayText::cast(
  obj : T,
) -> DisplayText_ResourceDisplayText? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText#toString()>
pub fn DisplayText_ResourceDisplayText::to_string_(
  self : DisplayText_ResourceDisplayText,
) -> String {
  self.as_display_text().to_string_()
}
