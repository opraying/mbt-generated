///|
/// Metadata about an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata>
/// java: androidx.wear.protolayout.ModifiersBuilders$ElementMetadata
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
  Some(b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata")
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
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata#getFingerprint()>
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
let m_modifiers_builders_element_metadata__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$ElementMetadata;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$ElementMetadata;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata#fromProto(androidx.wear.protolayout.proto.ModifiersProto.ElementMetadata,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_ElementMetadata,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_ElementMetadata::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_ElementMetadata {
  let args = m_modifiers_builders_element_metadata__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_element_metadata().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_element_metadata__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_element_metadata__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ElementMetadata::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ElementMetadata::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_element_metadata__tag_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata", b"getTagData",
  b"()[B", false,
)

///|
/// Gets property describing the element with which it is associated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata#getTagData()>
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
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$ElementMetadata;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata#toProto()>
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
let m_modifiers_builders_element_metadata__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ElementMetadata", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ElementMetadata#toString()>
pub fn ModifiersBuilders_ElementMetadata::to_string_(
  self : ModifiersBuilders_ElementMetadata,
) -> String {
  let value = m_modifiers_builders_element_metadata__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ElementMetadata::cast(
  obj : T,
) -> ModifiersBuilders_ElementMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}
