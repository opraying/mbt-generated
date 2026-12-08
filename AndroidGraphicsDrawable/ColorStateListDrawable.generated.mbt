///|
/// A Drawable that manages a `ColorDrawable` to make it stateful and backed by a `ColorStateList`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable>
/// java: android.graphics.drawable.ColorStateListDrawable
pub struct ColorStateListDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorStateListDrawable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorStateListDrawable with fn from_jobject(
  obj,
) {
  ColorStateListDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorStateListDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/ColorStateListDrawable")
}

///|
pub impl Eq for ColorStateListDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorStateListDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorStateListDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorStateListDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorStateListDrawable with Eq::{equal, not_equal}

///|
pub extend ColorStateListDrawable with Hash::{hash_combine, hash}

///|
pub extend ColorStateListDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorStateListDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorStateListDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorStateListDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorStateListDrawable {
  fn as_color_state_list_drawable(Self) -> ColorStateListDrawable
}

///|
pub impl IsColorStateListDrawable for ColorStateListDrawable with fn as_color_state_list_drawable(
  self,
) {
  self
}

///|
pub extend ColorStateListDrawable with IsColorStateListDrawable::{
  as_color_state_list_drawable,
}

///|
pub impl IsDrawable for ColorStateListDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend ColorStateListDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for ColorStateListDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend ColorStateListDrawable with IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @JavaLang.IsObject for ColorStateListDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorStateListDrawable with @JavaLang.IsObject::{as_object}

///|
let m_color_state_list_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getAlpha", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getAlpha()>
pub fn ColorStateListDrawable::alpha(
  self : ColorStateListDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
pub fn ColorStateListDrawable::alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ColorStateListDrawable::apply_theme(
  self : ColorStateListDrawable,
  t : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::apply_theme_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"canApplyTheme", b"()Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#canApplyTheme()>
pub fn ColorStateListDrawable::can_apply_theme(
  self : ColorStateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
pub fn ColorStateListDrawable::can_apply_theme_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getChangingConfigurations",
  b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getChangingConfigurations()>
pub fn ColorStateListDrawable::changing_configurations(
  self : ColorStateListDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__changing_configurations.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ColorStateListDrawable::changing_configurations_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__clear_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"clearAlpha", b"()V", false,
)

///|
/// Remove the alpha override, reverting to the alpha defined on each color in the `ColorStateList`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#clearAlpha()>
pub fn ColorStateListDrawable::clear_alpha(
  self : ColorStateListDrawable,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__clear_alpha.invoke_void_0(self.0)
}

///|
pub fn ColorStateListDrawable::clear_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getColorFilter()>
pub fn ColorStateListDrawable::color_filter(
  self : ColorStateListDrawable,
) -> @AndroidGraphics.ColorFilter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
pub fn ColorStateListDrawable::color_filter_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getColorStateList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Returns the ColorStateList backing this Drawable, or a new ColorStateList of the default ColorDrawable color if one hasn't been defined yet.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getColorStateList()>
pub fn ColorStateListDrawable::color_state_list(
  self : ColorStateListDrawable,
) -> @AndroidContentRes.ColorStateList raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__color_state_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.ColorStateList::from_jobject(obj)
  }
}

///|
pub fn ColorStateListDrawable::color_state_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getConstantState()>
pub fn ColorStateListDrawable::constant_state(
  self : ColorStateListDrawable,
) -> Drawable_ConstantState raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable_ConstantState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable_ConstantState::from_jobject(obj)
  }
}

