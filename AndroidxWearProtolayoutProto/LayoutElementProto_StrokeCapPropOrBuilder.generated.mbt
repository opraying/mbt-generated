///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$StrokeCapPropOrBuilder
/// shell: name only
pub struct LayoutElementProto_StrokeCapPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_StrokeCapPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_StrokeCapPropOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_StrokeCapPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_StrokeCapPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$StrokeCapPropOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_StrokeCapPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_StrokeCapPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_StrokeCapPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_StrokeCapPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_StrokeCapPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_StrokeCapPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_StrokeCapPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_StrokeCapPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_StrokeCapPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_StrokeCapPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_StrokeCapPropOrBuilder {
  fn as_layout_element_proto_stroke_cap_prop_or_builder(Self) -> LayoutElementProto_StrokeCapPropOrBuilder
}

///|
pub impl IsLayoutElementProto_StrokeCapPropOrBuilder for LayoutElementProto_StrokeCapPropOrBuilder with fn as_layout_element_proto_stroke_cap_prop_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_StrokeCapPropOrBuilder with IsLayoutElementProto_StrokeCapPropOrBuilder::{
  as_layout_element_proto_stroke_cap_prop_or_builder,
}
