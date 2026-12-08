///|
/// Builder for `Shadow`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Shadow$Builder
pub struct ModifiersBuilders_Shadow_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Shadow_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Shadow_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Shadow_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Shadow_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Shadow$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Shadow_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Shadow_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Shadow_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Shadow_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Shadow_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Shadow_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Shadow_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Shadow_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Shadow_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Shadow_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Shadow_Builder {
  fn as_modifiers_builders_shadow_builder(Self) -> ModifiersBuilders_Shadow_Builder
}

///|
pub impl IsModifiersBuilders_Shadow_Builder for ModifiersBuilders_Shadow_Builder with fn as_modifiers_builders_shadow_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Shadow_Builder with IsModifiersBuilders_Shadow_Builder::{
  as_modifiers_builders_shadow_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Shadow_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Shadow_Builder with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_shadow_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Shadow;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow.Builder#build()>
pub fn ModifiersBuilders_Shadow_Builder::build(
  self : ModifiersBuilders_Shadow_Builder,
) -> ModifiersBuilders_Shadow {
  let value = m_modifiers_builders_shadow_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Shadow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Shadow::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_shadow_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow.Builder#Builder()>
pub fn ModifiersBuilders_Shadow_Builder::new() -> ModifiersBuilders_Shadow_Builder {
  let made = m_modifiers_builders_shadow_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Shadow_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Shadow_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_modifiers_builders_shadow_builder__set_blur_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow$Builder", b"setBlurRadius",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Shadow$Builder;",
  false,
)

///|
/// Sets the blur radius of the shadow.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow.Builder#setBlurRadius(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Shadow_Builder::set_blur_radius(
  self : ModifiersBuilders_Shadow_Builder,
  blur_radius : T,
) -> ModifiersBuilders_Shadow_Builder {
  let value = m_modifiers_builders_shadow_builder__set_blur_radius.invoke_obj_obj(
    self.0,
    blur_radius.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Shadow_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Shadow_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_shadow_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow$Builder", b"setColor", b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;)Landroidx/wear/protolayout/ModifiersBuilders$Shadow$Builder;",
  false,
)

///|
/// Sets the color used in the shadow.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow.Builder#setColor(androidx.wear.protolayout.ColorBuilders.ColorProp)>
pub fn[T : IsColorBuilders_ColorProp] ModifiersBuilders_Shadow_Builder::set_color(
  self : ModifiersBuilders_Shadow_Builder,
  color : T,
) -> ModifiersBuilders_Shadow_Builder {
  let value = m_modifiers_builders_shadow_builder__set_color.invoke_obj_obj(
    self.0,
    color.as_color_builders_color_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Shadow_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Shadow_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Shadow_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Shadow_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
