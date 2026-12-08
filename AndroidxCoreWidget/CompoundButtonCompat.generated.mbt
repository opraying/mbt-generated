///|
/// Helper for accessing `CompoundButton`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CompoundButtonCompat>
/// java: androidx.core.widget.CompoundButtonCompat
pub struct CompoundButtonCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompoundButtonCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompoundButtonCompat with fn from_jobject(
  obj,
) {
  CompoundButtonCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompoundButtonCompat with fn static_class_name() {
  Some(b"androidx/core/widget/CompoundButtonCompat")
}

///|
pub impl Eq for CompoundButtonCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CompoundButtonCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompoundButtonCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompoundButtonCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompoundButtonCompat with Eq::{equal, not_equal}

///|
pub extend CompoundButtonCompat with Hash::{hash_combine, hash}

///|
pub extend CompoundButtonCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for CompoundButtonCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CompoundButtonCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompoundButtonCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompoundButtonCompat {
  fn as_compound_button_compat(Self) -> CompoundButtonCompat
}

///|
pub impl IsCompoundButtonCompat for CompoundButtonCompat with fn as_compound_button_compat(
  self,
) {
  self
}

///|
pub extend CompoundButtonCompat with IsCompoundButtonCompat::{
  as_compound_button_compat,
}

///|
pub impl @JavaLang.IsObject for CompoundButtonCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompoundButtonCompat with @JavaLang.IsObject::{as_object}

///|
let m_compound_button_compat__get_button_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CompoundButtonCompat", b"getButtonDrawable", b"(Landroid/widget/CompoundButton;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Returns the drawable used as the compound button image
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CompoundButtonCompat#getButtonDrawable(android.widget.CompoundButton)>
pub fn[T : @AndroidWidget.IsCompoundButton] CompoundButtonCompat::get_button_drawable(
  button : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_compound_button_compat__get_button_drawable.invoke_static_obj_obj(
    button.as_compound_button().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_compound_button_compat__get_button_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CompoundButtonCompat", b"getButtonTintList", b"(Landroid/widget/CompoundButton;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Returns the tint applied to the button drawable
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CompoundButtonCompat#getButtonTintList(android.widget.CompoundButton)>
pub fn[T : @AndroidWidget.IsCompoundButton] CompoundButtonCompat::get_button_tint_list(
  button : T,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_compound_button_compat__get_button_tint_list.invoke_static_obj_obj(
    button.as_compound_button().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_compound_button_compat__get_button_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CompoundButtonCompat", b"getButtonTintMode", b"(Landroid/widget/CompoundButton;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CompoundButtonCompat#getButtonTintMode(android.widget.CompoundButton)>
pub fn[T : @AndroidWidget.IsCompoundButton] CompoundButtonCompat::get_button_tint_mode(
  button : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_compound_button_compat__get_button_tint_mode.invoke_static_obj_obj(
    button.as_compound_button().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_compound_button_compat__set_button_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CompoundButtonCompat", b"setButtonTintList", b"(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V",
  true,
)

///|
/// Applies a tint to the button drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CompoundButtonCompat#setButtonTintList(android.widget.CompoundButton,%20android.content.res.ColorStateList)>
pub fn[
  T0 : @AndroidWidget.IsCompoundButton,
  T1 : @AndroidContentRes.IsColorStateList,
] CompoundButtonCompat::set_button_tint_list(
  button : T0,
  tint : T1?,
) -> Unit {
  let args = m_compound_button_compat__set_button_tint_list.borrow_args(2)
  let held0 = button.as_compound_button().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_compound_button_compat__set_button_tint_list.invoke_static_void(args)
  m_compound_button_compat__set_button_tint_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_compound_button_compat__set_button_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/CompoundButtonCompat", b"setButtonTintMode", b"(Landroid/widget/CompoundButton;Landroid/graphics/PorterDuff$Mode;)V",
  true,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setButtonTintList(CompoundButton, ColorStateList)`} to the button drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/CompoundButtonCompat#setButtonTintMode(android.widget.CompoundButton,%20android.graphics.PorterDuff.Mode)>
pub fn[
  T0 : @AndroidWidget.IsCompoundButton,
  T1 : @AndroidGraphics.IsPorterDuff_Mode,
] CompoundButtonCompat::set_button_tint_mode(
  button : T0,
  tint_mode : T1?,
) -> Unit {
  let args = m_compound_button_compat__set_button_tint_mode.borrow_args(2)
  let held0 = button.as_compound_button().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  args.set_obj(1, held1)
  m_compound_button_compat__set_button_tint_mode.invoke_static_void(args)
  m_compound_button_compat__set_button_tint_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] CompoundButtonCompat::cast(
  obj : T,
) -> CompoundButtonCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
