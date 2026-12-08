///|
/// Helper for accessing `CheckedTextView`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CheckedTextViewCompat>
/// java: androidx.core.widget.CheckedTextViewCompat
pub struct CheckedTextViewCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CheckedTextViewCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CheckedTextViewCompat with fn from_jobject(
  obj,
) {
  CheckedTextViewCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CheckedTextViewCompat with fn static_class_name() {
  Some(b"androidx/core/widget/CheckedTextViewCompat")
}

///|
pub impl Eq for CheckedTextViewCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CheckedTextViewCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CheckedTextViewCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CheckedTextViewCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CheckedTextViewCompat with Eq::{equal, not_equal}

///|
pub extend CheckedTextViewCompat with Hash::{hash_combine, hash}

///|
pub extend CheckedTextViewCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for CheckedTextViewCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CheckedTextViewCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CheckedTextViewCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCheckedTextViewCompat {
  fn as_checked_text_view_compat(Self) -> CheckedTextViewCompat
}

///|
pub impl IsCheckedTextViewCompat for CheckedTextViewCompat with fn as_checked_text_view_compat(
  self,
) {
  self
}

///|
pub extend CheckedTextViewCompat with IsCheckedTextViewCompat::{
  as_checked_text_view_compat,
}

///|
pub impl @JavaLang.IsObject for CheckedTextViewCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CheckedTextViewCompat with @JavaLang.IsObject::{as_object}

///|
let m_checked_text_view_compat__get_check_mark_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CheckedTextViewCompat", b"getCheckMarkDrawable", b"(Landroid/widget/CheckedTextView;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Returns the drawable used as the check mark image
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CheckedTextViewCompat#getCheckMarkDrawable(android.widget.CheckedTextView)>
pub fn[T : @AndroidWidget.IsCheckedTextView] CheckedTextViewCompat::get_check_mark_drawable(
  text_view : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_checked_text_view_compat__get_check_mark_drawable.invoke_static_obj_obj(
    text_view.as_checked_text_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_checked_text_view_compat__get_check_mark_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CheckedTextViewCompat", b"getCheckMarkTintList", b"(Landroid/widget/CheckedTextView;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Returns the tint applied to the check mark drawable
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CheckedTextViewCompat#getCheckMarkTintList(android.widget.CheckedTextView)>
pub fn[T : @AndroidWidget.IsCheckedTextView] CheckedTextViewCompat::get_check_mark_tint_list(
  text_view : T,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_checked_text_view_compat__get_check_mark_tint_list.invoke_static_obj_obj(
    text_view.as_checked_text_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_checked_text_view_compat__get_check_mark_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CheckedTextViewCompat", b"getCheckMarkTintMode", b"(Landroid/widget/CheckedTextView;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CheckedTextViewCompat#getCheckMarkTintMode(android.widget.CheckedTextView)>
pub fn[T : @AndroidWidget.IsCheckedTextView] CheckedTextViewCompat::get_check_mark_tint_mode(
  text_view : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_checked_text_view_compat__get_check_mark_tint_mode.invoke_static_obj_obj(
    text_view.as_checked_text_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_checked_text_view_compat__set_check_mark_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CheckedTextViewCompat", b"setCheckMarkTintList", b"(Landroid/widget/CheckedTextView;Landroid/content/res/ColorStateList;)V",
  true,
)

///|
/// Applies a tint to the check mark drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CheckedTextViewCompat#setCheckMarkTintList(android.widget.CheckedTextView,%20android.content.res.ColorStateList)>
pub fn[
  T0 : @AndroidWidget.IsCheckedTextView,
  T1 : @AndroidContentRes.IsColorStateList,
] CheckedTextViewCompat::set_check_mark_tint_list(
  text_view : T0,
  tint : T1?,
) -> Unit {
  let args = m_checked_text_view_compat__set_check_mark_tint_list.borrow_args(2)
  let held0 = text_view.as_checked_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_checked_text_view_compat__set_check_mark_tint_list.invoke_static_void(args)
  m_checked_text_view_compat__set_check_mark_tint_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_checked_text_view_compat__set_check_mark_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CheckedTextViewCompat", b"setCheckMarkTintMode", b"(Landroid/widget/CheckedTextView;Landroid/graphics/PorterDuff$Mode;)V",
  true,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setCheckMarkTintList(CheckedTextView, ColorStateList)`} to the check mark drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CheckedTextViewCompat#setCheckMarkTintMode(android.widget.CheckedTextView,%20android.graphics.PorterDuff.Mode)>
pub fn[
  T0 : @AndroidWidget.IsCheckedTextView,
  T1 : @AndroidGraphics.IsPorterDuff_Mode,
] CheckedTextViewCompat::set_check_mark_tint_mode(
  text_view : T0,
  tint_mode : T1?,
) -> Unit {
  let args = m_checked_text_view_compat__set_check_mark_tint_mode.borrow_args(2)
  let held0 = text_view.as_checked_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  args.set_obj(1, held1)
  m_checked_text_view_compat__set_check_mark_tint_mode.invoke_static_void(args)
  m_checked_text_view_compat__set_check_mark_tint_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] CheckedTextViewCompat::cast(
  obj : T,
) -> CheckedTextViewCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