///|
pub fn ColorStateListDrawable::constant_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__current : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getCurrent", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getCurrent()>
pub fn ColorStateListDrawable::current(
  self : ColorStateListDrawable,
) -> Drawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__current.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
pub fn ColorStateListDrawable::current_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ColorStateListDrawable::draw(
  self : ColorStateListDrawable,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::draw_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"hasFocusStateSpecified",
  b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#hasFocusStateSpecified()>
pub fn ColorStateListDrawable::has_focus_state_specified(
  self : ColorStateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ColorStateListDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] ColorStateListDrawable::invalidate_drawable(
  self : ColorStateListDrawable,
  who : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__invalidate_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::invalidate_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"isStateful", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#isStateful()>
pub fn ColorStateListDrawable::is_stateful(
  self : ColorStateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
pub fn ColorStateListDrawable::is_stateful_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#mutate()>
pub fn ColorStateListDrawable::mutate(
  self : ColorStateListDrawable,
) -> Drawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
pub fn ColorStateListDrawable::mutate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#ColorStateListDrawable()>
pub fn ColorStateListDrawable::new() -> ColorStateListDrawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_color_state_list_drawable__new.invoke_new_0()
  match made {
    Some(obj) => ColorStateListDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorStateListDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ColorStateListDrawable::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__new_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"<init>", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#ColorStateListDrawable(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ColorStateListDrawable::new_color_state_list(
  color_state_list : T,
) -> ColorStateListDrawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_color_state_list_drawable__new_color_state_list.invoke_new_obj(
    color_state_list.as_color_state_list().as_jobject(),
  )
  match made {
    Some(obj) => ColorStateListDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorStateListDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ColorStateListDrawable::new_color_state_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorStateListDrawable::on_bounds_change(
  self : ColorStateListDrawable,
  bounds : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::on_bounds_change_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"onStateChange", b"([I)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#onStateChange(int[])>
pub fn ColorStateListDrawable::on_state_change(
  self : ColorStateListDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
pub fn ColorStateListDrawable::on_state_change_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"getOpacity", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#getOpacity()>
pub fn ColorStateListDrawable::opacity(
  self : ColorStateListDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_color_state_list_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
pub fn ColorStateListDrawable::opacity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] ColorStateListDrawable::schedule_drawable(
  self : ColorStateListDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_color_state_list_drawable__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_color_state_list_drawable__schedule_drawable.invoke_void(self.0, args)
  m_color_state_list_drawable__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn ColorStateListDrawable::schedule_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#setAlpha(int)>
pub fn ColorStateListDrawable::set_alpha(
  self : ColorStateListDrawable,
  alpha : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
pub fn ColorStateListDrawable::set_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] ColorStateListDrawable::set_color_filter_color_filter(
  self : ColorStateListDrawable,
  color_filter : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match color_filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_color_state_list_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn ColorStateListDrawable::set_color_filter_color_filter_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__set_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"setColorStateList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Replace this Drawable's ColorStateList.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#setColorStateList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ColorStateListDrawable::set_color_state_list(
  self : ColorStateListDrawable,
  color_state_list : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__set_color_state_list.invoke_void_obj(
    self.0,
    color_state_list.as_color_state_list().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::set_color_state_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ColorStateListDrawable::set_tint_blend_mode(
  self : ColorStateListDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ColorStateListDrawable::set_tint_list(
  self : ColorStateListDrawable,
  tint : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_color_state_list_drawable__set_tint_list.invoke_void_obj(self.0, held0)
}

///|
pub fn ColorStateListDrawable::set_tint_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_state_list_drawable__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorStateListDrawable", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorStateListDrawable#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] ColorStateListDrawable::unschedule_drawable(
  self : ColorStateListDrawable,
  who : T0,
  what : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_state_list_drawable__unschedule_drawable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn ColorStateListDrawable::unschedule_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorStateListDrawable::cast(
  obj : T,
) -> ColorStateListDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn ColorStateListDrawable::set_bounds_int_int_int_int(
  self : ColorStateListDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable().set_bounds_int_int_int_int(left, top, right, bottom)
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorStateListDrawable::set_bounds(
  self : ColorStateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorStateListDrawable::copy_bounds_rect(
  self : ColorStateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn ColorStateListDrawable::copy_bounds(
  self : ColorStateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn ColorStateListDrawable::bounds(
  self : ColorStateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn ColorStateListDrawable::dirty_bounds(
  self : ColorStateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn ColorStateListDrawable::set_changing_configurations(
  self : ColorStateListDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn ColorStateListDrawable::set_dither(
  self : ColorStateListDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn ColorStateListDrawable::set_filter_bitmap(
  self : ColorStateListDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn ColorStateListDrawable::is_filter_bitmap(
  self : ColorStateListDrawable,
) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] ColorStateListDrawable::set_callback(
  self : ColorStateListDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn ColorStateListDrawable::callback(
  self : ColorStateListDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn ColorStateListDrawable::invalidate_self(
  self : ColorStateListDrawable,
) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ColorStateListDrawable::schedule_self(
  self : ColorStateListDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ColorStateListDrawable::unschedule_self(
  self : ColorStateListDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn ColorStateListDrawable::layout_direction(
  self : ColorStateListDrawable,
) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn ColorStateListDrawable::set_layout_direction(
  self : ColorStateListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn ColorStateListDrawable::on_layout_direction_changed(
  self : ColorStateListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ColorStateListDrawable::set_color_filter_int_mode(
  self : ColorStateListDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn ColorStateListDrawable::set_tint(
  self : ColorStateListDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ColorStateListDrawable::set_tint_mode(
  self : ColorStateListDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn ColorStateListDrawable::clear_color_filter(
  self : ColorStateListDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn ColorStateListDrawable::set_hotspot(
  self : ColorStateListDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn ColorStateListDrawable::set_hotspot_bounds(
  self : ColorStateListDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Populates `outRect` with the hotspot bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorStateListDrawable::get_hotspot_bounds(
  self : ColorStateListDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn ColorStateListDrawable::is_projected(
  self : ColorStateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn ColorStateListDrawable::set_state(
  self : ColorStateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn ColorStateListDrawable::state(
  self : ColorStateListDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn ColorStateListDrawable::jump_to_current_state(
  self : ColorStateListDrawable,
) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn ColorStateListDrawable::set_level(
  self : ColorStateListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn ColorStateListDrawable::level(self : ColorStateListDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn ColorStateListDrawable::set_visible(
  self : ColorStateListDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn ColorStateListDrawable::is_visible(
  self : ColorStateListDrawable,
) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn ColorStateListDrawable::set_auto_mirrored(
  self : ColorStateListDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn ColorStateListDrawable::is_auto_mirrored(
  self : ColorStateListDrawable,
) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn ColorStateListDrawable::transparent_region(
  self : ColorStateListDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn ColorStateListDrawable::on_level_change(
  self : ColorStateListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Returns the drawable's intrinsic width.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicWidth()>
pub fn ColorStateListDrawable::intrinsic_width(
  self : ColorStateListDrawable,
) -> Int32 {
  self.as_drawable().intrinsic_width()
}

///|
/// Returns the drawable's intrinsic height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicHeight()>
pub fn ColorStateListDrawable::intrinsic_height(
  self : ColorStateListDrawable,
) -> Int32 {
  self.as_drawable().intrinsic_height()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn ColorStateListDrawable::minimum_width(
  self : ColorStateListDrawable,
) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn ColorStateListDrawable::minimum_height(
  self : ColorStateListDrawable,
) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorStateListDrawable::get_padding(
  self : ColorStateListDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn ColorStateListDrawable::optical_insets(
  self : ColorStateListDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] ColorStateListDrawable::get_outline(
  self : ColorStateListDrawable,
  outline : T,
) -> Unit {
  self.as_drawable().get_outline(outline)
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] ColorStateListDrawable::inflate(
  self : ColorStateListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}

///|
/// Inflate this Drawable from an XML resource optionally styled by a theme.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] ColorStateListDrawable::inflate_theme(
  self : ColorStateListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate_theme(r, parser, attrs, theme)
}
