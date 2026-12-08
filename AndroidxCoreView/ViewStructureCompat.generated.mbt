///|
/// Helper for accessing features in `ViewStructure`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat>
/// java: androidx.core.view.ViewStructureCompat
pub struct ViewStructureCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewStructureCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewStructureCompat with fn from_jobject(
  obj,
) {
  ViewStructureCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewStructureCompat with fn static_class_name() {
  Some(b"androidx/core/view/ViewStructureCompat")
}

///|
pub impl Eq for ViewStructureCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewStructureCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewStructureCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewStructureCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewStructureCompat with Eq::{equal, not_equal}

///|
pub extend ViewStructureCompat with Hash::{hash_combine, hash}

///|
pub extend ViewStructureCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewStructureCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewStructureCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewStructureCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewStructureCompat {
  fn as_view_structure_compat(Self) -> ViewStructureCompat
}

///|
pub impl IsViewStructureCompat for ViewStructureCompat with fn as_view_structure_compat(
  self,
) {
  self
}

///|
pub extend ViewStructureCompat with IsViewStructureCompat::{
  as_view_structure_compat,
}

///|
pub impl @JavaLang.IsObject for ViewStructureCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewStructureCompat with @JavaLang.IsObject::{as_object}

///|
let m_view_structure_compat__set_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewStructureCompat", b"setClassName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Set the class name of the view, as per `android.view.View#getAccessibilityClassName View.getAccessibilityClassName()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat#setClassName(java.lang.String)>
pub fn ViewStructureCompat::set_class_name(
  self : ViewStructureCompat,
  string : String,
) -> Unit {
  let args = m_view_structure_compat__set_class_name.borrow_args(1)
  args.set_string(0, string)
  m_view_structure_compat__set_class_name.invoke_void(self.0, args)
  args.drop_locals()
  m_view_structure_compat__set_class_name.release_args()
}

///|
let m_view_structure_compat__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewStructureCompat", b"setContentDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the content description of the view, as per `android.view.View#getContentDescription View.getContentDescription()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewStructureCompat::set_content_description(
  self : ViewStructureCompat,
  char_sequence : T,
) -> Unit {
  m_view_structure_compat__set_content_description.invoke_void_obj(
    self.0,
    char_sequence.to_char_sequence(),
  )
}

///|
let m_view_structure_compat__set_dimens : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewStructureCompat", b"setDimens", b"(IIIIII)V", false,
)

///|
/// Set the basic dimensions of this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat#setDimens(int,%20int,%20int,%20int,%20int,%20int)>
pub fn ViewStructureCompat::set_dimens(
  self : ViewStructureCompat,
  left : Int32,
  top : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  let args = m_view_structure_compat__set_dimens.borrow_args(6)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, scroll_x)
  args.set_i32(3, scroll_y)
  args.set_i32(4, width)
  args.set_i32(5, height)
  m_view_structure_compat__set_dimens.invoke_void(self.0, args)
  m_view_structure_compat__set_dimens.release_args()
}

///|
let m_view_structure_compat__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewStructureCompat", b"setText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the text that is associated with this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewStructureCompat::set_text(
  self : ViewStructureCompat,
  char_sequence : T,
) -> Unit {
  m_view_structure_compat__set_text.invoke_void_obj(
    self.0,
    char_sequence.to_char_sequence(),
  )
}

///|
let m_view_structure_compat__to_view_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewStructureCompat", b"toViewStructure", b"()Landroid/view/ViewStructure;",
  false,
)

///|
/// Provides the `ViewStructure` represented by this object.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat#toViewStructure()>
pub fn ViewStructureCompat::to_view_structure(
  self : ViewStructureCompat,
) -> @AndroidView.ViewStructure {
  let value = m_view_structure_compat__to_view_structure.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.ViewStructure::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.ViewStructure::from_jobject(obj)
  }
}

///|
let m_view_structure_compat__to_view_structure_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewStructureCompat", b"toViewStructureCompat", b"(Landroid/view/ViewStructure;)Landroidx/core/view/ViewStructureCompat;",
  true,
)

///|
/// Provides a backward-compatible wrapper for `ViewStructure`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewStructureCompat#toViewStructureCompat(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] ViewStructureCompat::to_view_structure_compat(
  content_capture_session : T,
) -> ViewStructureCompat {
  let value = m_view_structure_compat__to_view_structure_compat.invoke_static_obj_obj(
    content_capture_session.as_view_structure().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewStructureCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewStructureCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewStructureCompat::cast(
  obj : T,
) -> ViewStructureCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
