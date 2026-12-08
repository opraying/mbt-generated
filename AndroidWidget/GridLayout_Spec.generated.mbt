///|
/// A Spec defines the horizontal or vertical characteristics of a group of cells.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.Spec>
/// java: android.widget.GridLayout$Spec
pub struct GridLayout_Spec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayout_Spec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayout_Spec with fn from_jobject(obj) {
  GridLayout_Spec(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayout_Spec with fn static_class_name() {
  Some(b"android/widget/GridLayout$Spec")
}

///|
pub impl Eq for GridLayout_Spec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayout_Spec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayout_Spec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayout_Spec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayout_Spec with Eq::{equal, not_equal}

///|
pub extend GridLayout_Spec with Hash::{hash_combine, hash}

///|
pub extend GridLayout_Spec with Show::{output, to_string}

///|
pub impl @debug.Debug for GridLayout_Spec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GridLayout_Spec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayout_Spec with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayout_Spec {
  fn as_grid_layout_spec(Self) -> GridLayout_Spec
}

///|
pub impl IsGridLayout_Spec for GridLayout_Spec with fn as_grid_layout_spec(self) {
  self
}

///|
pub extend GridLayout_Spec with IsGridLayout_Spec::{as_grid_layout_spec}

///|
pub impl @JavaLang.IsObject for GridLayout_Spec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayout_Spec with @JavaLang.IsObject::{as_object}

///|
let m_grid_layout_spec__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$Spec", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if the `class`, `alignment` and `span` properties of this Spec and the supplied parameter are pairwise equal, `false` otherwise.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.Spec#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GridLayout_Spec::equals(
  self : GridLayout_Spec,
  that : T?,
) -> Bool {
  let held0 = match that {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_grid_layout_spec__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_grid_layout_spec__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$Spec", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.Spec#hashCode()>
pub fn GridLayout_Spec::hash_code(self : GridLayout_Spec) -> Int32 {
  let value = m_grid_layout_spec__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayout_Spec::cast(
  obj : T,
) -> GridLayout_Spec? {
  @JniRuntime.cast(obj.as_jobject())
}
