///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemeUtils>
/// java: androidx.appcompat.widget.ThemeUtils
pub struct ThemeUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ThemeUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ThemeUtils with fn from_jobject(obj) {
  ThemeUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for ThemeUtils with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ThemeUtils")
}

///|
pub impl Eq for ThemeUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ThemeUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ThemeUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThemeUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThemeUtils with Eq::{equal, not_equal}

///|
pub extend ThemeUtils with Hash::{hash_combine, hash}

///|
pub extend ThemeUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for ThemeUtils with fn to_repr(self) {
  @debug.Repr::opaque_("ThemeUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ThemeUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsThemeUtils {
  fn as_theme_utils(Self) -> ThemeUtils
}

///|
pub impl IsThemeUtils for ThemeUtils with fn as_theme_utils(self) {
  self
}

///|
pub extend ThemeUtils with IsThemeUtils::{as_theme_utils}

///|
pub impl @JavaLang.IsObject for ThemeUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ThemeUtils with @JavaLang.IsObject::{as_object}

///|
let m_theme_utils__check_app_compat_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemeUtils", b"checkAppCompatTheme", b"(Landroid/view/View;Landroid/content/Context;)V",
  true,
)

///|
/// Checks that the specific view (which should be an AppCompat widget) is using a `Context` that is an AppCompat theme or its descendant.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemeUtils#checkAppCompatTheme(android.view.View,%20android.content.Context)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidContent.IsContext] ThemeUtils::check_app_compat_theme(
  view : T0,
  context : T1,
) -> Unit {
  let args = m_theme_utils__check_app_compat_theme.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  m_theme_utils__check_app_compat_theme.invoke_static_void(args)
  m_theme_utils__check_app_compat_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_theme_utils__create_disabled_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemeUtils", b"createDisabledStateList", b"(II)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Creates a color state list from the provided colors.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemeUtils#createDisabledStateList(int,%20int)>
pub fn ThemeUtils::create_disabled_state_list(
  text_color : Int32,
  disabled_text_color : Int32,
) -> @AndroidContentRes.ColorStateList {
  let args = m_theme_utils__create_disabled_state_list.borrow_args(2)
  args.set_i32(0, text_color)
  args.set_i32(1, disabled_text_color)
  let value = m_theme_utils__create_disabled_state_list.invoke_static_obj(args)
  m_theme_utils__create_disabled_state_list.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.ColorStateList::from_jobject(obj)
  }
}

///|
let m_theme_utils__get_disabled_theme_attr_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemeUtils", b"getDisabledThemeAttrColor", b"(Landroid/content/Context;I)I",
  true,
)

///|
/// Resolves the disabled color from the provided theme attribute.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemeUtils#getDisabledThemeAttrColor(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ThemeUtils::get_disabled_theme_attr_color(
  context : T,
  attr : Int32,
) -> Int32 {
  let args = m_theme_utils__get_disabled_theme_attr_color.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, attr)
  let value = m_theme_utils__get_disabled_theme_attr_color.invoke_static_i32(
    args,
  )
  m_theme_utils__get_disabled_theme_attr_color.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_theme_utils__get_theme_attr_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemeUtils", b"getThemeAttrColor", b"(Landroid/content/Context;I)I",
  true,
)

///|
/// Resolves the color from the provided theme attribute.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemeUtils#getThemeAttrColor(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ThemeUtils::get_theme_attr_color(
  context : T,
  attr : Int32,
) -> Int32 {
  let args = m_theme_utils__get_theme_attr_color.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, attr)
  let value = m_theme_utils__get_theme_attr_color.invoke_static_i32(args)
  m_theme_utils__get_theme_attr_color.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_theme_utils__get_theme_attr_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemeUtils", b"getThemeAttrColorStateList", b"(Landroid/content/Context;I)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Resolves the color state list from the provided theme attribute.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemeUtils#getThemeAttrColorStateList(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ThemeUtils::get_theme_attr_color_state_list(
  context : T,
  attr : Int32,
) -> @AndroidContentRes.ColorStateList? {
  let args = m_theme_utils__get_theme_attr_color_state_list.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, attr)
  let value = m_theme_utils__get_theme_attr_color_state_list.invoke_static_obj(
    args,
  )
  m_theme_utils__get_theme_attr_color_state_list.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ThemeUtils::cast(obj : T) -> ThemeUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
