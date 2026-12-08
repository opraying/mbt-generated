///|
/// Builder for `ArcAdapter`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcAdapter$Builder
pub struct LayoutElementBuilders_ArcAdapter_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAdapter_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAdapter_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcAdapter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAdapter_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_ArcAdapter_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcAdapter_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcAdapter_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcAdapter_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcAdapter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcAdapter_Builder {
  fn as_layout_element_builders_arc_adapter_builder(Self) -> LayoutElementBuilders_ArcAdapter_Builder
}

///|
pub impl IsLayoutElementBuilders_ArcAdapter_Builder for LayoutElementBuilders_ArcAdapter_Builder with fn as_layout_element_builders_arc_adapter_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with IsLayoutElementBuilders_ArcAdapter_Builder::{
  as_layout_element_builders_arc_adapter_builder,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement_Builder for LayoutElementBuilders_ArcAdapter_Builder with fn as_layout_element_builders_arc_layout_element_builder(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with IsLayoutElementBuilders_ArcLayoutElement_Builder::{
  as_layout_element_builders_arc_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcAdapter_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAdapter_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_adapter_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcAdapter;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter.Builder#build()>
pub fn LayoutElementBuilders_ArcAdapter_Builder::build(
  self : LayoutElementBuilders_ArcAdapter_Builder,
) -> LayoutElementBuilders_ArcAdapter {
  let value = m_layout_element_builders_arc_adapter_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAdapter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcAdapter::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_adapter_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter.Builder#Builder()>
pub fn LayoutElementBuilders_ArcAdapter_Builder::new() -> LayoutElementBuilders_ArcAdapter_Builder {
  let made = m_layout_element_builders_arc_adapter_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_ArcAdapter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAdapter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_arc_adapter_builder__set_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder", b"setContent",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder;",
  false,
)

///|
/// Sets the element to adapt to an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter.Builder#setContent(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] LayoutElementBuilders_ArcAdapter_Builder::set_content(
  self : LayoutElementBuilders_ArcAdapter_Builder,
  content : T,
) -> LayoutElementBuilders_ArcAdapter_Builder {
  let value = m_layout_element_builders_arc_adapter_builder__set_content.invoke_obj_obj(
    self.0,
    content.as_layout_element_builders_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAdapter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcAdapter_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_adapter_builder__set_rotate_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder", b"setRotateContents",
  b"(Landroidx/wear/protolayout/TypeBuilders$BoolProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder;",
  false,
)

///|
/// Sets whether this adapter's contents should be rotated, according to its position in the arc or not.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter.Builder#setRotateContents(androidx.wear.protolayout.TypeBuilders.BoolProp)>
pub fn[T : IsTypeBuilders_BoolProp] LayoutElementBuilders_ArcAdapter_Builder::set_rotate_contents(
  self : LayoutElementBuilders_ArcAdapter_Builder,
  rotate_contents : T,
) -> LayoutElementBuilders_ArcAdapter_Builder {
  let value = m_layout_element_builders_arc_adapter_builder__set_rotate_contents.invoke_obj_obj(
    self.0,
    rotate_contents.as_type_builders_bool_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAdapter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcAdapter_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_adapter_builder__set_rotate_contents_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder", b"setRotateContents",
  b"(Z)Landroidx/wear/protolayout/LayoutElementBuilders$ArcAdapter$Builder;", false,
)

///|
/// Sets whether this adapter's contents should be rotated, according to its position in the arc or not.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter.Builder#setRotateContents(boolean)>
pub fn LayoutElementBuilders_ArcAdapter_Builder::set_rotate_contents_bool(
  self : LayoutElementBuilders_ArcAdapter_Builder,
  rotate_contents : Bool,
) -> LayoutElementBuilders_ArcAdapter_Builder {
  let args = m_layout_element_builders_arc_adapter_builder__set_rotate_contents_bool.borrow_args(
    1,
  )
  args.set_bool(0, rotate_contents)
  let value = m_layout_element_builders_arc_adapter_builder__set_rotate_contents_bool.invoke_obj(
    self.0,
    args,
  )
  m_layout_element_builders_arc_adapter_builder__set_rotate_contents_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAdapter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcAdapter_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcAdapter_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ArcAdapter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
