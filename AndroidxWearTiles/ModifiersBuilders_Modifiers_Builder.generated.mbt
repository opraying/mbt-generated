///|
/// Builder for `Modifiers`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder>
/// java: androidx.wear.tiles.ModifiersBuilders$Modifiers$Builder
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
  Some(b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder")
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"build", b"()Landroidx/wear/tiles/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#build()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#Builder()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"setBackground", b"(Landroidx/wear/tiles/ModifiersBuilders$Background;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the background (with optional corner radius) of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#setBackground(androidx.wear.tiles.ModifiersBuilders.Background)>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"setBorder", b"(Landroidx/wear/tiles/ModifiersBuilders$Border;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the border of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#setBorder(androidx.wear.tiles.ModifiersBuilders.Border)>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"setClickable", b"(Landroidx/wear/tiles/ModifiersBuilders$Clickable;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the clickable property of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#setClickable(androidx.wear.tiles.ModifiersBuilders.Clickable)>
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
let m_modifiers_builders_modifiers_builder__set_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"setMetadata", b"(Landroidx/wear/tiles/ModifiersBuilders$ElementMetadata;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets metadata about an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#setMetadata(androidx.wear.tiles.ModifiersBuilders.ElementMetadata)>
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
let m_modifiers_builders_modifiers_builder__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"setPadding", b"(Landroidx/wear/tiles/ModifiersBuilders$Padding;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the padding of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#setPadding(androidx.wear.tiles.ModifiersBuilders.Padding)>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers$Builder", b"setSemantics", b"(Landroidx/wear/tiles/ModifiersBuilders$Semantics;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers$Builder;",
  false,
)

///|
/// Sets the semantics of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers.Builder#setSemantics(androidx.wear.tiles.ModifiersBuilders.Semantics)>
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Modifiers_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Modifiers_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
