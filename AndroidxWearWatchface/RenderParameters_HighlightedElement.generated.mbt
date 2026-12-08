///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement>
/// java: androidx.wear.watchface.RenderParameters$HighlightedElement
pub struct RenderParameters_HighlightedElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement with fn from_jobject(
  obj,
) {
  RenderParameters_HighlightedElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement with fn static_class_name() {
  Some(b"androidx/wear/watchface/RenderParameters$HighlightedElement")
}

///|
pub impl Eq for RenderParameters_HighlightedElement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParameters_HighlightedElement with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParameters_HighlightedElement with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParameters_HighlightedElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParameters_HighlightedElement with Eq::{equal, not_equal}

///|
pub extend RenderParameters_HighlightedElement with Hash::{hash_combine, hash}

///|
pub extend RenderParameters_HighlightedElement with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderParameters_HighlightedElement with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RenderParameters_HighlightedElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParameters_HighlightedElement with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderParameters_HighlightedElement {
  fn as_render_parameters_highlighted_element(Self) -> RenderParameters_HighlightedElement
}

///|
pub impl IsRenderParameters_HighlightedElement for RenderParameters_HighlightedElement with fn as_render_parameters_highlighted_element(
  self,
) {
  self
}

///|
pub extend RenderParameters_HighlightedElement with IsRenderParameters_HighlightedElement::{
  as_render_parameters_highlighted_element,
}

///|
pub impl @JavaLang.IsObject for RenderParameters_HighlightedElement with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderParameters_HighlightedElement::cast(
  obj : T,
) -> RenderParameters_HighlightedElement? {
  @JniRuntime.cast(obj.as_jobject())
}
