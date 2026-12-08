///|
/// Drawable that shows a ripple effect in response to state changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable>
/// java: android.graphics.drawable.RippleDrawable
pub struct RippleDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RippleDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RippleDrawable with fn from_jobject(obj) {
  RippleDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for RippleDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/RippleDrawable")
}

///|
pub impl Eq for RippleDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RippleDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RippleDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RippleDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RippleDrawable with Eq::{equal, not_equal}

///|
pub extend RippleDrawable with Hash::{hash_combine, hash}

///|
pub extend RippleDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for RippleDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RippleDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RippleDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsRippleDrawable {
  fn as_ripple_drawable(Self) -> RippleDrawable
}

///|
pub impl IsRippleDrawable for RippleDrawable with fn as_ripple_drawable(self) {
  self
}

///|
pub extend RippleDrawable with IsRippleDrawable::{as_ripple_drawable}

///|
pub impl IsDrawable for RippleDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend RippleDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for RippleDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend RippleDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsLayerDrawable for RippleDrawable with fn as_layer_drawable(self) {
  LayerDrawable::from_jobject(self.0)
}

///|
pub extend RippleDrawable with IsLayerDrawable::{as_layer_drawable}

///|
pub impl @JavaLang.IsObject for RippleDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RippleDrawable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#RADIUS_AUTO>
pub const RippleDrawable_RADIUS_AUTO : Int32 = -1

