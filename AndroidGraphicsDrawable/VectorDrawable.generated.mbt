///|
/// This lets you create a drawable based on an XML vector graphic.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable>
/// java: android.graphics.drawable.VectorDrawable
pub struct VectorDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VectorDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VectorDrawable with fn from_jobject(obj) {
  VectorDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for VectorDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/VectorDrawable")
}

///|
pub impl Eq for VectorDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VectorDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VectorDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VectorDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VectorDrawable with Eq::{equal, not_equal}

///|
pub extend VectorDrawable with Hash::{hash_combine, hash}

///|
pub extend VectorDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for VectorDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VectorDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VectorDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsVectorDrawable {
  fn as_vector_drawable(Self) -> VectorDrawable
}

///|
pub impl IsVectorDrawable for VectorDrawable with fn as_vector_drawable(self) {
  self
}

///|
pub extend VectorDrawable with IsVectorDrawable::{as_vector_drawable}

///|
pub impl IsDrawable for VectorDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend VectorDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for VectorDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VectorDrawable with @JavaLang.IsObject::{as_object}

///|
let m_vector_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getAlpha()>
pub fn VectorDrawable::alpha(self : VectorDrawable) -> Int32 {
  let value = m_vector_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_vector_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] VectorDrawable::apply_theme(
  self : VectorDrawable,
  t : T,
) -> Unit {
  m_vector_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_vector_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#canApplyTheme()>
pub fn VectorDrawable::can_apply_theme(self : VectorDrawable) -> Bool {
  let value = m_vector_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_vector_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getChangingConfigurations()>
pub fn VectorDrawable::changing_configurations(self : VectorDrawable) -> Int32 {
  let value = m_vector_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_vector_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getColorFilter()>
pub fn VectorDrawable::color_filter(
  self : VectorDrawable,
) -> @AndroidGraphics.ColorFilter? {
  let value = m_vector_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_vector_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getConstantState()>
pub fn VectorDrawable::constant_state(
  self : VectorDrawable,
) -> Drawable_ConstantState? {
  let value = m_vector_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_vector_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] VectorDrawable::draw(
  self : VectorDrawable,
  canvas : T,
) -> Unit {
  m_vector_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_vector_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#hasFocusStateSpecified()>
pub fn VectorDrawable::has_focus_state_specified(
  self : VectorDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_vector_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn VectorDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_vector_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] VectorDrawable::inflate_theme(
  self : VectorDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_vector_drawable__inflate_theme.borrow_args(4)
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
  m_vector_drawable__inflate_theme.invoke_void(self.0, args)
  m_vector_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_vector_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getIntrinsicHeight()>
pub fn VectorDrawable::intrinsic_height(self : VectorDrawable) -> Int32 {
  let value = m_vector_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_vector_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getIntrinsicWidth()>
pub fn VectorDrawable::intrinsic_width(self : VectorDrawable) -> Int32 {
  let value = m_vector_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_vector_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"isAutoMirrored", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#isAutoMirrored()>
pub fn VectorDrawable::is_auto_mirrored(self : VectorDrawable) -> Bool {
  let value = m_vector_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_vector_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#isStateful()>
pub fn VectorDrawable::is_stateful(self : VectorDrawable) -> Bool {
  let value = m_vector_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_vector_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#mutate()>
pub fn VectorDrawable::mutate(self : VectorDrawable) -> Drawable? {
  let value = m_vector_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_vector_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#VectorDrawable()>
pub fn VectorDrawable::new() -> VectorDrawable {
  let made = m_vector_drawable__new.invoke_new_0()
  match made {
    Some(obj) => VectorDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VectorDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vector_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#onStateChange(int[])>
pub fn VectorDrawable::on_state_change(
  self : VectorDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_vector_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_vector_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getOpacity()>
pub fn VectorDrawable::opacity(self : VectorDrawable) -> Int32 {
  let value = m_vector_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_vector_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#getOpticalInsets()>
pub fn VectorDrawable::optical_insets(
  self : VectorDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_vector_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn VectorDrawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vector_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#setAlpha(int)>
pub fn VectorDrawable::set_alpha(self : VectorDrawable, alpha : Int32) -> Unit {
  m_vector_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_vector_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"setAutoMirrored", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#setAutoMirrored(boolean)>
pub fn VectorDrawable::set_auto_mirrored(
  self : VectorDrawable,
  mirrored : Bool,
) -> Unit {
  m_vector_drawable__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_vector_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] VectorDrawable::set_color_filter_color_filter(
  self : VectorDrawable,
  color_filter : T,
) -> Unit {
  m_vector_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_vector_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] VectorDrawable::set_tint_blend_mode(
  self : VectorDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_vector_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn VectorDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vector_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/VectorDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/VectorDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] VectorDrawable::set_tint_list(
  self : VectorDrawable,
  tint : T,
) -> Unit {
  m_vector_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VectorDrawable::cast(
  obj : T,
) -> VectorDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn VectorDrawable::set_bounds_int_int_int_int(
  self : VectorDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] VectorDrawable::set_bounds(
  self : VectorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VectorDrawable::copy_bounds_rect(
  self : VectorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn VectorDrawable::copy_bounds(
  self : VectorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn VectorDrawable::bounds(self : VectorDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn VectorDrawable::dirty_bounds(
  self : VectorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn VectorDrawable::set_changing_configurations(
  self : VectorDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn VectorDrawable::set_dither(self : VectorDrawable, dither : Bool) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn VectorDrawable::set_filter_bitmap(
  self : VectorDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn VectorDrawable::is_filter_bitmap(self : VectorDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] VectorDrawable::set_callback(
  self : VectorDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn VectorDrawable::callback(self : VectorDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn VectorDrawable::invalidate_self(self : VectorDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] VectorDrawable::schedule_self(
  self : VectorDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] VectorDrawable::unschedule_self(
  self : VectorDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn VectorDrawable::layout_direction(self : VectorDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn VectorDrawable::set_layout_direction(
  self : VectorDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn VectorDrawable::on_layout_direction_changed(
  self : VectorDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] VectorDrawable::set_color_filter_int_mode(
  self : VectorDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn VectorDrawable::set_tint(
  self : VectorDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] VectorDrawable::set_tint_mode(
  self : VectorDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn VectorDrawable::clear_color_filter(self : VectorDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn VectorDrawable::set_hotspot(
  self : VectorDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn VectorDrawable::set_hotspot_bounds(
  self : VectorDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] VectorDrawable::get_hotspot_bounds(
  self : VectorDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn VectorDrawable::is_projected(
  self : VectorDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn VectorDrawable::set_state(
  self : VectorDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn VectorDrawable::state(self : VectorDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn VectorDrawable::jump_to_current_state(self : VectorDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn VectorDrawable::current(self : VectorDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn VectorDrawable::set_level(self : VectorDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn VectorDrawable::level(self : VectorDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn VectorDrawable::set_visible(
  self : VectorDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn VectorDrawable::is_visible(self : VectorDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn VectorDrawable::transparent_region(
  self : VectorDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn VectorDrawable::on_level_change(
  self : VectorDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Override this in your subclass to change appearance if you vary based on the bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VectorDrawable::on_bounds_change(
  self : VectorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().on_bounds_change(bounds)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn VectorDrawable::minimum_width(self : VectorDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn VectorDrawable::minimum_height(self : VectorDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VectorDrawable::get_padding(
  self : VectorDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] VectorDrawable::get_outline(
  self : VectorDrawable,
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
] VectorDrawable::inflate(
  self : VectorDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
