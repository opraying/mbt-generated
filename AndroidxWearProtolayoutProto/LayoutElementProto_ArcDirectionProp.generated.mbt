///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcDirectionProp
/// shell: name only
pub struct LayoutElementProto_ArcDirectionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcDirectionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcDirectionProp with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcDirectionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcDirectionProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcDirectionProp")
}

///|
pub impl Eq for LayoutElementProto_ArcDirectionProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcDirectionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcDirectionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcDirectionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcDirectionProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcDirectionProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcDirectionProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcDirectionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcDirectionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcDirectionProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcDirectionProp {
  fn as_layout_element_proto_arc_direction_prop(Self) -> LayoutElementProto_ArcDirectionProp
}

///|
pub impl IsLayoutElementProto_ArcDirectionProp for LayoutElementProto_ArcDirectionProp with fn as_layout_element_proto_arc_direction_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcDirectionProp with IsLayoutElementProto_ArcDirectionProp::{
  as_layout_element_proto_arc_direction_prop,
}

///|
pub impl IsLayoutElementProto_ArcDirectionPropOrBuilder for LayoutElementProto_ArcDirectionProp with fn as_layout_element_proto_arc_direction_prop_or_builder(
  self,
) {
  LayoutElementProto_ArcDirectionPropOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ArcDirectionProp with IsLayoutElementProto_ArcDirectionPropOrBuilder::{
  as_layout_element_proto_arc_direction_prop_or_builder,
}
