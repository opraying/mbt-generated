///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontWeightProp
/// shell: name only
pub struct LayoutElementProto_FontWeightProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontWeightProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontWeightProp with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontWeightProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontWeightProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$FontWeightProp")
}

///|
pub impl Eq for LayoutElementProto_FontWeightProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontWeightProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontWeightProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontWeightProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontWeightProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_FontWeightProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_FontWeightProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_FontWeightProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontWeightProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontWeightProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_FontWeightProp {
  fn as_layout_element_proto_font_weight_prop(Self) -> LayoutElementProto_FontWeightProp
}

///|
pub impl IsLayoutElementProto_FontWeightProp for LayoutElementProto_FontWeightProp with fn as_layout_element_proto_font_weight_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontWeightProp with IsLayoutElementProto_FontWeightProp::{
  as_layout_element_proto_font_weight_prop,
}

///|
pub impl IsLayoutElementProto_FontWeightPropOrBuilder for LayoutElementProto_FontWeightProp with fn as_layout_element_proto_font_weight_prop_or_builder(
  self,
) {
  LayoutElementProto_FontWeightPropOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_FontWeightProp with IsLayoutElementProto_FontWeightPropOrBuilder::{
  as_layout_element_proto_font_weight_prop_or_builder,
}
