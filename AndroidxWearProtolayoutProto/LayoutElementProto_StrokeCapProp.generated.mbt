///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$StrokeCapProp
/// shell: name only
pub struct LayoutElementProto_StrokeCapProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_StrokeCapProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_StrokeCapProp with fn from_jobject(
  obj,
) {
  LayoutElementProto_StrokeCapProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_StrokeCapProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$StrokeCapProp")
}

///|
pub impl Eq for LayoutElementProto_StrokeCapProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_StrokeCapProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_StrokeCapProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_StrokeCapProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_StrokeCapProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_StrokeCapProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_StrokeCapProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_StrokeCapProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_StrokeCapProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_StrokeCapProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_StrokeCapProp {
  fn as_layout_element_proto_stroke_cap_prop(Self) -> LayoutElementProto_StrokeCapProp
}

///|
pub impl IsLayoutElementProto_StrokeCapProp for LayoutElementProto_StrokeCapProp with fn as_layout_element_proto_stroke_cap_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_StrokeCapProp with IsLayoutElementProto_StrokeCapProp::{
  as_layout_element_proto_stroke_cap_prop,
}

///|
pub impl IsLayoutElementProto_StrokeCapPropOrBuilder for LayoutElementProto_StrokeCapProp with fn as_layout_element_proto_stroke_cap_prop_or_builder(
  self,
) {
  LayoutElementProto_StrokeCapPropOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_StrokeCapProp with IsLayoutElementProto_StrokeCapPropOrBuilder::{
  as_layout_element_proto_stroke_cap_prop_or_builder,
}
