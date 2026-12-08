///|
/// A Drawable with a color gradient for buttons, backgrounds, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable>
/// java: android.graphics.drawable.GradientDrawable
pub struct GradientDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GradientDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GradientDrawable with fn from_jobject(obj) {
  GradientDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for GradientDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/GradientDrawable")
}

///|
pub impl Eq for GradientDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GradientDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GradientDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GradientDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GradientDrawable with Eq::{equal, not_equal}

///|
pub extend GradientDrawable with Hash::{hash_combine, hash}

///|
pub extend GradientDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for GradientDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GradientDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GradientDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsGradientDrawable {
  fn as_gradient_drawable(Self) -> GradientDrawable
}

///|
pub impl IsGradientDrawable for GradientDrawable with fn as_gradient_drawable(
  self,
) {
  self
}

///|
pub extend GradientDrawable with IsGradientDrawable::{as_gradient_drawable}

///|
pub impl IsDrawable for GradientDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend GradientDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for GradientDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GradientDrawable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#LINE>
pub const GradientDrawable_LINE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#LINEAR_GRADIENT>
pub const GradientDrawable_LINEAR_GRADIENT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#OVAL>
pub const GradientDrawable_OVAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#RADIAL_GRADIENT>
pub const GradientDrawable_RADIAL_GRADIENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#RECTANGLE>
pub const GradientDrawable_RECTANGLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#RING>
pub const GradientDrawable_RING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#SWEEP_GRADIENT>
pub const GradientDrawable_SWEEP_GRADIENT : Int32 = 2

