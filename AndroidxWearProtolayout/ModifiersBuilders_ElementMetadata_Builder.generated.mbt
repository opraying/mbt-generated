///|
/// Builder for `ElementMetadata`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$ElementMetadata$Builder
pub struct ModifiersBuilders_ElementMetadata_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ElementMetadata_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ElementMetadata_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ElementMetadata_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ElementMetadata_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata$Builder")
}

///|
pub impl Eq for ModifiersBuilders_ElementMetadata_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ElementMetadata_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ElementMetadata_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_ElementMetadata_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ElementMetadata_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_ElementMetadata_Builder {
  fn as_modifiers_builders_element_metadata_builder(Self) -> ModifiersBuilders_ElementMetadata_Builder
}

///|
pub impl IsModifiersBuilders_ElementMetadata_Builder for ModifiersBuilders_ElementMetadata_Builder with fn as_modifiers_builders_element_metadata_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with IsModifiersBuilders_ElementMetadata_Builder::{
  as_modifiers_builders_element_metadata_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ElementMetadata_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ElementMetadata_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_element_metadata_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$ElementMetadata;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata.Builder#build()>
pub fn ModifiersBuilders_ElementMetadata_Builder::build(
  self : ModifiersBuilders_ElementMetadata_Builder,
) -> ModifiersBuilders_ElementMetadata {
  let value = m_modifiers_builders_element_metadata_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ElementMetadata::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ElementMetadata::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_element_metadata_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata.Builder#Builder()>
pub fn ModifiersBuilders_ElementMetadata_Builder::new() -> ModifiersBuilders_ElementMetadata_Builder {
  let made = m_modifiers_builders_element_metadata_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_ElementMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ElementMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_element_metadata_builder__set_tag_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata$Builder", b"setTagData",
  b"([B)Landroidx/wear/protolayout/ModifiersBuilders$ElementMetadata$Builder;", false,
)

///|
/// Sets property describing the element with which it is associated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata.Builder#setTagData(byte[])>
pub fn ModifiersBuilders_ElementMetadata_Builder::set_tag_data(
  self : ModifiersBuilders_ElementMetadata_Builder,
  tag_data : @JniRuntime.JByteArray,
) -> ModifiersBuilders_ElementMetadata_Builder {
  let value = m_modifiers_builders_element_metadata_builder__set_tag_data.invoke_obj_obj(
    self.0,
    tag_data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ElementMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_ElementMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ElementMetadata_Builder::cast(
  obj : T,
) -> ModifiersBuilders_ElementMetadata_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
