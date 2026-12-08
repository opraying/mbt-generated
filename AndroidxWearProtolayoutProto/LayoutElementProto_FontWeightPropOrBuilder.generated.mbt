///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontWeightPropOrBuilder
/// shell: name only
pub struct LayoutElementProto_FontWeightPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontWeightPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontWeightPropOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontWeightPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontWeightPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$FontWeightPropOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_FontWeightPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontWeightPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontWeightPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontWeightPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontWeightPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_FontWeightPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_FontWeightPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_FontWeightPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontWeightPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontWeightPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_FontWeightPropOrBuilder {
  fn as_layout_element_proto_font_weight_prop_or_builder(Self) -> LayoutElementProto_FontWeightPropOrBuilder
}

///|
pub impl IsLayoutElementProto_FontWeightPropOrBuilder for LayoutElementProto_FontWeightPropOrBuilder with fn as_layout_element_proto_font_weight_prop_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontWeightPropOrBuilder with IsLayoutElementProto_FontWeightPropOrBuilder::{
  as_layout_element_proto_font_weight_prop_or_builder,
}
