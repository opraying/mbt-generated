///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer>
/// java: androidx.wear.watchface.RenderParameters$HighlightLayer
pub struct RenderParameters_HighlightLayer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightLayer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightLayer with fn from_jobject(
  obj,
) {
  RenderParameters_HighlightLayer(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightLayer with fn static_class_name() {
  Some(b"androidx/wear/watchface/RenderParameters$HighlightLayer")
}

///|
pub impl Eq for RenderParameters_HighlightLayer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParameters_HighlightLayer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParameters_HighlightLayer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParameters_HighlightLayer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParameters_HighlightLayer with Eq::{equal, not_equal}

///|
pub extend RenderParameters_HighlightLayer with Hash::{hash_combine, hash}

///|
pub extend RenderParameters_HighlightLayer with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderParameters_HighlightLayer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RenderParameters_HighlightLayer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParameters_HighlightLayer with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderParameters_HighlightLayer {
  fn as_render_parameters_highlight_layer(Self) -> RenderParameters_HighlightLayer
}

///|
pub impl IsRenderParameters_HighlightLayer for RenderParameters_HighlightLayer with fn as_render_parameters_highlight_layer(
  self,
) {
  self
}

///|
pub extend RenderParameters_HighlightLayer with IsRenderParameters_HighlightLayer::{
  as_render_parameters_highlight_layer,
}

///|
pub impl @JavaLang.IsObject for RenderParameters_HighlightLayer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightLayer with @JavaLang.IsObject::{as_object}

///|
let m_render_parameters_highlight_layer__background_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightLayer", b"getBackgroundTint",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer#getBackgroundTint()>
pub fn RenderParameters_HighlightLayer::background_tint(
  self : RenderParameters_HighlightLayer,
) -> Int32 {
  let value = m_render_parameters_highlight_layer__background_tint.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_render_parameters_highlight_layer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightLayer", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RenderParameters_HighlightLayer::equals(
  self : RenderParameters_HighlightLayer,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_render_parameters_highlight_layer__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_render_parameters_highlight_layer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightLayer", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer#hashCode()>
pub fn RenderParameters_HighlightLayer::hash_code(
  self : RenderParameters_HighlightLayer,
) -> Int32 {
  let value = m_render_parameters_highlight_layer__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_render_parameters_highlight_layer__highlight_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightLayer", b"getHighlightTint",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer#getHighlightTint()>
pub fn RenderParameters_HighlightLayer::highlight_tint(
  self : RenderParameters_HighlightLayer,
) -> Int32 {
  let value = m_render_parameters_highlight_layer__highlight_tint.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_render_parameters_highlight_layer__highlighted_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightLayer", b"getHighlightedElement",
  b"()Landroidx/wear/watchface/RenderParameters$HighlightedElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer#getHighlightedElement()>
pub fn RenderParameters_HighlightLayer::highlighted_element(
  self : RenderParameters_HighlightLayer,
) -> RenderParameters_HighlightedElement {
  let value = m_render_parameters_highlight_layer__highlighted_element.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderParameters_HighlightedElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RenderParameters_HighlightedElement::from_jobject(obj)
  }
}

///|
let m_render_parameters_highlight_layer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightLayer", b"<init>", b"(Landroidx/wear/watchface/RenderParameters$HighlightedElement;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightLayer#HighlightLayer(androidx.wear.watchface.RenderParameters.HighlightedElement,%20int,%20int)>
pub fn[T : IsRenderParameters_HighlightedElement] RenderParameters_HighlightLayer::new(
  highlighted_element : T,
  highlight_tint : Int32,
  background_tint : Int32,
) -> RenderParameters_HighlightLayer {
  let args = m_render_parameters_highlight_layer__new.borrow_args(3)
  let held0 = highlighted_element
    .as_render_parameters_highlighted_element()
    .as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, highlight_tint)
  args.set_i32(2, background_tint)
  let made = m_render_parameters_highlight_layer__new.invoke_new(args)
  m_render_parameters_highlight_layer__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => RenderParameters_HighlightLayer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters_HighlightLayer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderParameters_HighlightLayer::cast(
  obj : T,
) -> RenderParameters_HighlightLayer? {
  @JniRuntime.cast(obj.as_jobject())
}
