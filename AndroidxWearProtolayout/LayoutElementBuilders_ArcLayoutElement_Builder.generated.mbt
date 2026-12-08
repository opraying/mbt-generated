///|
/// Builder to create `ArcLayoutElement` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLayoutElement.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcLayoutElement$Builder
pub struct LayoutElementBuilders_ArcLayoutElement_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLayoutElement_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLayoutElement_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcLayoutElement_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLayoutElement_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement$Builder",
  )
}

///|
pub impl Eq for LayoutElementBuilders_ArcLayoutElement_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcLayoutElement_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcLayoutElement_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcLayoutElement_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcLayoutElement_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ArcLayoutElement_Builder {
  fn as_layout_element_builders_arc_layout_element_builder(Self) -> LayoutElementBuilders_ArcLayoutElement_Builder
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement_Builder for LayoutElementBuilders_ArcLayoutElement_Builder with fn as_layout_element_builders_arc_layout_element_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with IsLayoutElementBuilders_ArcLayoutElement_Builder::{
  as_layout_element_builders_arc_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcLayoutElement_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_layout_element_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement;", false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLayoutElement.Builder#build()>
pub fn LayoutElementBuilders_ArcLayoutElement_Builder::build(
  self : LayoutElementBuilders_ArcLayoutElement_Builder,
) -> LayoutElementBuilders_ArcLayoutElement {
  let value = m_layout_element_builders_arc_layout_element_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLayoutElement::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcLayoutElement_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ArcLayoutElement_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$ArcLayoutElement$Builder.build`.
pub fn LayoutElementBuilders_ArcLayoutElement_Builder::implement(
  build : () -> LayoutElementBuilders_ArcLayoutElement raise?,
) -> LayoutElementBuilders_ArcLayoutElement_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement$Builder",
    ],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  LayoutElementBuilders_ArcLayoutElement_Builder::from_jobject(__proxy)
}
