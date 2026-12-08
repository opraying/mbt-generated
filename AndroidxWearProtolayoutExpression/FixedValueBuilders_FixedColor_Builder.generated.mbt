///|
/// Builder for `FixedColor`.
/// signature: Ljava/lang/Object;Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor$Builder;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue$Builder<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedColor.Builder>
/// java: androidx.wear.protolayout.expression.FixedValueBuilders$FixedColor$Builder
pub struct FixedValueBuilders_FixedColor_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedColor_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedColor_Builder with fn from_jobject(
  obj,
) {
  FixedValueBuilders_FixedColor_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedColor_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedColor$Builder",
  )
}

///|
pub impl Eq for FixedValueBuilders_FixedColor_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedValueBuilders_FixedColor_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedValueBuilders_FixedColor_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with Eq::{equal, not_equal}

///|
pub extend FixedValueBuilders_FixedColor_Builder with Hash::{hash_combine, hash}

///|
pub extend FixedValueBuilders_FixedColor_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedValueBuilders_FixedColor_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FixedValueBuilders_FixedColor_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedValueBuilders_FixedColor_Builder {
  fn as_fixed_value_builders_fixed_color_builder(Self) -> FixedValueBuilders_FixedColor_Builder
}

///|
pub impl IsFixedValueBuilders_FixedColor_Builder for FixedValueBuilders_FixedColor_Builder with fn as_fixed_value_builders_fixed_color_builder(
  self,
) {
  self
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with IsFixedValueBuilders_FixedColor_Builder::{
  as_fixed_value_builders_fixed_color_builder,
}

///|
pub impl IsDynamicBuilders_DynamicColor_Builder for FixedValueBuilders_FixedColor_Builder with fn as_dynamic_builders_dynamic_color_builder(
  self,
) {
  DynamicBuilders_DynamicColor_Builder::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with IsDynamicBuilders_DynamicColor_Builder::{
  as_dynamic_builders_dynamic_color_builder,
}

///|
pub impl IsDynamicDataBuilders_DynamicDataValue_Builder for FixedValueBuilders_FixedColor_Builder with fn as_dynamic_data_builders_dynamic_data_value_builder(
  self,
) {
  DynamicDataBuilders_DynamicDataValue_Builder::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with IsDynamicDataBuilders_DynamicDataValue_Builder::{
  as_dynamic_data_builders_dynamic_data_value_builder,
}

///|
pub impl @JavaLang.IsObject for FixedValueBuilders_FixedColor_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedColor_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fixed_value_builders_fixed_color_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedColor$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedColor.Builder#Builder()>
pub fn FixedValueBuilders_FixedColor_Builder::new() -> FixedValueBuilders_FixedColor_Builder {
  let made = m_fixed_value_builders_fixed_color_builder__new.invoke_new_0()
  match made {
    Some(obj) => FixedValueBuilders_FixedColor_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedColor_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_fixed_value_builders_fixed_color_builder__set_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedColor$Builder",
  b"setArgb", b"(I)Landroidx/wear/protolayout/expression/FixedValueBuilders$FixedColor$Builder;",
  false,
)

///|
/// Sets the color value, in ARGB format.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedColor.Builder#setArgb(int)>
pub fn FixedValueBuilders_FixedColor_Builder::set_argb(
  self : FixedValueBuilders_FixedColor_Builder,
  argb : Int32,
) -> FixedValueBuilders_FixedColor_Builder {
  let value = m_fixed_value_builders_fixed_color_builder__set_argb.invoke_obj_i32(
    self.0,
    argb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedColor_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => FixedValueBuilders_FixedColor_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FixedValueBuilders_FixedColor_Builder::cast(
  obj : T,
) -> FixedValueBuilders_FixedColor_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
