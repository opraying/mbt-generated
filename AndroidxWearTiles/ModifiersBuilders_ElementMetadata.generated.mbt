///|
/// Metadata about an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ElementMetadata>
/// java: androidx.wear.tiles.ModifiersBuilders$ElementMetadata
pub struct ModifiersBuilders_ElementMetadata(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ElementMetadata with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ElementMetadata with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ElementMetadata(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ElementMetadata with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$ElementMetadata")
}

///|
pub impl Eq for ModifiersBuilders_ElementMetadata with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ElementMetadata with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ElementMetadata with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ElementMetadata with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ElementMetadata with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ElementMetadata with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_ElementMetadata with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_ElementMetadata with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ElementMetadata",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ElementMetadata with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_ElementMetadata {
  fn as_modifiers_builders_element_metadata(Self) -> ModifiersBuilders_ElementMetadata
}

///|
pub impl IsModifiersBuilders_ElementMetadata for ModifiersBuilders_ElementMetadata with fn as_modifiers_builders_element_metadata(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ElementMetadata with IsModifiersBuilders_ElementMetadata::{
  as_modifiers_builders_element_metadata,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ElementMetadata with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ElementMetadata with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_element_metadata__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ElementMetadata", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ElementMetadata#getFingerprint()>
pub fn ModifiersBuilders_ElementMetadata::fingerprint(
  self : ModifiersBuilders_ElementMetadata,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_element_metadata__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_element_metadata__tag_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ElementMetadata", b"getTagData", b"()[B",
  false,
)

///|
/// Gets property describing the element with which it is associated.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ElementMetadata#getTagData()>
pub fn ModifiersBuilders_ElementMetadata::tag_data(
  self : ModifiersBuilders_ElementMetadata,
) -> @JniRuntime.JByteArray {
  let value = m_modifiers_builders_element_metadata__tag_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_element_metadata__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ElementMetadata", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$ElementMetadata;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ElementMetadata#toProto()>
pub fn ModifiersBuilders_ElementMetadata::to_proto(
  self : ModifiersBuilders_ElementMetadata,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_ElementMetadata {
  let value = m_modifiers_builders_element_metadata__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_ElementMetadata::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_ElementMetadata::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ElementMetadata::cast(
  obj : T,
) -> ModifiersBuilders_ElementMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}
