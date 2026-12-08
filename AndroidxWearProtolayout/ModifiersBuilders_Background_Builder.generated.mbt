///|
/// Builder for `Background`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Background$Builder
pub struct ModifiersBuilders_Background_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Background_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Background$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Background_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Background_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Background_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Background_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Background_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Background_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Background_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Background_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Background_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Background_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Background_Builder {
  fn as_modifiers_builders_background_builder(Self) -> ModifiersBuilders_Background_Builder
}

///|
pub impl IsModifiersBuilders_Background_Builder for ModifiersBuilders_Background_Builder with fn as_modifiers_builders_background_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Background_Builder with IsModifiersBuilders_Background_Builder::{
  as_modifiers_builders_background_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Background_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Background_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_background_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Background;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background.Builder#build()>
pub fn ModifiersBuilders_Background_Builder::build(
  self : ModifiersBuilders_Background_Builder,
) -> ModifiersBuilders_Background {
  let value = m_modifiers_builders_background_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Background::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Background::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_background_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background.Builder#Builder()>
pub fn ModifiersBuilders_Background_Builder::new() -> ModifiersBuilders_Background_Builder {
  let made = m_modifiers_builders_background_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Background_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Background_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_background_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background$Builder", b"setColor",
  b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;)Landroidx/wear/protolayout/ModifiersBuilders$Background$Builder;",
  false,
)

///|
/// Sets the background color for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background.Builder#setColor(androidx.wear.protolayout.ColorBuilders.ColorProp)>
pub fn[T : IsColorBuilders_ColorProp] ModifiersBuilders_Background_Builder::set_color(
  self : ModifiersBuilders_Background_Builder,
  color : T,
) -> ModifiersBuilders_Background_Builder {
  let value = m_modifiers_builders_background_builder__set_color.invoke_obj_obj(
    self.0,
    color.as_color_builders_color_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Background_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Background_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_background_builder__set_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background$Builder", b"setCorner",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Corner;)Landroidx/wear/protolayout/ModifiersBuilders$Background$Builder;",
  false,
)

///|
/// Sets the corner properties of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background.Builder#setCorner(androidx.wear.protolayout.ModifiersBuilders.Corner)>
pub fn[T : IsModifiersBuilders_Corner] ModifiersBuilders_Background_Builder::set_corner(
  self : ModifiersBuilders_Background_Builder,
  corner : T,
) -> ModifiersBuilders_Background_Builder {
  let value = m_modifiers_builders_background_builder__set_corner.invoke_obj_obj(
    self.0,
    corner.as_modifiers_builders_corner().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Background_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Background_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Background_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Background_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
