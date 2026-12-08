///|
/// Builder for `ColorProp`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp.Builder>
/// java: androidx.wear.protolayout.ColorBuilders$ColorProp$Builder
pub struct ColorBuilders_ColorProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp_Builder with fn from_jobject(
  obj,
) {
  ColorBuilders_ColorProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$ColorProp$Builder")
}

///|
pub impl Eq for ColorBuilders_ColorProp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_ColorProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_ColorProp_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_ColorProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_ColorProp_Builder with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_ColorProp_Builder with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_ColorProp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_ColorProp_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_ColorProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_ColorProp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_ColorProp_Builder {
  fn as_color_builders_color_prop_builder(Self) -> ColorBuilders_ColorProp_Builder
}

///|
pub impl IsColorBuilders_ColorProp_Builder for ColorBuilders_ColorProp_Builder with fn as_color_builders_color_prop_builder(
  self,
) {
  self
}

///|
pub extend ColorBuilders_ColorProp_Builder with IsColorBuilders_ColorProp_Builder::{
  as_color_builders_color_prop_builder,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_ColorProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_ColorProp_Builder with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_color_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp$Builder", b"build", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp.Builder#build()>
pub fn ColorBuilders_ColorProp_Builder::build(
  self : ColorBuilders_ColorProp_Builder,
) -> ColorBuilders_ColorProp {
  let value = m_color_builders_color_prop_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp::from_jobject(obj)
  }
}

///|
let m_color_builders_color_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp.Builder#Builder()>
pub fn ColorBuilders_ColorProp_Builder::new() -> ColorBuilders_ColorProp_Builder {
  let made = m_color_builders_color_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) => ColorBuilders_ColorProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_builders_color_prop_builder__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp$Builder", b"<init>", b"(I)V",
  false,
)

///|
/// Creates an instance of `Builder` from the given static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp.Builder#Builder(int)>
pub fn ColorBuilders_ColorProp_Builder::new_int(
  static_value : Int32,
) -> ColorBuilders_ColorProp_Builder {
  let made = m_color_builders_color_prop_builder__new_int.invoke_new_i32(
    static_value,
  )
  match made {
    Some(obj) => ColorBuilders_ColorProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_builders_color_prop_builder__set_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp$Builder", b"setArgb", b"(I)Landroidx/wear/protolayout/ColorBuilders$ColorProp$Builder;",
  false,
)

///|
/// Sets the static color value, in ARGB format.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp.Builder#setArgb(int)>
pub fn ColorBuilders_ColorProp_Builder::set_argb(
  self : ColorBuilders_ColorProp_Builder,
  argb : Int32,
) -> ColorBuilders_ColorProp_Builder {
  let value = m_color_builders_color_prop_builder__set_argb.invoke_obj_i32(
    self.0,
    argb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp_Builder::from_jobject(obj)
  }
}

///|
let m_color_builders_color_prop_builder__set_dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp$Builder", b"setDynamicValue",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;)Landroidx/wear/protolayout/ColorBuilders$ColorProp$Builder;",
  false,
)

///|
/// Sets the dynamic value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp.Builder#setDynamicValue(androidx.wear.protolayout.expression.DynamicBuilders.DynamicColor)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicColor] ColorBuilders_ColorProp_Builder::set_dynamic_value(
  self : ColorBuilders_ColorProp_Builder,
  dynamic_value : T,
) -> ColorBuilders_ColorProp_Builder {
  let value = m_color_builders_color_prop_builder__set_dynamic_value.invoke_obj_obj(
    self.0,
    dynamic_value.as_dynamic_builders_dynamic_color().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_ColorProp_Builder::cast(
  obj : T,
) -> ColorBuilders_ColorProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
