///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcAdapterOrBuilder
/// shell: name only
pub struct LayoutElementProto_ArcAdapterOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcAdapterOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcAdapterOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcAdapterOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcAdapterOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$ArcAdapterOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_ArcAdapterOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcAdapterOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcAdapterOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcAdapterOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcAdapterOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcAdapterOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_ArcAdapterOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcAdapterOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcAdapterOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcAdapterOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcAdapterOrBuilder {
  fn as_layout_element_proto_arc_adapter_or_builder(Self) -> LayoutElementProto_ArcAdapterOrBuilder
}

///|
pub impl IsLayoutElementProto_ArcAdapterOrBuilder for LayoutElementProto_ArcAdapterOrBuilder with fn as_layout_element_proto_arc_adapter_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcAdapterOrBuilder with IsLayoutElementProto_ArcAdapterOrBuilder::{
  as_layout_element_proto_arc_adapter_or_builder,
}
