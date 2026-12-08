///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ContentScaleModePropOrBuilder
/// shell: name only
pub struct LayoutElementProto_ContentScaleModePropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ContentScaleModePropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ContentScaleModePropOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ContentScaleModePropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ContentScaleModePropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$ContentScaleModePropOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_ContentScaleModePropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ContentScaleModePropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ContentScaleModePropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ContentScaleModePropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ContentScaleModePropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_ContentScaleModePropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_ContentScaleModePropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_ContentScaleModePropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ContentScaleModePropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ContentScaleModePropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_ContentScaleModePropOrBuilder {
  fn as_layout_element_proto_content_scale_mode_prop_or_builder(Self) -> LayoutElementProto_ContentScaleModePropOrBuilder
}

///|
pub impl IsLayoutElementProto_ContentScaleModePropOrBuilder for LayoutElementProto_ContentScaleModePropOrBuilder with fn as_layout_element_proto_content_scale_mode_prop_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ContentScaleModePropOrBuilder with IsLayoutElementProto_ContentScaleModePropOrBuilder::{
  as_layout_element_proto_content_scale_mode_prop_or_builder,
}
