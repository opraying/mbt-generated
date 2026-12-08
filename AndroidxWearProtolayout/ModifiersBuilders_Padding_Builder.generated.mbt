///|
/// Builder for `Padding`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Padding$Builder
pub struct ModifiersBuilders_Padding_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Padding_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Padding_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Padding_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Padding_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Padding_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Padding_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Padding_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Padding_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Padding_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Padding_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Padding_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Padding_Builder {
  fn as_modifiers_builders_padding_builder(Self) -> ModifiersBuilders_Padding_Builder
}

///|
pub impl IsModifiersBuilders_Padding_Builder for ModifiersBuilders_Padding_Builder with fn as_modifiers_builders_padding_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Padding_Builder with IsModifiersBuilders_Padding_Builder::{
  as_modifiers_builders_padding_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Padding_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Padding_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_padding_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Padding;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#build()>
pub fn ModifiersBuilders_Padding_Builder::build(
  self : ModifiersBuilders_Padding_Builder,
) -> ModifiersBuilders_Padding {
  let value = m_modifiers_builders_padding_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#Builder()>
pub fn ModifiersBuilders_Padding_Builder::new() -> ModifiersBuilders_Padding_Builder {
  let made = m_modifiers_builders_padding_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_modifiers_builders_padding_builder__set_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setAll", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;",
  false,
)

///|
/// Sets the padding for all sides of the content, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setAll(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Padding_Builder::set_all(
  self : ModifiersBuilders_Padding_Builder,
  value : T,
) -> ModifiersBuilders_Padding_Builder {
  let value = m_modifiers_builders_padding_builder__set_all.invoke_obj_obj(
    self.0,
    value.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__set_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setBottom", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;",
  false,
)

///|
/// Sets the padding at the bottom, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setBottom(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Padding_Builder::set_bottom(
  self : ModifiersBuilders_Padding_Builder,
  bottom : T,
) -> ModifiersBuilders_Padding_Builder {
  let value = m_modifiers_builders_padding_builder__set_bottom.invoke_obj_obj(
    self.0,
    bottom.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__set_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setEnd", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;",
  false,
)

///|
/// Sets the padding on the end of the content, depending on the layout direction, in DP and the value of "rtl_aware".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setEnd(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Padding_Builder::set_end(
  self : ModifiersBuilders_Padding_Builder,
  end : T,
) -> ModifiersBuilders_Padding_Builder {
  let value = m_modifiers_builders_padding_builder__set_end.invoke_obj_obj(
    self.0,
    end.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__set_rtl_aware : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setRtlAware",
  b"(Landroidx/wear/protolayout/TypeBuilders$BoolProp;)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;",
  false,
)

///|
/// Sets whether the start/end padding is aware of RTL support.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setRtlAware(androidx.wear.protolayout.TypeBuilders.BoolProp)>
pub fn[T : IsTypeBuilders_BoolProp] ModifiersBuilders_Padding_Builder::set_rtl_aware(
  self : ModifiersBuilders_Padding_Builder,
  rtl_aware : T,
) -> ModifiersBuilders_Padding_Builder {
  let value = m_modifiers_builders_padding_builder__set_rtl_aware.invoke_obj_obj(
    self.0,
    rtl_aware.as_type_builders_bool_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__set_rtl_aware_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setRtlAware",
  b"(Z)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;", false,
)

///|
/// Sets whether the start/end padding is aware of RTL support.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setRtlAware(boolean)>
pub fn ModifiersBuilders_Padding_Builder::set_rtl_aware_bool(
  self : ModifiersBuilders_Padding_Builder,
  rtl_aware : Bool,
) -> ModifiersBuilders_Padding_Builder {
  let args = m_modifiers_builders_padding_builder__set_rtl_aware_bool.borrow_args(
    1,
  )
  args.set_bool(0, rtl_aware)
  let value = m_modifiers_builders_padding_builder__set_rtl_aware_bool.invoke_obj(
    self.0,
    args,
  )
  m_modifiers_builders_padding_builder__set_rtl_aware_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__set_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setStart", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;",
  false,
)

///|
/// Sets the padding on the start of the content, depending on the layout direction, in DP and the value of "rtl_aware".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setStart(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Padding_Builder::set_start(
  self : ModifiersBuilders_Padding_Builder,
  start : T,
) -> ModifiersBuilders_Padding_Builder {
  let value = m_modifiers_builders_padding_builder__set_start.invoke_obj_obj(
    self.0,
    start.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding_builder__set_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding$Builder", b"setTop", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Padding$Builder;",
  false,
)

///|
/// Sets the padding at the top, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding.Builder#setTop(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Padding_Builder::set_top(
  self : ModifiersBuilders_Padding_Builder,
  top : T,
) -> ModifiersBuilders_Padding_Builder {
  let value = m_modifiers_builders_padding_builder__set_top.invoke_obj_obj(
    self.0,
    top.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Padding_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Padding_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
