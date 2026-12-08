///|
/// Builder for `Border`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Border.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Border$Builder
pub struct ModifiersBuilders_Border_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Border_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Border_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Border_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Border_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Border$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Border_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Border_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Border_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Border_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Border_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Border_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Border_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Border_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Border_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Border_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Border_Builder {
  fn as_modifiers_builders_border_builder(Self) -> ModifiersBuilders_Border_Builder
}

///|
pub impl IsModifiersBuilders_Border_Builder for ModifiersBuilders_Border_Builder with fn as_modifiers_builders_border_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Border_Builder with IsModifiersBuilders_Border_Builder::{
  as_modifiers_builders_border_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Border_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Border_Builder with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_border_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Border$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Border;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Border.Builder#build()>
pub fn ModifiersBuilders_Border_Builder::build(
  self : ModifiersBuilders_Border_Builder,
) -> ModifiersBuilders_Border {
  let value = m_modifiers_builders_border_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Border::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Border::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_border_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Border$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Border.Builder#Builder()>
pub fn ModifiersBuilders_Border_Builder::new() -> ModifiersBuilders_Border_Builder {
  let made = m_modifiers_builders_border_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Border_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Border_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_modifiers_builders_border_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Border$Builder", b"setColor", b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;)Landroidx/wear/protolayout/ModifiersBuilders$Border$Builder;",
  false,
)

///|
/// Sets the color of the border.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Border.Builder#setColor(androidx.wear.protolayout.ColorBuilders.ColorProp)>
pub fn[T : IsColorBuilders_ColorProp] ModifiersBuilders_Border_Builder::set_color(
  self : ModifiersBuilders_Border_Builder,
  color : T,
) -> ModifiersBuilders_Border_Builder {
  let value = m_modifiers_builders_border_builder__set_color.invoke_obj_obj(
    self.0,
    color.as_color_builders_color_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Border_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Border_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_border_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Border$Builder", b"setWidth", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Border$Builder;",
  false,
)

///|
/// Sets the width of the border, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Border.Builder#setWidth(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Border_Builder::set_width(
  self : ModifiersBuilders_Border_Builder,
  width : T,
) -> ModifiersBuilders_Border_Builder {
  let value = m_modifiers_builders_border_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Border_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Border_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Border_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Border_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
