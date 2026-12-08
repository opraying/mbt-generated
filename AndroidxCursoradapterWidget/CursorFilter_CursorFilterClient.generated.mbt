///|
/// java: androidx.cursoradapter.widget.CursorFilter$CursorFilterClient
/// shell: name only
pub struct CursorFilter_CursorFilterClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorFilter_CursorFilterClient with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorFilter_CursorFilterClient with fn from_jobject(
  obj,
) {
  CursorFilter_CursorFilterClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorFilter_CursorFilterClient with fn static_class_name() {
  Some(b"androidx/cursoradapter/widget/CursorFilter$CursorFilterClient")
}

///|
pub impl Eq for CursorFilter_CursorFilterClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorFilter_CursorFilterClient with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorFilter_CursorFilterClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorFilter_CursorFilterClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorFilter_CursorFilterClient with Eq::{equal, not_equal}

///|
pub extend CursorFilter_CursorFilterClient with Hash::{hash_combine, hash}

///|
pub extend CursorFilter_CursorFilterClient with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorFilter_CursorFilterClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorFilter_CursorFilterClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorFilter_CursorFilterClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorFilter_CursorFilterClient {
  fn as_cursor_filter_cursor_filter_client(Self) -> CursorFilter_CursorFilterClient
}

///|
pub impl IsCursorFilter_CursorFilterClient for CursorFilter_CursorFilterClient with fn as_cursor_filter_cursor_filter_client(
  self,
) {
  self
}

///|
pub extend CursorFilter_CursorFilterClient with IsCursorFilter_CursorFilterClient::{
  as_cursor_filter_cursor_filter_client,
}
