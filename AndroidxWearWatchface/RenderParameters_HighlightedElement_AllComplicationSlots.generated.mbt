///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.AllComplicationSlots>
/// java: androidx.wear.watchface.RenderParameters$HighlightedElement$AllComplicationSlots
pub struct RenderParameters_HighlightedElement_AllComplicationSlots(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_AllComplicationSlots with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_AllComplicationSlots with fn from_jobject(
  obj,
) {
  RenderParameters_HighlightedElement_AllComplicationSlots(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_AllComplicationSlots with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/RenderParameters$HighlightedElement$AllComplicationSlots",
  )
}

///|
pub impl Eq for RenderParameters_HighlightedElement_AllComplicationSlots with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParameters_HighlightedElement_AllComplicationSlots with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParameters_HighlightedElement_AllComplicationSlots with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with Eq::{
  equal,
  not_equal,
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RenderParameters_HighlightedElement_AllComplicationSlots with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RenderParameters_HighlightedElement_AllComplicationSlots",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRenderParameters_HighlightedElement_AllComplicationSlots {
  fn as_render_parameters_highlighted_element_all_complication_slots(Self) -> RenderParameters_HighlightedElement_AllComplicationSlots
}

///|
pub impl IsRenderParameters_HighlightedElement_AllComplicationSlots for RenderParameters_HighlightedElement_AllComplicationSlots with fn as_render_parameters_highlighted_element_all_complication_slots(
  self,
) {
  self
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with IsRenderParameters_HighlightedElement_AllComplicationSlots::{
  as_render_parameters_highlighted_element_all_complication_slots,
}

///|
pub impl IsRenderParameters_HighlightedElement for RenderParameters_HighlightedElement_AllComplicationSlots with fn as_render_parameters_highlighted_element(
  self,
) {
  RenderParameters_HighlightedElement::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with IsRenderParameters_HighlightedElement::{
  as_render_parameters_highlighted_element,
}

///|
pub impl @JavaLang.IsObject for RenderParameters_HighlightedElement_AllComplicationSlots with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement_AllComplicationSlots with @JavaLang.IsObject::{
  as_object,
}

///|
let f_render_parameters_highlighted_element_all_complication_slots__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$AllComplicationSlots",
  b"INSTANCE", b"Landroidx/wear/watchface/RenderParameters$HighlightedElement$AllComplicationSlots;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.AllComplicationSlots#INSTANCE>
pub fn RenderParameters_HighlightedElement_AllComplicationSlots::get_instance() -> RenderParameters_HighlightedElement_AllComplicationSlots {
  match
    f_render_parameters_highlighted_element_all_complication_slots__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RenderParameters_HighlightedElement_AllComplicationSlots::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RenderParameters_HighlightedElement_AllComplicationSlots::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderParameters_HighlightedElement_AllComplicationSlots::cast(
  obj : T,
) -> RenderParameters_HighlightedElement_AllComplicationSlots? {
  @JniRuntime.cast(obj.as_jobject())
}
