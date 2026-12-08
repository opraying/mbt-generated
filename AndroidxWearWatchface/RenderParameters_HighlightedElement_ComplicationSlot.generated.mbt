///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.ComplicationSlot>
/// java: androidx.wear.watchface.RenderParameters$HighlightedElement$ComplicationSlot
pub struct RenderParameters_HighlightedElement_ComplicationSlot(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_ComplicationSlot with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_ComplicationSlot with fn from_jobject(
  obj,
) {
  RenderParameters_HighlightedElement_ComplicationSlot(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_ComplicationSlot with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/RenderParameters$HighlightedElement$ComplicationSlot",
  )
}

///|
pub impl Eq for RenderParameters_HighlightedElement_ComplicationSlot with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParameters_HighlightedElement_ComplicationSlot with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParameters_HighlightedElement_ComplicationSlot with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with Eq::{
  equal,
  not_equal,
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RenderParameters_HighlightedElement_ComplicationSlot with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RenderParameters_HighlightedElement_ComplicationSlot",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRenderParameters_HighlightedElement_ComplicationSlot {
  fn as_render_parameters_highlighted_element_complication_slot(Self) -> RenderParameters_HighlightedElement_ComplicationSlot
}

///|
pub impl IsRenderParameters_HighlightedElement_ComplicationSlot for RenderParameters_HighlightedElement_ComplicationSlot with fn as_render_parameters_highlighted_element_complication_slot(
  self,
) {
  self
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with IsRenderParameters_HighlightedElement_ComplicationSlot::{
  as_render_parameters_highlighted_element_complication_slot,
}

///|
pub impl IsRenderParameters_HighlightedElement for RenderParameters_HighlightedElement_ComplicationSlot with fn as_render_parameters_highlighted_element(
  self,
) {
  RenderParameters_HighlightedElement::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with IsRenderParameters_HighlightedElement::{
  as_render_parameters_highlighted_element,
}

///|
pub impl @JavaLang.IsObject for RenderParameters_HighlightedElement_ComplicationSlot with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement_ComplicationSlot with @JavaLang.IsObject::{
  as_object,
}

///|
let m_render_parameters_highlighted_element_complication_slot__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$ComplicationSlot",
  b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.ComplicationSlot#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RenderParameters_HighlightedElement_ComplicationSlot::equals(
  self : RenderParameters_HighlightedElement_ComplicationSlot,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_render_parameters_highlighted_element_complication_slot__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_render_parameters_highlighted_element_complication_slot__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$ComplicationSlot",
  b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.ComplicationSlot#hashCode()>
pub fn RenderParameters_HighlightedElement_ComplicationSlot::hash_code(
  self : RenderParameters_HighlightedElement_ComplicationSlot,
) -> Int32 {
  let value = m_render_parameters_highlighted_element_complication_slot__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_render_parameters_highlighted_element_complication_slot__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$ComplicationSlot",
  b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.ComplicationSlot#getId()>
pub fn RenderParameters_HighlightedElement_ComplicationSlot::id(
  self : RenderParameters_HighlightedElement_ComplicationSlot,
) -> Int32 {
  let value = m_render_parameters_highlighted_element_complication_slot__id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_render_parameters_highlighted_element_complication_slot__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$ComplicationSlot",
  b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.ComplicationSlot#ComplicationSlot(int)>
pub fn RenderParameters_HighlightedElement_ComplicationSlot::new(
  id : Int32,
) -> RenderParameters_HighlightedElement_ComplicationSlot {
  let made = m_render_parameters_highlighted_element_complication_slot__new.invoke_new_i32(
    id,
  )
  match made {
    Some(obj) =>
      RenderParameters_HighlightedElement_ComplicationSlot::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters_HighlightedElement_ComplicationSlot::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderParameters_HighlightedElement_ComplicationSlot::cast(
  obj : T,
) -> RenderParameters_HighlightedElement_ComplicationSlot? {
  @JniRuntime.cast(obj.as_jobject())
}
