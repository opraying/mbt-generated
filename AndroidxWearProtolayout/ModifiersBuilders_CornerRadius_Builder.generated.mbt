///|
/// Builder for `CornerRadius`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$CornerRadius$Builder
pub struct ModifiersBuilders_CornerRadius_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_CornerRadius_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_CornerRadius_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_CornerRadius_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_CornerRadius_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius$Builder")
}

///|
pub impl Eq for ModifiersBuilders_CornerRadius_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_CornerRadius_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_CornerRadius_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_CornerRadius_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_CornerRadius_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_CornerRadius_Builder {
  fn as_modifiers_builders_corner_radius_builder(Self) -> ModifiersBuilders_CornerRadius_Builder
}

///|
pub impl IsModifiersBuilders_CornerRadius_Builder for ModifiersBuilders_CornerRadius_Builder with fn as_modifiers_builders_corner_radius_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with IsModifiersBuilders_CornerRadius_Builder::{
  as_modifiers_builders_corner_radius_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_CornerRadius_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_CornerRadius_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_corner_radius_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius.Builder#build()>
pub fn ModifiersBuilders_CornerRadius_Builder::build(
  self : ModifiersBuilders_CornerRadius_Builder,
) -> ModifiersBuilders_CornerRadius {
  let value = m_modifiers_builders_corner_radius_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_CornerRadius::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_radius_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius$Builder", b"<init>",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;Landroidx/wear/protolayout/DimensionBuilders$DpProp;)V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius.Builder#Builder(androidx.wear.protolayout.DimensionBuilders.DpProp,%20androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T0 : IsDimensionBuilders_DpProp, T1 : IsDimensionBuilders_DpProp] ModifiersBuilders_CornerRadius_Builder::new(
  x : T0,
  y : T1,
) -> ModifiersBuilders_CornerRadius_Builder {
  let args = m_modifiers_builders_corner_radius_builder__new.borrow_args(2)
  let held0 = x.as_dimension_builders_dp_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = y.as_dimension_builders_dp_prop().as_jobject()
  args.set_obj(1, held1)
  let made = m_modifiers_builders_corner_radius_builder__new.invoke_new(args)
  m_modifiers_builders_corner_radius_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ModifiersBuilders_CornerRadius_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_CornerRadius_Builder::cast(
  obj : T,
) -> ModifiersBuilders_CornerRadius_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
