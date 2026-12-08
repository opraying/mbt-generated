///|
/// Builder to create `Span` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Span.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Span$Builder
pub struct LayoutElementBuilders_Span_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Span_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Span_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Span_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Span_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Span$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Span_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Span_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Span_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Span_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Span_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Span_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Span_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Span_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Span_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Span_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Span_Builder {
  fn as_layout_element_builders_span_builder(Self) -> LayoutElementBuilders_Span_Builder
}

///|
pub impl IsLayoutElementBuilders_Span_Builder for LayoutElementBuilders_Span_Builder with fn as_layout_element_builders_span_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Span_Builder with IsLayoutElementBuilders_Span_Builder::{
  as_layout_element_builders_span_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Span_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Span_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_span_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Span$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Span;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Span.Builder#build()>
pub fn LayoutElementBuilders_Span_Builder::build(
  self : LayoutElementBuilders_Span_Builder,
) -> LayoutElementBuilders_Span {
  let value = m_layout_element_builders_span_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Span::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Span::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Span_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Span_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$Span$Builder.build`.
pub fn LayoutElementBuilders_Span_Builder::implement(
  build : () -> LayoutElementBuilders_Span raise?,
) -> LayoutElementBuilders_Span_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$Span$Builder"],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/LayoutElementBuilders$Span;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  LayoutElementBuilders_Span_Builder::from_jobject(__proxy)
}
