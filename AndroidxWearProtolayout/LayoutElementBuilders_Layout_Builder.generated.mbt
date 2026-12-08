///|
/// Builder for `Layout`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Layout$Builder
pub struct LayoutElementBuilders_Layout_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Layout_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Layout_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Layout_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Layout_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Layout$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Layout_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Layout_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Layout_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Layout_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Layout_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Layout_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Layout_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Layout_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Layout_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Layout_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Layout_Builder {
  fn as_layout_element_builders_layout_builder(Self) -> LayoutElementBuilders_Layout_Builder
}

///|
pub impl IsLayoutElementBuilders_Layout_Builder for LayoutElementBuilders_Layout_Builder with fn as_layout_element_builders_layout_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Layout_Builder with IsLayoutElementBuilders_Layout_Builder::{
  as_layout_element_builders_layout_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Layout_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Layout_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_layout_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Layout;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout.Builder#build()>
pub fn LayoutElementBuilders_Layout_Builder::build(
  self : LayoutElementBuilders_Layout_Builder,
) -> LayoutElementBuilders_Layout {
  let value = m_layout_element_builders_layout_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Layout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Layout::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_layout_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout.Builder#Builder()>
pub fn LayoutElementBuilders_Layout_Builder::new() -> LayoutElementBuilders_Layout_Builder {
  let made = m_layout_element_builders_layout_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Layout_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Layout_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_layout_builder__set_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout$Builder", b"setRoot",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/LayoutElementBuilders$Layout$Builder;",
  false,
)

///|
/// Sets the root element in the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout.Builder#setRoot(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] LayoutElementBuilders_Layout_Builder::set_root(
  self : LayoutElementBuilders_Layout_Builder,
  root : T,
) -> LayoutElementBuilders_Layout_Builder {
  let value = m_layout_element_builders_layout_builder__set_root.invoke_obj_obj(
    self.0,
    root.as_layout_element_builders_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Layout_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Layout_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Layout_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
