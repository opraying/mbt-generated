///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$TextOverflowPropOrBuilder
/// shell: name only
pub struct LayoutElementProto_TextOverflowPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOverflowPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOverflowPropOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_TextOverflowPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOverflowPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$TextOverflowPropOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_TextOverflowPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_TextOverflowPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_TextOverflowPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_TextOverflowPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_TextOverflowPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_TextOverflowPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_TextOverflowPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_TextOverflowPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_TextOverflowPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_TextOverflowPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_TextOverflowPropOrBuilder {
  fn as_layout_element_proto_text_overflow_prop_or_builder(Self) -> LayoutElementProto_TextOverflowPropOrBuilder
}

///|
pub impl IsLayoutElementProto_TextOverflowPropOrBuilder for LayoutElementProto_TextOverflowPropOrBuilder with fn as_layout_element_proto_text_overflow_prop_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_TextOverflowPropOrBuilder with IsLayoutElementProto_TextOverflowPropOrBuilder::{
  as_layout_element_proto_text_overflow_prop_or_builder,
}
