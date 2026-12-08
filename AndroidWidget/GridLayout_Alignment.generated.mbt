///|
/// Alignments specify where a view should be placed within a cell group and what size it should be.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.Alignment>
/// java: android.widget.GridLayout$Alignment
pub struct GridLayout_Alignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayout_Alignment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayout_Alignment with fn from_jobject(
  obj,
) {
  GridLayout_Alignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayout_Alignment with fn static_class_name() {
  Some(b"android/widget/GridLayout$Alignment")
}

///|
pub impl Eq for GridLayout_Alignment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayout_Alignment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayout_Alignment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayout_Alignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayout_Alignment with Eq::{equal, not_equal}

///|
pub extend GridLayout_Alignment with Hash::{hash_combine, hash}

///|
pub extend GridLayout_Alignment with Show::{output, to_string}

///|
pub impl @debug.Debug for GridLayout_Alignment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GridLayout_Alignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayout_Alignment with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayout_Alignment {
  fn as_grid_layout_alignment(Self) -> GridLayout_Alignment
}

///|
pub impl IsGridLayout_Alignment for GridLayout_Alignment with fn as_grid_layout_alignment(
  self,
) {
  self
}

///|
pub extend GridLayout_Alignment with IsGridLayout_Alignment::{
  as_grid_layout_alignment,
}

///|
pub impl @JavaLang.IsObject for GridLayout_Alignment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayout_Alignment with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayout_Alignment::cast(
  obj : T,
) -> GridLayout_Alignment? {
  @JniRuntime.cast(obj.as_jobject())
}
