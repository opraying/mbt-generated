///|
/// A Drawable that insets another Drawable by a specified distance or fraction of the content bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable>
/// java: android.graphics.drawable.InsetDrawable
pub struct InsetDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InsetDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InsetDrawable with fn from_jobject(obj) {
  InsetDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for InsetDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/InsetDrawable")
}

///|
pub impl Eq for InsetDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InsetDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InsetDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InsetDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InsetDrawable with Eq::{equal, not_equal}

///|
pub extend InsetDrawable with Hash::{hash_combine, hash}

///|
pub extend InsetDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for InsetDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InsetDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InsetDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsInsetDrawable {
  fn as_inset_drawable(Self) -> InsetDrawable
}

///|
pub impl IsInsetDrawable for InsetDrawable with fn as_inset_drawable(self) {
  self
}

///|
pub extend InsetDrawable with IsInsetDrawable::{as_inset_drawable}

///|
pub impl IsDrawable for InsetDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend InsetDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for InsetDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend InsetDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableWrapper for InsetDrawable with fn as_drawable_wrapper(self) {
  DrawableWrapper::from_jobject(self.0)
}

///|
pub extend InsetDrawable with IsDrawableWrapper::{as_drawable_wrapper}

///|
pub impl @JavaLang.IsObject for InsetDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InsetDrawable with @JavaLang.IsObject::{as_object}

///|
let m_inset_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] InsetDrawable::apply_theme(
  self : InsetDrawable,
  t : T,
) -> Unit {
  m_inset_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_inset_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] InsetDrawable::get_outline(
  self : InsetDrawable,
  outline : T,
) -> Unit {
  m_inset_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_inset_drawable__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] InsetDrawable::get_padding(
  self : InsetDrawable,
  padding : T,
) -> Bool {
  let value = m_inset_drawable__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_inset_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] InsetDrawable::inflate_theme(
  self : InsetDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_inset_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(3, held3)
  m_inset_drawable__inflate_theme.invoke_void(self.0, args)
  m_inset_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_inset_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#getIntrinsicHeight()>
pub fn InsetDrawable::intrinsic_height(self : InsetDrawable) -> Int32 {
  let value = m_inset_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_inset_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#getIntrinsicWidth()>
pub fn InsetDrawable::intrinsic_width(self : InsetDrawable) -> Int32 {
  let value = m_inset_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_inset_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;I)V",
  false,
)

///|
/// Creates a new inset drawable with the specified inset.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#InsetDrawable(android.graphics.drawable.Drawable,%20int)>
pub fn[T : IsDrawable] InsetDrawable::new(
  drawable : T?,
  inset : Int32,
) -> InsetDrawable {
  let args = m_inset_drawable__new.borrow_args(2)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, inset)
  let made = m_inset_drawable__new.invoke_new(args)
  m_inset_drawable__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InsetDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InsetDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inset_drawable__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;F)V",
  false,
)

///|
/// Creates a new inset drawable with the specified inset.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#InsetDrawable(android.graphics.drawable.Drawable,%20float)>
pub fn[T : IsDrawable] InsetDrawable::new_float(
  drawable : T?,
  inset : Float,
) -> InsetDrawable {
  let args = m_inset_drawable__new_float.borrow_args(2)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_f32(1, inset)
  let made = m_inset_drawable__new_float.invoke_new(args)
  m_inset_drawable__new_float.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InsetDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InsetDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inset_drawable__new_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;FFFF)V",
  false,
)

///|
/// Creates a new inset drawable with the specified insets in fraction of the view bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#InsetDrawable(android.graphics.drawable.Drawable,%20float,%20float,%20float,%20float)>
pub fn[T : IsDrawable] InsetDrawable::new_float_float_float_float(
  drawable : T?,
  inset_left_fraction : Float,
  inset_top_fraction : Float,
  inset_right_fraction : Float,
  inset_bottom_fraction : Float,
) -> InsetDrawable {
  let args = m_inset_drawable__new_float_float_float_float.borrow_args(5)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_f32(1, inset_left_fraction)
  args.set_f32(2, inset_top_fraction)
  args.set_f32(3, inset_right_fraction)
  args.set_f32(4, inset_bottom_fraction)
  let made = m_inset_drawable__new_float_float_float_float.invoke_new(args)
  m_inset_drawable__new_float_float_float_float.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InsetDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InsetDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inset_drawable__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;IIII)V",
  false,
)