///|
let m_gradient_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getAlpha()>
pub fn GradientDrawable::alpha(self : GradientDrawable) -> Int32 {
  let value = m_gradient_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] GradientDrawable::apply_theme(
  self : GradientDrawable,
  t : T,
) -> Unit {
  m_gradient_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_gradient_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#canApplyTheme()>
pub fn GradientDrawable::can_apply_theme(self : GradientDrawable) -> Bool {
  let value = m_gradient_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_gradient_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getChangingConfigurations()>
pub fn GradientDrawable::changing_configurations(
  self : GradientDrawable,
) -> Int32 {
  let value = m_gradient_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getColor", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Returns the color state list used to fill the shape, or `null` if the shape is filled with a gradient or has no fill color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getColor()>
pub fn GradientDrawable::color(
  self : GradientDrawable,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_gradient_drawable__color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getColorFilter()>
pub fn GradientDrawable::color_filter(
  self : GradientDrawable,
) -> @AndroidGraphics.ColorFilter? {
  let value = m_gradient_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getColors", b"()[I", false,
)

///|
/// Returns the colors used to draw the gradient, or `null` if the gradient is drawn using a single color or no colors.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getColors()>
pub fn GradientDrawable::colors(
  self : GradientDrawable,
) -> @JniRuntime.JIntArray? {
  let value = m_gradient_drawable__colors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getConstantState()>
pub fn GradientDrawable::constant_state(
  self : GradientDrawable,
) -> Drawable_ConstantState? {
  let value = m_gradient_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__corner_radii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getCornerRadii", b"()[F", false,
)

///|
/// Returns the radii for each of the 4 corners.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getCornerRadii()>
pub fn GradientDrawable::corner_radii(
  self : GradientDrawable,
) -> @JniRuntime.JFloatArray? {
  let value = m_gradient_drawable__corner_radii.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__corner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getCornerRadius", b"()F", false,
)

///|
/// Returns the radius for the corners of the gradient, that was previously set with `#setCornerRadius(float)`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getCornerRadius()>
pub fn GradientDrawable::corner_radius(self : GradientDrawable) -> Float {
  let value = m_gradient_drawable__corner_radius.invoke_f32_0(self.0)
  value
}

///|
let m_gradient_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] GradientDrawable::draw(
  self : GradientDrawable,
  canvas : T,
) -> Unit {
  m_gradient_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_gradient_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] GradientDrawable::get_outline(
  self : GradientDrawable,
  outline : T,
) -> Unit {
  m_gradient_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_gradient_drawable__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] GradientDrawable::get_padding(
  self : GradientDrawable,
  padding : T,
) -> Bool {
  let value = m_gradient_drawable__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_gradient_drawable__gradient_center_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getGradientCenterX", b"()F", false,
)

///|
/// Returns the X-position of the center of the gradient as a fraction of the width.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getGradientCenterX()>
pub fn GradientDrawable::gradient_center_x(self : GradientDrawable) -> Float {
  let value = m_gradient_drawable__gradient_center_x.invoke_f32_0(self.0)
  value
}

///|
let m_gradient_drawable__gradient_center_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getGradientCenterY", b"()F", false,
)

///|
/// Returns the Y-position of the center of this gradient as a fraction of the height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getGradientCenterY()>
pub fn GradientDrawable::gradient_center_y(self : GradientDrawable) -> Float {
  let value = m_gradient_drawable__gradient_center_y.invoke_f32_0(self.0)
  value
}

///|
let m_gradient_drawable__gradient_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getGradientRadius", b"()F", false,
)

///|
/// Returns the radius of the gradient in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getGradientRadius()>
pub fn GradientDrawable::gradient_radius(self : GradientDrawable) -> Float {
  let value = m_gradient_drawable__gradient_radius.invoke_f32_0(self.0)
  value
}

///|
let m_gradient_drawable__gradient_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getGradientType", b"()I", false,
)

///|
/// Returns the type of gradient used by this drawable, one of `#LINEAR_GRADIENT`, `#RADIAL_GRADIENT`, or `#SWEEP_GRADIENT`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getGradientType()>
pub fn GradientDrawable::gradient_type(self : GradientDrawable) -> Int32 {
  let value = m_gradient_drawable__gradient_type.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#hasFocusStateSpecified()>
pub fn GradientDrawable::has_focus_state_specified(
  self : GradientDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gradient_drawable__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GradientDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gradient_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] GradientDrawable::inflate_theme(
  self : GradientDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_gradient_drawable__inflate_theme.borrow_args(4)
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
  m_gradient_drawable__inflate_theme.invoke_void(self.0, args)
  m_gradient_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_gradient_drawable__inner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getInnerRadius", b"()I", false,
)

///|
/// Return the inner radius of the ring
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getInnerRadius()>
pub fn GradientDrawable::inner_radius(
  self : GradientDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gradient_drawable__inner_radius.invoke_i32_0(self.0)
  value
}

///|
pub fn GradientDrawable::inner_radius_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__inner_radius_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getInnerRadiusRatio", b"()F",
  false,
)

///|
/// Return the inner radius of the ring expressed as a ratio of the ring's width.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getInnerRadiusRatio()>
pub fn GradientDrawable::inner_radius_ratio(
  self : GradientDrawable,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gradient_drawable__inner_radius_ratio.invoke_f32_0(self.0)
  value
}

///|
pub fn GradientDrawable::inner_radius_ratio_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getIntrinsicHeight()>
pub fn GradientDrawable::intrinsic_height(self : GradientDrawable) -> Int32 {
  let value = m_gradient_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getIntrinsicWidth()>
pub fn GradientDrawable::intrinsic_width(self : GradientDrawable) -> Int32 {
  let value = m_gradient_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#isStateful()>
pub fn GradientDrawable::is_stateful(self : GradientDrawable) -> Bool {
  let value = m_gradient_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_gradient_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#mutate()>
pub fn GradientDrawable::mutate(self : GradientDrawable) -> Drawable? {
  let value = m_gradient_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#GradientDrawable()>
pub fn GradientDrawable::new() -> GradientDrawable {
  let made = m_gradient_drawable__new.invoke_new_0()
  match made {
    Some(obj) => GradientDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GradientDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gradient_drawable__new_orientation_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"<init>", b"(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V",
  false,
)

///|
/// Create a new gradient drawable given an orientation and an array of colors for the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation,%20int[])>
pub fn[T : IsGradientDrawable_Orientation] GradientDrawable::new_orientation_array_int(
  orientation : T,
  colors : @JniRuntime.JIntArray,
) -> GradientDrawable {
  let args = m_gradient_drawable__new_orientation_array_int.borrow_args(2)
  let held0 = orientation.as_gradient_drawable_orientation().as_jobject()
  args.set_obj(0, held0)
  let held1 = colors.as_jobject()
  args.set_obj(1, held1)
  let made = m_gradient_drawable__new_orientation_array_int.invoke_new(args)
  m_gradient_drawable__new_orientation_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GradientDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GradientDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gradient_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] GradientDrawable::on_bounds_change(
  self : GradientDrawable,
  r : T,
) -> Unit {
  m_gradient_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
}

///|
let m_gradient_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#onLevelChange(int)>
pub fn GradientDrawable::on_level_change(
  self : GradientDrawable,
  level : Int32,
) -> Bool {
  let value = m_gradient_drawable__on_level_change.invoke_bool_i32(
    self.0,
    level,
  )
  value
}

///|
let m_gradient_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#onStateChange(int[])>
pub fn GradientDrawable::on_state_change(
  self : GradientDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_gradient_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_gradient_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getOpacity()>
pub fn GradientDrawable::opacity(self : GradientDrawable) -> Int32 {
  let value = m_gradient_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getOpticalInsets()>
pub fn GradientDrawable::optical_insets(
  self : GradientDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gradient_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn GradientDrawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getOrientation", b"()Landroid/graphics/drawable/GradientDrawable$Orientation;",
  false,
)

///|
/// Returns the orientation of the gradient defined in this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getOrientation()>
pub fn GradientDrawable::orientation(
  self : GradientDrawable,
) -> GradientDrawable_Orientation? {
  let value = m_gradient_drawable__orientation.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(GradientDrawable_Orientation::from_jobject(obj))
  }
}

///|
let m_gradient_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setAlpha(int)>
pub fn GradientDrawable::set_alpha(
  self : GradientDrawable,
  alpha : Int32,
) -> Unit {
  m_gradient_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_gradient_drawable__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setColor", b"(I)V", false,
)

///|
/// Changes this drawable to use a single color instead of a gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setColor(int)>
pub fn GradientDrawable::set_color(
  self : GradientDrawable,
  argb : Int32,
) -> Unit {
  m_gradient_drawable__set_color.invoke_void_i32(self.0, argb)
}

///|
let m_gradient_drawable__set_color_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Changes this drawable to use a single color state list instead of a gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] GradientDrawable::set_color_color_state_list(
  self : GradientDrawable,
  color_state_list : T?,
) -> Unit {
  let held0 = match color_state_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_gradient_drawable__set_color_color_state_list.invoke_void_obj(self.0, held0)
}

///|
let m_gradient_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] GradientDrawable::set_color_filter(
  self : GradientDrawable,
  color_filter : T?,
) -> Unit {
  let held0 = match color_filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_gradient_drawable__set_color_filter.invoke_void_obj(self.0, held0)
}

///|
let m_gradient_drawable__set_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setColors", b"([I)V", false,
)

///|
/// Sets the colors used to draw the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setColors(int[])>
pub fn GradientDrawable::set_colors(
  self : GradientDrawable,
  colors : @JniRuntime.JIntArray?,
) -> Unit {
  let held0 = match colors {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_gradient_drawable__set_colors.invoke_void_obj(self.0, held0)
}

///|
let m_gradient_drawable__set_colors_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setColors", b"([I[F)V", false,
)

///|
/// Sets the colors and offsets used to draw the gradient.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setColors(int[],%20float[])>
pub fn GradientDrawable::set_colors_array_float(
  self : GradientDrawable,
  colors : @JniRuntime.JIntArray?,
  offsets : @JniRuntime.JFloatArray?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match colors {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let held1 = match offsets {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_gradient_drawable__set_colors_array_float.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn GradientDrawable::set_colors_array_float_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_corner_radii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setCornerRadii", b"([F)V", false,
)

///|
/// Specifies radii for each of the 4 corners.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setCornerRadii(float[])>
pub fn GradientDrawable::set_corner_radii(
  self : GradientDrawable,
  radii : @JniRuntime.JFloatArray?,
) -> Unit {
  let held0 = match radii {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_gradient_drawable__set_corner_radii.invoke_void_obj(self.0, held0)
}

///|
let m_gradient_drawable__set_corner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setCornerRadius", b"(F)V", false,
)

///|
/// Specifies the radius for the corners of the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setCornerRadius(float)>
pub fn GradientDrawable::set_corner_radius(
  self : GradientDrawable,
  radius : Float,
) -> Unit {
  m_gradient_drawable__set_corner_radius.invoke_void_f32(self.0, radius)
}

///|
let m_gradient_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setDither(boolean)>
pub fn GradientDrawable::set_dither(
  self : GradientDrawable,
  dither : Bool,
) -> Unit {
  m_gradient_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_gradient_drawable__set_gradient_center : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setGradientCenter", b"(FF)V",
  false,
)

///|
/// Sets the position of the center of the gradient as a fraction of the width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setGradientCenter(float,%20float)>
pub fn GradientDrawable::set_gradient_center(
  self : GradientDrawable,
  x : Float,
  y : Float,
) -> Unit {
  m_gradient_drawable__set_gradient_center.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_gradient_drawable__set_gradient_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setGradientRadius", b"(F)V", false,
)

///|
/// Sets the radius of the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setGradientRadius(float)>
pub fn GradientDrawable::set_gradient_radius(
  self : GradientDrawable,
  gradient_radius : Float,
) -> Unit {
  m_gradient_drawable__set_gradient_radius.invoke_void_f32(
    self.0,
    gradient_radius,
  )
}

///|
let m_gradient_drawable__set_gradient_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setGradientType", b"(I)V", false,
)

///|
/// Sets the type of gradient used by this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setGradientType(int)>
pub fn GradientDrawable::set_gradient_type(
  self : GradientDrawable,
  gradient : Int32,
) -> Unit {
  m_gradient_drawable__set_gradient_type.invoke_void_i32(self.0, gradient)
}

///|
let m_gradient_drawable__set_inner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setInnerRadius", b"(I)V", false,
)

///|
/// Configure the inner radius of the ring.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setInnerRadius(int)>
pub fn GradientDrawable::set_inner_radius(
  self : GradientDrawable,
  inner_radius : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_gradient_drawable__set_inner_radius.invoke_void_i32(self.0, inner_radius)
}

///|
pub fn GradientDrawable::set_inner_radius_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_inner_radius_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setInnerRadiusRatio", b"(F)V",
  false,
)

///|
/// Inner radius of the ring expressed as a ratio of the ring's width.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setInnerRadiusRatio(float)>
pub fn GradientDrawable::set_inner_radius_ratio(
  self : GradientDrawable,
  inner_radius_ratio : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_gradient_drawable__set_inner_radius_ratio.invoke_void_f32(
    self.0,
    inner_radius_ratio,
  )
}

///|
pub fn GradientDrawable::set_inner_radius_ratio_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setOrientation", b"(Landroid/graphics/drawable/GradientDrawable$Orientation;)V",
  false,
)

///|
/// Sets the orientation of the gradient defined in this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setOrientation(android.graphics.drawable.GradientDrawable.Orientation)>
pub fn[T : IsGradientDrawable_Orientation] GradientDrawable::set_orientation(
  self : GradientDrawable,
  orientation : T,
) -> Unit {
  m_gradient_drawable__set_orientation.invoke_void_obj(
    self.0,
    orientation.as_gradient_drawable_orientation().as_jobject(),
  )
}

///|
let m_gradient_drawable__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setPadding", b"(IIII)V", false,
)

///|
/// Configure the padding of the gradient shape
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setPadding(int,%20int,%20int,%20int)>
pub fn GradientDrawable::set_padding(
  self : GradientDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_gradient_drawable__set_padding.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
pub fn GradientDrawable::set_padding_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setShape", b"(I)V", false,
)

///|
/// Sets the type of shape used to draw the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setShape(int)>
pub fn GradientDrawable::set_shape(
  self : GradientDrawable,
  shape : Int32,
) -> Unit {
  m_gradient_drawable__set_shape.invoke_void_i32(self.0, shape)
}

///|
let m_gradient_drawable__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setSize", b"(II)V", false,
)

///|
/// Sets the size of the shape drawn by this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setSize(int,%20int)>
pub fn GradientDrawable::set_size(
  self : GradientDrawable,
  width : Int32,
  height : Int32,
) -> Unit {
  m_gradient_drawable__set_size.invoke_void_i32_i32(self.0, width, height)
}

///|
let m_gradient_drawable__set_stroke : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setStroke", b"(II)V", false,
)

///|
/// Set the stroke width and color for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setStroke(int,%20int)>
pub fn GradientDrawable::set_stroke(
  self : GradientDrawable,
  width : Int32,
  color : Int32,
) -> Unit {
  m_gradient_drawable__set_stroke.invoke_void_i32_i32(self.0, width, color)
}

///|
let m_gradient_drawable__set_stroke_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setStroke", b"(ILandroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Set the stroke width and color state list for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setStroke(int,%20android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] GradientDrawable::set_stroke_color_state_list(
  self : GradientDrawable,
  width : Int32,
  color_state_list : T,
) -> Unit {
  m_gradient_drawable__set_stroke_color_state_list.invoke_void_i32_obj(
    self.0,
    width,
    color_state_list.as_color_state_list().as_jobject(),
  )
}

///|
let m_gradient_drawable__set_stroke_color_state_list_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setStroke", b"(ILandroid/content/res/ColorStateList;FF)V",
  false,
)

///|
/// Set the stroke width and color state list for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setStroke(int,%20android.content.res.ColorStateList,%20float,%20float)>
pub fn[T : @AndroidContentRes.IsColorStateList] GradientDrawable::set_stroke_color_state_list_float_float(
  self : GradientDrawable,
  width : Int32,
  color_state_list : T,
  dash_width : Float,
  dash_gap : Float,
) -> Unit {
  let args = m_gradient_drawable__set_stroke_color_state_list_float_float.borrow_args(
    4,
  )
  args.set_i32(0, width)
  let held1 = color_state_list.as_color_state_list().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, dash_width)
  args.set_f32(3, dash_gap)
  m_gradient_drawable__set_stroke_color_state_list_float_float.invoke_void(
    self.0,
    args,
  )
  m_gradient_drawable__set_stroke_color_state_list_float_float.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_gradient_drawable__set_stroke_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setStroke", b"(IIFF)V", false,
)

///|
/// Set the stroke width and color for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setStroke(int,%20int,%20float,%20float)>
pub fn GradientDrawable::set_stroke_float_float(
  self : GradientDrawable,
  width : Int32,
  color : Int32,
  dash_width : Float,
  dash_gap : Float,
) -> Unit {
  let args = m_gradient_drawable__set_stroke_float_float.borrow_args(4)
  args.set_i32(0, width)
  args.set_i32(1, color)
  args.set_f32(2, dash_width)
  args.set_f32(3, dash_gap)
  m_gradient_drawable__set_stroke_float_float.invoke_void(self.0, args)
  m_gradient_drawable__set_stroke_float_float.release_args()
}

///|
let m_gradient_drawable__set_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setThickness", b"(I)V", false,
)

///|
/// Configure the thickness of the ring.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setThickness(int)>
pub fn GradientDrawable::set_thickness(
  self : GradientDrawable,
  thickness : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_gradient_drawable__set_thickness.invoke_void_i32(self.0, thickness)
}

///|
pub fn GradientDrawable::set_thickness_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_thickness_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setThicknessRatio", b"(F)V", false,
)

///|
/// Configure the thickness of the ring expressed as a ratio of the ring's width.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setThicknessRatio(float)>
pub fn GradientDrawable::set_thickness_ratio(
  self : GradientDrawable,
  thickness_ratio : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_gradient_drawable__set_thickness_ratio.invoke_void_f32(
    self.0,
    thickness_ratio,
  )
}

///|
pub fn GradientDrawable::set_thickness_ratio_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] GradientDrawable::set_tint_blend_mode(
  self : GradientDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_gradient_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn GradientDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] GradientDrawable::set_tint_list(
  self : GradientDrawable,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_gradient_drawable__set_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_gradient_drawable__set_use_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"setUseLevel", b"(Z)V", false,
)

///|
/// Sets whether this drawable's `level` property will be used to scale the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#setUseLevel(boolean)>
pub fn GradientDrawable::set_use_level(
  self : GradientDrawable,
  use_level : Bool,
) -> Unit {
  m_gradient_drawable__set_use_level.invoke_void_bool(self.0, use_level)
}

///|
let m_gradient_drawable__shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getShape", b"()I", false,
)

