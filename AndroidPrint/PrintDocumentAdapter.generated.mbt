///|
/// java: android.print.PrintDocumentAdapter
/// shell: name only
pub struct PrintDocumentAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrintDocumentAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrintDocumentAdapter with fn from_jobject(
  obj,
) {
  PrintDocumentAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrintDocumentAdapter with fn static_class_name() {
  Some(b"android/print/PrintDocumentAdapter")
}

///|
pub impl Eq for PrintDocumentAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrintDocumentAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrintDocumentAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrintDocumentAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrintDocumentAdapter with Eq::{equal, not_equal}

///|
pub extend PrintDocumentAdapter with Hash::{hash_combine, hash}

///|
pub extend PrintDocumentAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for PrintDocumentAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrintDocumentAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrintDocumentAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrintDocumentAdapter {
  fn as_print_document_adapter(Self) -> PrintDocumentAdapter
}

///|
pub impl IsPrintDocumentAdapter for PrintDocumentAdapter with fn as_print_document_adapter(
  self,
) {
  self
}

///|
pub extend PrintDocumentAdapter with IsPrintDocumentAdapter::{
  as_print_document_adapter,
}