///|
/// Creates a new inset drawable with the specified insets in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#InsetDrawable(android.graphics.drawable.Drawable,%20int,%20int,%20int,%20int)>
pub fn[T : IsDrawable] InsetDrawable::new_int_int_int(
  drawable : T?,
  inset_left : Int32,
  inset_top : Int32,
  inset_right : Int32,
  inset_bottom : Int32,
) -> InsetDrawable {
  let args = m_inset_drawable__new_int_int_int.borrow_args(5)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, inset_left)
  args.set_i32(2, inset_top)
  args.set_i32(3, inset_right)
  args.set_i32(4, inset_bottom)
  let made = m_inset_drawable__new_int_int_int.invoke_new(args)
  m_inset_drawable__new_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InsetDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InsetDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inset_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] InsetDrawable::on_bounds_change(
  self : InsetDrawable,
  bounds : T,
) -> Unit {
  m_inset_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_inset_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#getOpacity()>
pub fn InsetDrawable::opacity(self : InsetDrawable) -> Int32 {
  let value = m_inset_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_inset_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/InsetDrawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/InsetDrawable#getOpticalInsets()>
pub fn InsetDrawable::optical_insets(
  self : InsetDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_inset_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn InsetDrawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] InsetDrawable::cast(
  obj : T,
) -> InsetDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the wrapped drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] InsetDrawable::set_drawable(
  self : InsetDrawable,
  dr : T?,
) -> Unit {
  self.as_drawable_wrapper().set_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getDrawable()>
pub fn InsetDrawable::drawable(self : InsetDrawable) -> Drawable? {
  self.as_drawable_wrapper().drawable()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#canApplyTheme()>
pub fn InsetDrawable::can_apply_theme(self : InsetDrawable) -> Bool {
  self.as_drawable_wrapper().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] InsetDrawable::invalidate_drawable(
  self : InsetDrawable,
  who : T,
) -> Unit {
  self.as_drawable_wrapper().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] InsetDrawable::schedule_drawable(
  self : InsetDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_wrapper().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] InsetDrawable::unschedule_drawable(
  self : InsetDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_wrapper().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] InsetDrawable::draw(
  self : InsetDrawable,
  canvas : T,
) -> Unit {
  self.as_drawable_wrapper().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getChangingConfigurations()>
pub fn InsetDrawable::changing_configurations(self : InsetDrawable) -> Int32 {
  self.as_drawable_wrapper().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspot(float,%20float)>
pub fn InsetDrawable::set_hotspot(
  self : InsetDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn InsetDrawable::set_hotspot_bounds(
  self : InsetDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] InsetDrawable::get_hotspot_bounds(
  self : InsetDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_wrapper().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setVisible(boolean,%20boolean)>
pub fn InsetDrawable::set_visible(
  self : InsetDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable_wrapper().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setAlpha(int)>
pub fn InsetDrawable::set_alpha(self : InsetDrawable, alpha : Int32) -> Unit {
  self.as_drawable_wrapper().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getAlpha()>
pub fn InsetDrawable::alpha(self : InsetDrawable) -> Int32 {
  self.as_drawable_wrapper().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] InsetDrawable::set_color_filter_color_filter(
  self : InsetDrawable,
  color_filter : T?,
) -> Unit {
  self.as_drawable_wrapper().set_color_filter_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getColorFilter()>
pub fn InsetDrawable::color_filter(
  self : InsetDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable_wrapper().color_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] InsetDrawable::set_tint_list(
  self : InsetDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable_wrapper().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] InsetDrawable::set_tint_blend_mode(
  self : InsetDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_wrapper().set_tint_blend_mode(blend_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLayoutDirectionChanged(int)>
pub fn InsetDrawable::on_layout_direction_changed(
  self : InsetDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_wrapper().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#isStateful()>
pub fn InsetDrawable::is_stateful(self : InsetDrawable) -> Bool {
  self.as_drawable_wrapper().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#hasFocusStateSpecified()>
pub fn InsetDrawable::has_focus_state_specified(
  self : InsetDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable_wrapper().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onStateChange(int[])>
pub fn InsetDrawable::on_state_change(
  self : InsetDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable_wrapper().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#jumpToCurrentState()>
pub fn InsetDrawable::jump_to_current_state(self : InsetDrawable) -> Unit {
  self.as_drawable_wrapper().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLevelChange(int)>
pub fn InsetDrawable::on_level_change(
  self : InsetDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable_wrapper().on_level_change(level)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getConstantState()>
pub fn InsetDrawable::constant_state(
  self : InsetDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_wrapper().constant_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#mutate()>
pub fn InsetDrawable::mutate(self : InsetDrawable) -> Drawable {
  self.as_drawable_wrapper().mutate()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn InsetDrawable::set_bounds_int_int_int_int(
  self : InsetDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] InsetDrawable::set_bounds(
  self : InsetDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] InsetDrawable::copy_bounds_rect(
  self : InsetDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn InsetDrawable::copy_bounds(
  self : InsetDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn InsetDrawable::bounds(self : InsetDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn InsetDrawable::dirty_bounds(
  self : InsetDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn InsetDrawable::set_changing_configurations(
  self : InsetDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn InsetDrawable::set_dither(self : InsetDrawable, dither : Bool) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn InsetDrawable::set_filter_bitmap(
  self : InsetDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn InsetDrawable::is_filter_bitmap(self : InsetDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] InsetDrawable::set_callback(
  self : InsetDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn InsetDrawable::callback(self : InsetDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn InsetDrawable::invalidate_self(self : InsetDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] InsetDrawable::schedule_self(
  self : InsetDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] InsetDrawable::unschedule_self(
  self : InsetDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn InsetDrawable::layout_direction(self : InsetDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn InsetDrawable::set_layout_direction(
  self : InsetDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] InsetDrawable::set_color_filter_int_mode(
  self : InsetDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn InsetDrawable::set_tint(
  self : InsetDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] InsetDrawable::set_tint_mode(
  self : InsetDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn InsetDrawable::clear_color_filter(self : InsetDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn InsetDrawable::is_projected(
  self : InsetDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn InsetDrawable::set_state(
  self : InsetDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn InsetDrawable::state(self : InsetDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn InsetDrawable::current(self : InsetDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn InsetDrawable::set_level(self : InsetDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn InsetDrawable::level(self : InsetDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn InsetDrawable::is_visible(self : InsetDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn InsetDrawable::set_auto_mirrored(
  self : InsetDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn InsetDrawable::is_auto_mirrored(self : InsetDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn InsetDrawable::transparent_region(
  self : InsetDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn InsetDrawable::minimum_width(self : InsetDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn InsetDrawable::minimum_height(self : InsetDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] InsetDrawable::inflate(
  self : InsetDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