///|
/// Returns the type of shape used by this drawable, one of `#LINE`, `#OVAL`, `#RECTANGLE` or `#RING`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getShape()>
pub fn GradientDrawable::shape(self : GradientDrawable) -> Int32 {
  let value = m_gradient_drawable__shape.invoke_i32_0(self.0)
  value
}

///|
let m_gradient_drawable__thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getThickness", b"()I", false,
)

///|
/// Return the thickness of the ring
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getThickness()>
pub fn GradientDrawable::thickness(
  self : GradientDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gradient_drawable__thickness.invoke_i32_0(self.0)
  value
}

///|
pub fn GradientDrawable::thickness_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__thickness_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getThicknessRatio", b"()F", false,
)

///|
/// Return the thickness ratio of the ring expressed as a ratio of the ring's width.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getThicknessRatio()>
pub fn GradientDrawable::thickness_ratio(
  self : GradientDrawable,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gradient_drawable__thickness_ratio.invoke_f32_0(self.0)
  value
}

///|
pub fn GradientDrawable::thickness_ratio_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gradient_drawable__use_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/GradientDrawable", b"getUseLevel", b"()Z", false,
)

///|
/// Returns whether this drawable's `level` property will be used to scale the gradient.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/GradientDrawable#getUseLevel()>
pub fn GradientDrawable::use_level(self : GradientDrawable) -> Bool {
  let value = m_gradient_drawable__use_level.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GradientDrawable::cast(
  obj : T,
) -> GradientDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn GradientDrawable::set_bounds_int_int_int_int(
  self : GradientDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] GradientDrawable::set_bounds(
  self : GradientDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] GradientDrawable::copy_bounds_rect(
  self : GradientDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn GradientDrawable::copy_bounds(
  self : GradientDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn GradientDrawable::bounds(
  self : GradientDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn GradientDrawable::dirty_bounds(
  self : GradientDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn GradientDrawable::set_changing_configurations(
  self : GradientDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn GradientDrawable::set_filter_bitmap(
  self : GradientDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn GradientDrawable::is_filter_bitmap(self : GradientDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] GradientDrawable::set_callback(
  self : GradientDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn GradientDrawable::callback(
  self : GradientDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn GradientDrawable::invalidate_self(self : GradientDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] GradientDrawable::schedule_self(
  self : GradientDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] GradientDrawable::unschedule_self(
  self : GradientDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn GradientDrawable::layout_direction(self : GradientDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn GradientDrawable::set_layout_direction(
  self : GradientDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn GradientDrawable::on_layout_direction_changed(
  self : GradientDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] GradientDrawable::set_color_filter_int_mode(
  self : GradientDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn GradientDrawable::set_tint(
  self : GradientDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] GradientDrawable::set_tint_mode(
  self : GradientDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn GradientDrawable::clear_color_filter(self : GradientDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn GradientDrawable::set_hotspot(
  self : GradientDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn GradientDrawable::set_hotspot_bounds(
  self : GradientDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] GradientDrawable::get_hotspot_bounds(
  self : GradientDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn GradientDrawable::is_projected(
  self : GradientDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn GradientDrawable::set_state(
  self : GradientDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn GradientDrawable::state(
  self : GradientDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn GradientDrawable::jump_to_current_state(self : GradientDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn GradientDrawable::current(self : GradientDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn GradientDrawable::set_level(
  self : GradientDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn GradientDrawable::level(self : GradientDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn GradientDrawable::set_visible(
  self : GradientDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn GradientDrawable::is_visible(self : GradientDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn GradientDrawable::set_auto_mirrored(
  self : GradientDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn GradientDrawable::is_auto_mirrored(self : GradientDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn GradientDrawable::transparent_region(
  self : GradientDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn GradientDrawable::minimum_width(self : GradientDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn GradientDrawable::minimum_height(self : GradientDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] GradientDrawable::inflate(
  self : GradientDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
