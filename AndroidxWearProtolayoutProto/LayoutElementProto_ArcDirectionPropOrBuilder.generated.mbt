///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcDirectionPropOrBuilder
/// shell: name only
pub struct LayoutElementProto_ArcDirectionPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcDirectionPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcDirectionPropOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcDirectionPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcDirectionPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$ArcDirectionPropOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_ArcDirectionPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcDirectionPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcDirectionPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcDirectionPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcDirectionPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_ArcDirectionPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_ArcDirectionPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_ArcDirectionPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcDirectionPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcDirectionPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_ArcDirectionPropOrBuilder {
  fn as_layout_element_proto_arc_direction_prop_or_builder(Self) -> LayoutElementProto_ArcDirectionPropOrBuilder
}

///|
pub impl IsLayoutElementProto_ArcDirectionPropOrBuilder for LayoutElementProto_ArcDirectionPropOrBuilder with fn as_layout_element_proto_arc_direction_prop_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcDirectionPropOrBuilder with IsLayoutElementProto_ArcDirectionPropOrBuilder::{
  as_layout_element_proto_arc_direction_prop_or_builder,
}
