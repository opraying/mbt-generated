///|
/// Builder for `ArcModifiers`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$ArcModifiers$Builder
pub struct ModifiersBuilders_ArcModifiers_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ArcModifiers_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder")
}

///|
pub impl Eq for ModifiersBuilders_ArcModifiers_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ArcModifiers_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ArcModifiers_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_ArcModifiers_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ArcModifiers_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_ArcModifiers_Builder {
  fn as_modifiers_builders_arc_modifiers_builder(Self) -> ModifiersBuilders_ArcModifiers_Builder
}

///|
pub impl IsModifiersBuilders_ArcModifiers_Builder for ModifiersBuilders_ArcModifiers_Builder with fn as_modifiers_builders_arc_modifiers_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with IsModifiersBuilders_ArcModifiers_Builder::{
  as_modifiers_builders_arc_modifiers_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ArcModifiers_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ArcModifiers_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_arc_modifiers_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers.Builder#build()>
pub fn ModifiersBuilders_ArcModifiers_Builder::build(
  self : ModifiersBuilders_ArcModifiers_Builder,
) -> ModifiersBuilders_ArcModifiers {
  let value = m_modifiers_builders_arc_modifiers_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ArcModifiers::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ArcModifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_arc_modifiers_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers.Builder#Builder()>
pub fn ModifiersBuilders_ArcModifiers_Builder::new() -> ModifiersBuilders_ArcModifiers_Builder {
  let made = m_modifiers_builders_arc_modifiers_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_ArcModifiers_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ArcModifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_arc_modifiers_builder__set_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder", b"setClickable",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Clickable;)Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder;",
  false,
)

///|
/// Sets allows its wrapped element to have actions associated with it, which will be executed when the element is tapped.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers.Builder#setClickable(androidx.wear.protolayout.ModifiersBuilders.Clickable)>
pub fn[T : IsModifiersBuilders_Clickable] ModifiersBuilders_ArcModifiers_Builder::set_clickable(
  self : ModifiersBuilders_ArcModifiers_Builder,
  clickable : T,
) -> ModifiersBuilders_ArcModifiers_Builder {
  let value = m_modifiers_builders_arc_modifiers_builder__set_clickable.invoke_obj_obj(
    self.0,
    clickable.as_modifiers_builders_clickable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ArcModifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_ArcModifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_arc_modifiers_builder__set_opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder", b"setOpacity",
  b"(Landroidx/wear/protolayout/TypeBuilders$FloatProp;)Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder;",
  false,
)

///|
/// Sets the opacity of the element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers.Builder#setOpacity(androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T : IsTypeBuilders_FloatProp] ModifiersBuilders_ArcModifiers_Builder::set_opacity(
  self : ModifiersBuilders_ArcModifiers_Builder,
  opacity : T,
) -> ModifiersBuilders_ArcModifiers_Builder {
  let value = m_modifiers_builders_arc_modifiers_builder__set_opacity.invoke_obj_obj(
    self.0,
    opacity.as_type_builders_float_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ArcModifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_ArcModifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_arc_modifiers_builder__set_semantics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder", b"setSemantics",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Semantics;)Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers$Builder;",
  false,
)

///|
/// Sets adds metadata for the modified element, for example, screen reader content descriptions.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers.Builder#setSemantics(androidx.wear.protolayout.ModifiersBuilders.Semantics)>
pub fn[T : IsModifiersBuilders_Semantics] ModifiersBuilders_ArcModifiers_Builder::set_semantics(
  self : ModifiersBuilders_ArcModifiers_Builder,
  semantics : T,
) -> ModifiersBuilders_ArcModifiers_Builder {
  let value = m_modifiers_builders_arc_modifiers_builder__set_semantics.invoke_obj_obj(
    self.0,
    semantics.as_modifiers_builders_semantics().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ArcModifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_ArcModifiers_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ArcModifiers_Builder::cast(
  obj : T,
) -> ModifiersBuilders_ArcModifiers_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