///|
let m_ripple_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] RippleDrawable::apply_theme(
  self : RippleDrawable,
  t : T,
) -> Unit {
  m_ripple_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_ripple_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#canApplyTheme()>
pub fn RippleDrawable::can_apply_theme(self : RippleDrawable) -> Bool {
  let value = m_ripple_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_ripple_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getConstantState()>
pub fn RippleDrawable::constant_state(
  self : RippleDrawable,
) -> Drawable_ConstantState? {
  let value = m_ripple_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_ripple_drawable__dirty_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getDirtyBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getDirtyBounds()>
pub fn RippleDrawable::dirty_bounds(
  self : RippleDrawable,
) -> @AndroidGraphics.Rect? {
  let value = m_ripple_drawable__dirty_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_ripple_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Optimized for drawing ripples with a mask layer and optional content.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RippleDrawable::draw(
  self : RippleDrawable,
  canvas : T,
) -> Unit {
  m_ripple_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_ripple_drawable__effect_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getEffectColor", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getEffectColor()>
pub fn RippleDrawable::effect_color(
  self : RippleDrawable,
) -> @AndroidContentRes.ColorStateList raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_ripple_drawable__effect_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.ColorStateList::from_jobject(obj)
  }
}

///|
pub fn RippleDrawable::effect_color_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ripple_drawable__get_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getHotspotBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RippleDrawable::get_hotspot_bounds(
  self : RippleDrawable,
  out_rect : T,
) -> Unit {
  m_ripple_drawable__get_hotspot_bounds.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_ripple_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Populates outline with the first available layer outline, excluding the mask layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] RippleDrawable::get_outline(
  self : RippleDrawable,
  outline : T,
) -> Unit {
  m_ripple_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_ripple_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#hasFocusStateSpecified()>
pub fn RippleDrawable::has_focus_state_specified(
  self : RippleDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_ripple_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn RippleDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ripple_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] RippleDrawable::inflate_theme(
  self : RippleDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_ripple_drawable__inflate_theme.borrow_args(4)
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
  m_ripple_drawable__inflate_theme.invoke_void(self.0, args)
  m_ripple_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_ripple_drawable__invalidate_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"invalidateSelf", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#invalidateSelf()>
pub fn RippleDrawable::invalidate_self(self : RippleDrawable) -> Unit {
  m_ripple_drawable__invalidate_self.invoke_void_0(self.0)
}

///|
let m_ripple_drawable__is_projected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"isProjected", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#isProjected()>
pub fn RippleDrawable::is_projected(
  self : RippleDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ripple_drawable__is_projected.invoke_bool_0(self.0)
  value
}

///|
pub fn RippleDrawable::is_projected_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ripple_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#isStateful()>
pub fn RippleDrawable::is_stateful(self : RippleDrawable) -> Bool {
  let value = m_ripple_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_ripple_drawable__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"jumpToCurrentState", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#jumpToCurrentState()>
pub fn RippleDrawable::jump_to_current_state(self : RippleDrawable) -> Unit {
  m_ripple_drawable__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_ripple_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#mutate()>
pub fn RippleDrawable::mutate(self : RippleDrawable) -> Drawable? {
  let value = m_ripple_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_ripple_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"<init>", b"(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Creates a new ripple drawable with the specified ripple color and optional content and mask drawables.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#RippleDrawable(android.content.res.ColorStateList,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidContentRes.IsColorStateList,
  T1 : IsDrawable,
  T2 : IsDrawable,
] RippleDrawable::new(
  color : T0,
  content : T1?,
  mask : T2?,
) -> RippleDrawable {
  let args = m_ripple_drawable__new.borrow_args(3)
  let held0 = color.as_color_state_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match content {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match mask {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_ripple_drawable__new.invoke_new(args)
  m_ripple_drawable__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => RippleDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RippleDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ripple_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RippleDrawable::on_bounds_change(
  self : RippleDrawable,
  bounds : T,
) -> Unit {
  m_ripple_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_ripple_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#onStateChange(int[])>
pub fn RippleDrawable::on_state_change(
  self : RippleDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_ripple_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_ripple_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getOpacity()>
pub fn RippleDrawable::opacity(self : RippleDrawable) -> Int32 {
  let value = m_ripple_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_ripple_drawable__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"getRadius", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#getRadius()>
pub fn RippleDrawable::radius(self : RippleDrawable) -> Int32 {
  let value = m_ripple_drawable__radius.invoke_i32_0(self.0)
  value
}

///|
let m_ripple_drawable__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the ripple color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RippleDrawable::set_color(
  self : RippleDrawable,
  color : T,
) -> Unit {
  m_ripple_drawable__set_color.invoke_void_obj(
    self.0,
    color.as_color_state_list().as_jobject(),
  )
}

///|
let m_ripple_drawable__set_drawable_by_layer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setDrawableByLayerId", b"(ILandroid/graphics/drawable/Drawable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setDrawableByLayerId(int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] RippleDrawable::set_drawable_by_layer_id(
  self : RippleDrawable,
  id : Int32,
  drawable : T,
) -> Bool {
  let args = m_ripple_drawable__set_drawable_by_layer_id.borrow_args(2)
  args.set_i32(0, id)
  let held1 = drawable.as_drawable().as_jobject()
  args.set_obj(1, held1)
  let value = m_ripple_drawable__set_drawable_by_layer_id.invoke_bool(
    self.0,
    args,
  )
  m_ripple_drawable__set_drawable_by_layer_id.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_ripple_drawable__set_effect_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setEffectColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the ripple effect color.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setEffectColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RippleDrawable::set_effect_color(
  self : RippleDrawable,
  color : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_ripple_drawable__set_effect_color.invoke_void_obj(
    self.0,
    color.as_color_state_list().as_jobject(),
  )
}

///|
pub fn RippleDrawable::set_effect_color_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ripple_drawable__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setHotspot", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setHotspot(float,%20float)>
pub fn RippleDrawable::set_hotspot(
  self : RippleDrawable,
  x : Float,
  y : Float,
) -> Unit {
  m_ripple_drawable__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_ripple_drawable__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setHotspotBounds", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn RippleDrawable::set_hotspot_bounds(
  self : RippleDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_ripple_drawable__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_ripple_drawable__set_padding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setPaddingMode", b"(I)V", false,
)

///|
/// Specifies how layer padding should affect the bounds of subsequent layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setPaddingMode(int)>
pub fn RippleDrawable::set_padding_mode(
  self : RippleDrawable,
  mode : Int32,
) -> Unit {
  m_ripple_drawable__set_padding_mode.invoke_void_i32(self.0, mode)
}

///|
let m_ripple_drawable__set_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setRadius", b"(I)V", false,
)

///|
/// Sets the radius in pixels of the fully expanded ripple.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setRadius(int)>
pub fn RippleDrawable::set_radius(
  self : RippleDrawable,
  radius : Int32,
) -> Unit {
  m_ripple_drawable__set_radius.invoke_void_i32(self.0, radius)
}

///|
let m_ripple_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RippleDrawable", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RippleDrawable#setVisible(boolean,%20boolean)>
pub fn RippleDrawable::set_visible(
  self : RippleDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_ripple_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_ripple_drawable__set_visible.invoke_bool(self.0, args)
  m_ripple_drawable__set_visible.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RippleDrawable::cast(
  obj : T,
) -> RippleDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Adds a new layer containing the specified `drawable` to the end of the layer list and returns its index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#addLayer(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] RippleDrawable::add_layer(
  self : RippleDrawable,
  dr : T,
) -> Int32 {
  self.as_layer_drawable().add_layer(dr)
}

///|
/// Looks for a layer with the given ID and returns its `Drawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#findDrawableByLayerId(int)>
pub fn RippleDrawable::find_drawable_by_layer_id(
  self : RippleDrawable,
  id : Int32,
) -> Drawable? {
  self.as_layer_drawable().find_drawable_by_layer_id(id)
}

///|
/// Sets the ID of a layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setId(int,%20int)>
pub fn RippleDrawable::set_id(
  self : RippleDrawable,
  index : Int32,
  id : Int32,
) -> Unit {
  self.as_layer_drawable().set_id(index, id)
}

///|
/// Returns the ID of the specified layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getId(int)>
pub fn RippleDrawable::get_id(self : RippleDrawable, index : Int32) -> Int32 {
  self.as_layer_drawable().get_id(index)
}

///|
/// Returns the number of layers contained within this layer drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getNumberOfLayers()>
pub fn RippleDrawable::number_of_layers(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().number_of_layers()
}

///|
/// Returns the layer with the specified `id`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#findIndexByLayerId(int)>
pub fn RippleDrawable::find_index_by_layer_id(
  self : RippleDrawable,
  id : Int32,
) -> Int32 {
  self.as_layer_drawable().find_index_by_layer_id(id)
}

///|
/// Sets the drawable for the layer at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] RippleDrawable::set_drawable(
  self : RippleDrawable,
  index : Int32,
  drawable : T,
) -> Unit {
  self.as_layer_drawable().set_drawable(index, drawable)
}

///|
/// Returns the drawable for the layer at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getDrawable(int)>
pub fn RippleDrawable::get_drawable(
  self : RippleDrawable,
  index : Int32,
) -> Drawable? {
  self.as_layer_drawable().get_drawable(index)
}

///|
/// Sets an explicit size for the specified layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerSize(int,%20int,%20int)>
pub fn RippleDrawable::set_layer_size(
  self : RippleDrawable,
  index : Int32,
  w : Int32,
  h : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_size(index, w, h)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerWidth(int,%20int)>
pub fn RippleDrawable::set_layer_width(
  self : RippleDrawable,
  index : Int32,
  w : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_width(index, w)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerWidth(int)>
pub fn RippleDrawable::get_layer_width(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_width(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerHeight(int,%20int)>
pub fn RippleDrawable::set_layer_height(
  self : RippleDrawable,
  index : Int32,
  h : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_height(index, h)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerHeight(int)>
pub fn RippleDrawable::get_layer_height(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_height(index)
}

///|
/// Sets the gravity used to position or stretch the specified layer within its container.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerGravity(int,%20int)>
pub fn RippleDrawable::set_layer_gravity(
  self : RippleDrawable,
  index : Int32,
  gravity : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_gravity(index, gravity)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerGravity(int)>
pub fn RippleDrawable::get_layer_gravity(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_gravity(index)
}

///|
/// Specifies the insets in pixels for the drawable at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInset(int,%20int,%20int,%20int,%20int)>
pub fn RippleDrawable::set_layer_inset(
  self : RippleDrawable,
  index : Int32,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset(index, l, t, r, b)
}

///|
/// Specifies the relative insets in pixels for the drawable at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetRelative(int,%20int,%20int,%20int,%20int)>
pub fn RippleDrawable::set_layer_inset_relative(
  self : RippleDrawable,
  index : Int32,
  s : Int32,
  t : Int32,
  e : Int32,
  b : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_relative(index, s, t, e, b)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetLeft(int,%20int)>
pub fn RippleDrawable::set_layer_inset_left(
  self : RippleDrawable,
  index : Int32,
  l : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_left(index, l)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetLeft(int)>
pub fn RippleDrawable::get_layer_inset_left(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_left(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetRight(int,%20int)>
pub fn RippleDrawable::set_layer_inset_right(
  self : RippleDrawable,
  index : Int32,
  r : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_right(index, r)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetRight(int)>
pub fn RippleDrawable::get_layer_inset_right(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_right(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetTop(int,%20int)>
pub fn RippleDrawable::set_layer_inset_top(
  self : RippleDrawable,
  index : Int32,
  t : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_top(index, t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetTop(int)>
pub fn RippleDrawable::get_layer_inset_top(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_top(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetBottom(int,%20int)>
pub fn RippleDrawable::set_layer_inset_bottom(
  self : RippleDrawable,
  index : Int32,
  b : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_bottom(index, b)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetBottom(int)>
pub fn RippleDrawable::get_layer_inset_bottom(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_bottom(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetStart(int,%20int)>
pub fn RippleDrawable::set_layer_inset_start(
  self : RippleDrawable,
  index : Int32,
  s : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_start(index, s)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetStart(int)>
pub fn RippleDrawable::get_layer_inset_start(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_start(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetEnd(int,%20int)>
pub fn RippleDrawable::set_layer_inset_end(
  self : RippleDrawable,
  index : Int32,
  e : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_end(index, e)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetEnd(int)>
pub fn RippleDrawable::get_layer_inset_end(
  self : RippleDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_end(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getPaddingMode()>
pub fn RippleDrawable::padding_mode(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().padding_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] RippleDrawable::invalidate_drawable(
  self : RippleDrawable,
  who : T,
) -> Unit {
  self.as_layer_drawable().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] RippleDrawable::schedule_drawable(
  self : RippleDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_layer_drawable().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] RippleDrawable::unschedule_drawable(
  self : RippleDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_layer_drawable().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getChangingConfigurations()>
pub fn RippleDrawable::changing_configurations(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RippleDrawable::get_padding(
  self : RippleDrawable,
  padding : T,
) -> Bool {
  self.as_layer_drawable().get_padding(padding)
}

///|
/// Sets the absolute padding.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPadding(int,%20int,%20int,%20int)>
pub fn RippleDrawable::set_padding(
  self : RippleDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_layer_drawable().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn RippleDrawable::set_padding_relative(
  self : RippleDrawable,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_layer_drawable().set_padding_relative(start, top, end, bottom)
}

///|
/// Returns the left padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLeftPadding()>
pub fn RippleDrawable::left_padding(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().left_padding()
}

///|
/// Returns the right padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getRightPadding()>
pub fn RippleDrawable::right_padding(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().right_padding()
}

///|
/// Returns the start padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getStartPadding()>
pub fn RippleDrawable::start_padding(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().start_padding()
}

///|
/// Returns the end padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getEndPadding()>
pub fn RippleDrawable::end_padding(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().end_padding()
}

///|
/// Returns the top padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getTopPadding()>
pub fn RippleDrawable::top_padding(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().top_padding()
}

///|
/// Returns the bottom padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getBottomPadding()>
pub fn RippleDrawable::bottom_padding(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().bottom_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDither(boolean)>
pub fn RippleDrawable::set_dither(self : RippleDrawable, dither : Bool) -> Unit {
  self.as_layer_drawable().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setAlpha(int)>
pub fn RippleDrawable::set_alpha(self : RippleDrawable, alpha : Int32) -> Unit {
  self.as_layer_drawable().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getAlpha()>
pub fn RippleDrawable::alpha(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] RippleDrawable::set_color_filter(
  self : RippleDrawable,
  color_filter : T,
) -> Unit {
  self.as_layer_drawable().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RippleDrawable::set_tint_list(
  self : RippleDrawable,
  tint : T,
) -> Unit {
  self.as_layer_drawable().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] RippleDrawable::set_tint_blend_mode(
  self : RippleDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_layer_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Sets the opacity of this drawable directly instead of collecting the states from the layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setOpacity(int)>
pub fn RippleDrawable::set_opacity(
  self : RippleDrawable,
  opacity : Int32,
) -> Unit {
  self.as_layer_drawable().set_opacity(opacity)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setAutoMirrored(boolean)>
pub fn RippleDrawable::set_auto_mirrored(
  self : RippleDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_layer_drawable().set_auto_mirrored(mirrored)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isAutoMirrored()>
pub fn RippleDrawable::is_auto_mirrored(self : RippleDrawable) -> Bool {
  self.as_layer_drawable().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onLevelChange(int)>
pub fn RippleDrawable::on_level_change(
  self : RippleDrawable,
  level : Int32,
) -> Bool {
  self.as_layer_drawable().on_level_change(level)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getIntrinsicWidth()>
pub fn RippleDrawable::intrinsic_width(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getIntrinsicHeight()>
pub fn RippleDrawable::intrinsic_height(self : RippleDrawable) -> Int32 {
  self.as_layer_drawable().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onLayoutDirectionChanged(int)>
pub fn RippleDrawable::on_layout_direction_changed(
  self : RippleDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_layer_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn RippleDrawable::set_bounds_int_int_int_int(
  self : RippleDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] RippleDrawable::set_bounds(
  self : RippleDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RippleDrawable::copy_bounds_rect(
  self : RippleDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn RippleDrawable::copy_bounds(
  self : RippleDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn RippleDrawable::bounds(self : RippleDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn RippleDrawable::set_changing_configurations(
  self : RippleDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn RippleDrawable::set_filter_bitmap(
  self : RippleDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn RippleDrawable::is_filter_bitmap(self : RippleDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] RippleDrawable::set_callback(
  self : RippleDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn RippleDrawable::callback(self : RippleDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] RippleDrawable::schedule_self(
  self : RippleDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RippleDrawable::unschedule_self(
  self : RippleDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn RippleDrawable::layout_direction(self : RippleDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn RippleDrawable::set_layout_direction(
  self : RippleDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RippleDrawable::set_color_filter_int_mode(
  self : RippleDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn RippleDrawable::set_tint(
  self : RippleDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RippleDrawable::set_tint_mode(
  self : RippleDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn RippleDrawable::color_filter(
  self : RippleDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn RippleDrawable::clear_color_filter(self : RippleDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn RippleDrawable::set_state(
  self : RippleDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn RippleDrawable::state(self : RippleDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn RippleDrawable::current(self : RippleDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn RippleDrawable::set_level(self : RippleDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn RippleDrawable::level(self : RippleDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn RippleDrawable::is_visible(self : RippleDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn RippleDrawable::transparent_region(
  self : RippleDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn RippleDrawable::minimum_width(self : RippleDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn RippleDrawable::minimum_height(self : RippleDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn RippleDrawable::optical_insets(
  self : RippleDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] RippleDrawable::inflate(
  self : RippleDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
