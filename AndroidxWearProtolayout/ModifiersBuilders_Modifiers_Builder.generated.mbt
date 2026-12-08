///|
/// Builder for `Modifiers`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Modifiers$Builder
pub struct ModifiersBuilders_Modifiers_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Modifiers_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Modifiers_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Modifiers_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Modifiers_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Modifiers_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Modifiers_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Modifiers_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Modifiers_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Modifiers_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Modifiers_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Modifiers_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Modifiers_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Modifiers_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Modifiers_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Modifiers_Builder {
  fn as_modifiers_builders_modifiers_builder(Self) -> ModifiersBuilders_Modifiers_Builder
}

///|
pub impl IsModifiersBuilders_Modifiers_Builder for ModifiersBuilders_Modifiers_Builder with fn as_modifiers_builders_modifiers_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Modifiers_Builder with IsModifiersBuilders_Modifiers_Builder::{
  as_modifiers_builders_modifiers_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Modifiers_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Modifiers_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_modifiers_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#build()>
pub fn ModifiersBuilders_Modifiers_Builder::build(
  self : ModifiersBuilders_Modifiers_Builder,
) -> ModifiersBuilders_Modifiers {
  let value = m_modifiers_builders_modifiers_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Modifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#Builder()>
pub fn ModifiersBuilders_Modifiers_Builder::new() -> ModifiersBuilders_Modifiers_Builder {
  let made = m_modifiers_builders_modifiers_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setBackground",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Background;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the background (with optional corner radius) of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setBackground(androidx.wear.protolayout.ModifiersBuilders.Background)>
pub fn[T : IsModifiersBuilders_Background] ModifiersBuilders_Modifiers_Builder::set_background(
  self : ModifiersBuilders_Modifiers_Builder,
  background : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_background.invoke_obj_obj(
    self.0,
    background.as_modifiers_builders_background().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_border : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setBorder",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Border;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the border of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setBorder(androidx.wear.protolayout.ModifiersBuilders.Border)>
pub fn[T : IsModifiersBuilders_Border] ModifiersBuilders_Modifiers_Builder::set_border(
  self : ModifiersBuilders_Modifiers_Builder,
  border : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_border.invoke_obj_obj(
    self.0,
    border.as_modifiers_builders_border().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setClickable",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Clickable;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the clickable property of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setClickable(androidx.wear.protolayout.ModifiersBuilders.Clickable)>
pub fn[T : IsModifiersBuilders_Clickable] ModifiersBuilders_Modifiers_Builder::set_clickable(
  self : ModifiersBuilders_Modifiers_Builder,
  clickable : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_clickable.invoke_obj_obj(
    self.0,
    clickable.as_modifiers_builders_clickable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_content_update_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setContentUpdateAnimation",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the content transition of an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setContentUpdateAnimation(androidx.wear.protolayout.ModifiersBuilders.AnimatedVisibility)>
pub fn[T : IsModifiersBuilders_AnimatedVisibility] ModifiersBuilders_Modifiers_Builder::set_content_update_animation(
  self : ModifiersBuilders_Modifiers_Builder,
  content_update_animation : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_content_update_animation.invoke_obj_obj(
    self.0,
    content_update_animation
    .as_modifiers_builders_animated_visibility()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setMetadata",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$ElementMetadata;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets metadata about an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setMetadata(androidx.wear.protolayout.ModifiersBuilders.ElementMetadata)>
pub fn[T : IsModifiersBuilders_ElementMetadata] ModifiersBuilders_Modifiers_Builder::set_metadata(
  self : ModifiersBuilders_Modifiers_Builder,
  metadata : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_metadata.invoke_obj_obj(
    self.0,
    metadata.as_modifiers_builders_element_metadata().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setOpacity",
  b"(Landroidx/wear/protolayout/TypeBuilders$FloatProp;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the opacity of the element with a value from 0 to 1, where 0 means the element is completely transparent and 1 means the element is completely opaque.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setOpacity(androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T : IsTypeBuilders_FloatProp] ModifiersBuilders_Modifiers_Builder::set_opacity(
  self : ModifiersBuilders_Modifiers_Builder,
  opacity : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_opacity.invoke_obj_obj(
    self.0,
    opacity.as_type_builders_float_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setPadding",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Padding;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the padding of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setPadding(androidx.wear.protolayout.ModifiersBuilders.Padding)>
pub fn[T : IsModifiersBuilders_Padding] ModifiersBuilders_Modifiers_Builder::set_padding(
  self : ModifiersBuilders_Modifiers_Builder,
  padding : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_padding.invoke_obj_obj(
    self.0,
    padding.as_modifiers_builders_padding().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_semantics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setSemantics",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Semantics;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the semantics of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setSemantics(androidx.wear.protolayout.ModifiersBuilders.Semantics)>
pub fn[T : IsModifiersBuilders_Semantics] ModifiersBuilders_Modifiers_Builder::set_semantics(
  self : ModifiersBuilders_Modifiers_Builder,
  semantics : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_semantics.invoke_obj_obj(
    self.0,
    semantics.as_modifiers_builders_semantics().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setTransformation",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Transformation;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the transformation applied to the element post-layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setTransformation(androidx.wear.protolayout.ModifiersBuilders.Transformation)>
pub fn[T : IsModifiersBuilders_Transformation] ModifiersBuilders_Modifiers_Builder::set_transformation(
  self : ModifiersBuilders_Modifiers_Builder,
  transformation : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_transformation.invoke_obj_obj(
    self.0,
    transformation.as_modifiers_builders_transformation().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers_builder__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder", b"setVisible",
  b"(Landroidx/wear/protolayout/TypeBuilders$BoolProp;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets whether the attached element is visible, or hidden.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers.Builder#setVisible(androidx.wear.protolayout.TypeBuilders.BoolProp)>
pub fn[T : IsTypeBuilders_BoolProp] ModifiersBuilders_Modifiers_Builder::set_visible(
  self : ModifiersBuilders_Modifiers_Builder,
  visible : T,
) -> ModifiersBuilders_Modifiers_Builder {
  let value = m_modifiers_builders_modifiers_builder__set_visible.invoke_obj_obj(
    self.0,
    visible.as_type_builders_bool_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Modifiers_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Modifiers_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Modifiers_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
