///|
/// Builder for `Semantics`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Semantics$Builder
pub struct ModifiersBuilders_Semantics_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Semantics_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Semantics_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Semantics_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Semantics_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Semantics_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Semantics_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Semantics_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Semantics_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Semantics_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Semantics_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Semantics_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Semantics_Builder {
  fn as_modifiers_builders_semantics_builder(Self) -> ModifiersBuilders_Semantics_Builder
}

///|
pub impl IsModifiersBuilders_Semantics_Builder for ModifiersBuilders_Semantics_Builder with fn as_modifiers_builders_semantics_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Semantics_Builder with IsModifiersBuilders_Semantics_Builder::{
  as_modifiers_builders_semantics_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Semantics_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Semantics_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_semantics_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Semantics;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder#build()>
pub fn ModifiersBuilders_Semantics_Builder::build(
  self : ModifiersBuilders_Semantics_Builder,
) -> ModifiersBuilders_Semantics {
  let value = m_modifiers_builders_semantics_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Semantics::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_semantics_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder#Builder()>
pub fn ModifiersBuilders_Semantics_Builder::new() -> ModifiersBuilders_Semantics_Builder {
  let made = m_modifiers_builders_semantics_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Semantics_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_semantics_builder__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder", b"setContentDescription",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/ModifiersBuilders$Semantics$Builder;",
  false,
)

///|
/// Sets the content description associated with this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder#setContentDescription(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] ModifiersBuilders_Semantics_Builder::set_content_description(
  self : ModifiersBuilders_Semantics_Builder,
  content_description : T,
) -> ModifiersBuilders_Semantics_Builder {
  let value = m_modifiers_builders_semantics_builder__set_content_description.invoke_obj_obj(
    self.0,
    content_description.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Semantics_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_semantics_builder__set_content_description_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder", b"setContentDescription",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/ModifiersBuilders$Semantics$Builder;",
  false,
)

///|
/// Sets the content description associated with this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder#setContentDescription(java.lang.String)>
pub fn ModifiersBuilders_Semantics_Builder::set_content_description_string(
  self : ModifiersBuilders_Semantics_Builder,
  content_description : String,
) -> ModifiersBuilders_Semantics_Builder {
  let args = m_modifiers_builders_semantics_builder__set_content_description_string.borrow_args(
    1,
  )
  args.set_string(0, content_description)
  let value = m_modifiers_builders_semantics_builder__set_content_description_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_modifiers_builders_semantics_builder__set_content_description_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Semantics_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_semantics_builder__set_role : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder", b"setRole", b"(I)Landroidx/wear/protolayout/ModifiersBuilders$Semantics$Builder;",
  false,
)

///|
/// Sets the type of user interface element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder#setRole(int)>
pub fn ModifiersBuilders_Semantics_Builder::set_role(
  self : ModifiersBuilders_Semantics_Builder,
  role : Int32,
) -> ModifiersBuilders_Semantics_Builder {
  let value = m_modifiers_builders_semantics_builder__set_role.invoke_obj_i32(
    self.0,
    role,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Semantics_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_semantics_builder__set_state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics$Builder", b"setStateDescription",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/ModifiersBuilders$Semantics$Builder;",
  false,
)

///|
/// Sets the localized state description of the semantics node.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics.Builder#setStateDescription(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] ModifiersBuilders_Semantics_Builder::set_state_description(
  self : ModifiersBuilders_Semantics_Builder,
  state_description : T,
) -> ModifiersBuilders_Semantics_Builder {
  let value = m_modifiers_builders_semantics_builder__set_state_description.invoke_obj_obj(
    self.0,
    state_description.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Semantics_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Semantics_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Semantics_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
