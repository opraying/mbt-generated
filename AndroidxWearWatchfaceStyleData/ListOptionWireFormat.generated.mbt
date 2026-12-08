///|
/// java: androidx.wear.watchface.style.data.ListOptionWireFormat
/// shell: name only
pub struct ListOptionWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListOptionWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListOptionWireFormat with fn from_jobject(
  obj,
) {
  ListOptionWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListOptionWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/ListOptionWireFormat")
}

///|
pub impl Eq for ListOptionWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListOptionWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListOptionWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListOptionWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListOptionWireFormat with Eq::{equal, not_equal}

///|
pub extend ListOptionWireFormat with Hash::{hash_combine, hash}

///|
pub extend ListOptionWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for ListOptionWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListOptionWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListOptionWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsListOptionWireFormat {
  fn as_list_option_wire_format(Self) -> ListOptionWireFormat
}

///|
pub impl IsListOptionWireFormat for ListOptionWireFormat with fn as_list_option_wire_format(
  self,
) {
  self
}

///|
pub extend ListOptionWireFormat with IsListOptionWireFormat::{
  as_list_option_wire_format,
}

///|
pub impl IsOptionWireFormat for ListOptionWireFormat with fn as_option_wire_format(
  self,
) {
  OptionWireFormat::from_jobject(self.0)
}

///|
pub extend ListOptionWireFormat with IsOptionWireFormat::{as_option_wire_format}
