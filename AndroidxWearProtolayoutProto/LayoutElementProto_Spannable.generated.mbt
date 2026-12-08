///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Spannable
/// shell: name only
pub struct LayoutElementProto_Spannable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Spannable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Spannable with fn from_jobject(
  obj,
) {
  LayoutElementProto_Spannable(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Spannable with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Spannable")
}

///|
pub impl Eq for LayoutElementProto_Spannable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Spannable with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Spannable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Spannable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Spannable with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Spannable with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Spannable with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Spannable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Spannable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Spannable with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Spannable {
  fn as_layout_element_proto_spannable(Self) -> LayoutElementProto_Spannable
}

///|
pub impl IsLayoutElementProto_Spannable for LayoutElementProto_Spannable with fn as_layout_element_proto_spannable(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Spannable with IsLayoutElementProto_Spannable::{
  as_layout_element_proto_spannable,
}

///|
pub impl IsLayoutElementProto_SpannableOrBuilder for LayoutElementProto_Spannable with fn as_layout_element_proto_spannable_or_builder(
  self,
) {
  LayoutElementProto_SpannableOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Spannable with IsLayoutElementProto_SpannableOrBuilder::{
  as_layout_element_proto_spannable_or_builder,
}
