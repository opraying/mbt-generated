///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayTextWithIndex>
/// java: androidx.wear.watchface.style.DisplayText$ResourceDisplayTextWithIndex
pub struct DisplayText_ResourceDisplayTextWithIndex(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayText_ResourceDisplayTextWithIndex with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayText_ResourceDisplayTextWithIndex with fn from_jobject(
  obj,
) {
  DisplayText_ResourceDisplayTextWithIndex(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayText_ResourceDisplayTextWithIndex with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/DisplayText$ResourceDisplayTextWithIndex",
  )
}

///|
pub impl Eq for DisplayText_ResourceDisplayTextWithIndex with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayText_ResourceDisplayTextWithIndex with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayText_ResourceDisplayTextWithIndex with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with Eq::{equal, not_equal}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DisplayText_ResourceDisplayTextWithIndex with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DisplayText_ResourceDisplayTextWithIndex",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayText_ResourceDisplayTextWithIndex {
  fn as_display_text_resource_display_text_with_index(Self) -> DisplayText_ResourceDisplayTextWithIndex
}

///|
pub impl IsDisplayText_ResourceDisplayTextWithIndex for DisplayText_ResourceDisplayTextWithIndex with fn as_display_text_resource_display_text_with_index(
  self,
) {
  self
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with IsDisplayText_ResourceDisplayTextWithIndex::{
  as_display_text_resource_display_text_with_index,
}

///|
pub impl IsDisplayText for DisplayText_ResourceDisplayTextWithIndex with fn as_display_text(
  self,
) {
  DisplayText::from_jobject(self.0)
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with IsDisplayText::{
  as_display_text,
}

///|
pub impl IsDisplayText_ResourceDisplayText for DisplayText_ResourceDisplayTextWithIndex with fn as_display_text_resource_display_text(
  self,
) {
  DisplayText_ResourceDisplayText::from_jobject(self.0)
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with IsDisplayText_ResourceDisplayText::{
  as_display_text_resource_display_text,
}

///|
pub impl @JavaLang.IsObject for DisplayText_ResourceDisplayTextWithIndex with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayText_ResourceDisplayTextWithIndex with @JavaLang.IsObject::{
  as_object,
}

///|
let m_display_text_resource_display_text_with_index__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayTextWithIndex", b"<init>",
  b"(Landroid/content/res/Resources;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayTextWithIndex#ResourceDisplayTextWithIndex(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] DisplayText_ResourceDisplayTextWithIndex::new(
  resources : T,
  id : Int32,
) -> DisplayText_ResourceDisplayTextWithIndex {
  let args = m_display_text_resource_display_text_with_index__new.borrow_args(2)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let made = m_display_text_resource_display_text_with_index__new.invoke_new(
    args,
  )
  m_display_text_resource_display_text_with_index__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DisplayText_ResourceDisplayTextWithIndex::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayText_ResourceDisplayTextWithIndex::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_display_text_resource_display_text_with_index__set_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayTextWithIndex", b"setIndex",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayTextWithIndex#setIndex(int)>
pub fn DisplayText_ResourceDisplayTextWithIndex::set_index(
  self : DisplayText_ResourceDisplayTextWithIndex,
  index : Int32,
) -> Unit {
  m_display_text_resource_display_text_with_index__set_index.invoke_void_i32(
    self.0,
    index,
  )
}

///|
let m_display_text_resource_display_text_with_index__to_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$ResourceDisplayTextWithIndex", b"toCharSequence",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayTextWithIndex#toCharSequence()>
pub fn DisplayText_ResourceDisplayTextWithIndex::to_char_sequence(
  self : DisplayText_ResourceDisplayTextWithIndex,
) -> String {
  let value = m_display_text_resource_display_text_with_index__to_char_sequence.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DisplayText_ResourceDisplayTextWithIndex::cast(
  obj : T,
) -> DisplayText_ResourceDisplayTextWithIndex? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText#getResources()>
pub fn DisplayText_ResourceDisplayTextWithIndex::resources(
  self : DisplayText_ResourceDisplayTextWithIndex,
) -> @AndroidContentRes.Resources {
  self.as_display_text_resource_display_text().resources()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.ResourceDisplayText#getId()>
pub fn DisplayText_ResourceDisplayTextWithIndex::id(
  self : DisplayText_ResourceDisplayTextWithIndex,
) -> Int32 {
  self.as_display_text_resource_display_text().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText#toString()>
pub fn DisplayText_ResourceDisplayTextWithIndex::to_string_(
  self : DisplayText_ResourceDisplayTextWithIndex,
) -> String {
  self.as_display_text().to_string_()
}
