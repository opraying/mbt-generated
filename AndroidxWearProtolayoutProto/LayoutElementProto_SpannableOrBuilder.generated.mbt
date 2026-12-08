///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpannableOrBuilder
/// shell: name only
pub struct LayoutElementProto_SpannableOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpannableOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpannableOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpannableOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpannableOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpannableOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_SpannableOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpannableOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpannableOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpannableOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpannableOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpannableOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpannableOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpannableOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpannableOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpannableOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpannableOrBuilder {
  fn as_layout_element_proto_spannable_or_builder(Self) -> LayoutElementProto_SpannableOrBuilder
}

///|
pub impl IsLayoutElementProto_SpannableOrBuilder for LayoutElementProto_SpannableOrBuilder with fn as_layout_element_proto_spannable_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpannableOrBuilder with IsLayoutElementProto_SpannableOrBuilder::{
  as_layout_element_proto_spannable_or_builder,
}
