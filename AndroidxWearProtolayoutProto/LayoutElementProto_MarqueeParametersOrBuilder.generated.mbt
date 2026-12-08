///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$MarqueeParametersOrBuilder
/// shell: name only
pub struct LayoutElementProto_MarqueeParametersOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_MarqueeParametersOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_MarqueeParametersOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_MarqueeParametersOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_MarqueeParametersOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$MarqueeParametersOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_MarqueeParametersOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_MarqueeParametersOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_MarqueeParametersOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_MarqueeParametersOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_MarqueeParametersOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_MarqueeParametersOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_MarqueeParametersOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_MarqueeParametersOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_MarqueeParametersOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_MarqueeParametersOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_MarqueeParametersOrBuilder {
  fn as_layout_element_proto_marquee_parameters_or_builder(Self) -> LayoutElementProto_MarqueeParametersOrBuilder
}

///|
pub impl IsLayoutElementProto_MarqueeParametersOrBuilder for LayoutElementProto_MarqueeParametersOrBuilder with fn as_layout_element_proto_marquee_parameters_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_MarqueeParametersOrBuilder with IsLayoutElementProto_MarqueeParametersOrBuilder::{
  as_layout_element_proto_marquee_parameters_or_builder,
}
