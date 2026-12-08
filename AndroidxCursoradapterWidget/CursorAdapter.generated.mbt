///|
/// java: androidx.cursoradapter.widget.CursorAdapter
/// shell: name only
pub struct CursorAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorAdapter with fn from_jobject(obj) {
  CursorAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorAdapter with fn static_class_name() {
  Some(b"androidx/cursoradapter/widget/CursorAdapter")
}

///|
pub impl Eq for CursorAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorAdapter with Eq::{equal, not_equal}

///|
pub extend CursorAdapter with Hash::{hash_combine, hash}

///|
pub extend CursorAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorAdapter {
  fn as_cursor_adapter(Self) -> CursorAdapter
}

///|
pub impl IsCursorAdapter for CursorAdapter with fn as_cursor_adapter(self) {
  self
}

///|
pub extend CursorAdapter with IsCursorAdapter::{as_cursor_adapter}

///|
pub impl IsCursorFilter_CursorFilterClient for CursorAdapter with fn as_cursor_filter_cursor_filter_client(
  self,
) {
  CursorFilter_CursorFilterClient::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsCursorFilter_CursorFilterClient::{
  as_cursor_filter_cursor_filter_client,
}
