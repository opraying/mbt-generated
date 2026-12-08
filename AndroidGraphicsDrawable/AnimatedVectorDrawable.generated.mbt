///|
/// This class animates properties of a `android.graphics.drawable.VectorDrawable` with animations defined using `android.animation.ObjectAnimator` or `android.animation.AnimatorSet`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable>
/// java: android.graphics.drawable.AnimatedVectorDrawable
pub struct AnimatedVectorDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatedVectorDrawable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatedVectorDrawable with fn from_jobject(
  obj,
) {
  AnimatedVectorDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatedVectorDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/AnimatedVectorDrawable")
}

///|
pub impl Eq for AnimatedVectorDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatedVectorDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatedVectorDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatedVectorDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatedVectorDrawable with Eq::{equal, not_equal}

///|
pub extend AnimatedVectorDrawable with Hash::{hash_combine, hash}

///|
pub extend AnimatedVectorDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatedVectorDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimatedVectorDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimatedVectorDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatedVectorDrawable {
  fn as_animated_vector_drawable(Self) -> AnimatedVectorDrawable
}

///|
pub impl IsAnimatedVectorDrawable for AnimatedVectorDrawable with fn as_animated_vector_drawable(
  self,
) {
  self
}

///|
pub extend AnimatedVectorDrawable with IsAnimatedVectorDrawable::{
  as_animated_vector_drawable,
}

///|
pub impl IsAnimatable for AnimatedVectorDrawable with fn as_animatable(self) {
  Animatable::from_jobject(self.0)
}

///|
pub extend AnimatedVectorDrawable with IsAnimatable::{as_animatable}

///|
pub impl IsAnimatable2 for AnimatedVectorDrawable with fn as_animatable2(self) {
  Animatable2::from_jobject(self.0)
}

///|
pub extend AnimatedVectorDrawable with IsAnimatable2::{as_animatable2}

///|
pub impl IsDrawable for AnimatedVectorDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend AnimatedVectorDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for AnimatedVectorDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatedVectorDrawable with @JavaLang.IsObject::{as_object}

///|
let m_animated_vector_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getAlpha", b"()I", false,
)

///|
/// For API 25 and later, AnimatedVectorDrawable runs on RenderThread.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getAlpha()>
pub fn AnimatedVectorDrawable::alpha(self : AnimatedVectorDrawable) -> Int32 {
  let value = m_animated_vector_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_animated_vector_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AnimatedVectorDrawable::apply_theme(
  self : AnimatedVectorDrawable,
  t : T,
) -> Unit {
  m_animated_vector_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"canApplyTheme", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#canApplyTheme()>
pub fn AnimatedVectorDrawable::can_apply_theme(
  self : AnimatedVectorDrawable,
) -> Bool {
  let value = m_animated_vector_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_animated_vector_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getChangingConfigurations",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getChangingConfigurations()>
pub fn AnimatedVectorDrawable::changing_configurations(
  self : AnimatedVectorDrawable,
) -> Int32 {
  let value = m_animated_vector_drawable__changing_configurations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_animated_vector_drawable__clear_animation_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"clearAnimationCallbacks",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#clearAnimationCallbacks()>
pub fn AnimatedVectorDrawable::clear_animation_callbacks(
  self : AnimatedVectorDrawable,
) -> Unit {
  m_animated_vector_drawable__clear_animation_callbacks.invoke_void_0(self.0)
}

///|
let m_animated_vector_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getColorFilter()>
pub fn AnimatedVectorDrawable::color_filter(
  self : AnimatedVectorDrawable,
) -> @AndroidGraphics.ColorFilter? {
  let value = m_animated_vector_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_animated_vector_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getConstantState()>
pub fn AnimatedVectorDrawable::constant_state(
  self : AnimatedVectorDrawable,
) -> Drawable_ConstantState? {
  let value = m_animated_vector_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_animated_vector_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Draws the AnimatedVectorDrawable into the given canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AnimatedVectorDrawable::draw(
  self : AnimatedVectorDrawable,
  canvas : T,
) -> Unit {
  m_animated_vector_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] AnimatedVectorDrawable::get_outline(
  self : AnimatedVectorDrawable,
  outline : T,
) -> Unit {
  m_animated_vector_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] AnimatedVectorDrawable::inflate_theme(
  self : AnimatedVectorDrawable,
  res : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_animated_vector_drawable__inflate_theme.borrow_args(4)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_animated_vector_drawable__inflate_theme.invoke_void(self.0, args)
  m_animated_vector_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_animated_vector_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getIntrinsicHeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getIntrinsicHeight()>
pub fn AnimatedVectorDrawable::intrinsic_height(
  self : AnimatedVectorDrawable,
) -> Int32 {
  let value = m_animated_vector_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_animated_vector_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getIntrinsicWidth", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getIntrinsicWidth()>
pub fn AnimatedVectorDrawable::intrinsic_width(
  self : AnimatedVectorDrawable,
) -> Int32 {
  let value = m_animated_vector_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_animated_vector_drawable__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"isRunning", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#isRunning()>
pub fn AnimatedVectorDrawable::is_running(
  self : AnimatedVectorDrawable,
) -> Bool {
  let value = m_animated_vector_drawable__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_animated_vector_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#isStateful()>
pub fn AnimatedVectorDrawable::is_stateful(
  self : AnimatedVectorDrawable,
) -> Bool {
  let value = m_animated_vector_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_animated_vector_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#mutate()>
pub fn AnimatedVectorDrawable::mutate(
  self : AnimatedVectorDrawable,
) -> Drawable? {
  let value = m_animated_vector_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_animated_vector_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#AnimatedVectorDrawable()>
pub fn AnimatedVectorDrawable::new() -> AnimatedVectorDrawable {
  let made = m_animated_vector_drawable__new.invoke_new_0()
  match made {
    Some(obj) => AnimatedVectorDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimatedVectorDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animated_vector_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedVectorDrawable::on_bounds_change(
  self : AnimatedVectorDrawable,
  bounds : T,
) -> Unit {
  m_animated_vector_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__on_layout_direction_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"onLayoutDirectionChanged",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#onLayoutDirectionChanged(int)>
pub fn AnimatedVectorDrawable::on_layout_direction_changed(
  self : AnimatedVectorDrawable,
  layout_direction : Int32,
) -> Bool {
  let value = m_animated_vector_drawable__on_layout_direction_changed.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
let m_animated_vector_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"onLevelChange", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#onLevelChange(int)>
pub fn AnimatedVectorDrawable::on_level_change(
  self : AnimatedVectorDrawable,
  level : Int32,
) -> Bool {
  let value = m_animated_vector_drawable__on_level_change.invoke_bool_i32(
    self.0,
    level,
  )
  value
}

///|
let m_animated_vector_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"onStateChange", b"([I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#onStateChange(int[])>
pub fn AnimatedVectorDrawable::on_state_change(
  self : AnimatedVectorDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_animated_vector_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
let m_animated_vector_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getOpacity()>
pub fn AnimatedVectorDrawable::opacity(self : AnimatedVectorDrawable) -> Int32 {
  let value = m_animated_vector_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_animated_vector_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#getOpticalInsets()>
pub fn AnimatedVectorDrawable::optical_insets(
  self : AnimatedVectorDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_animated_vector_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn AnimatedVectorDrawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_animated_vector_drawable__register_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"registerAnimationCallback",
  b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#registerAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] AnimatedVectorDrawable::register_animation_callback(
  self : AnimatedVectorDrawable,
  callback : T,
) -> Unit {
  m_animated_vector_drawable__register_animation_callback.invoke_void_obj(
    self.0,
    callback.as_animatable2_animation_callback().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"reset", b"()V", false,
)

///|
/// Resets the AnimatedVectorDrawable to the start state as specified in the animators.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#reset()>
pub fn AnimatedVectorDrawable::reset(self : AnimatedVectorDrawable) -> Unit {
  m_animated_vector_drawable__reset.invoke_void_0(self.0)
}

///|
let m_animated_vector_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setAlpha(int)>
pub fn AnimatedVectorDrawable::set_alpha(
  self : AnimatedVectorDrawable,
  alpha : Int32,
) -> Unit {
  m_animated_vector_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_animated_vector_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] AnimatedVectorDrawable::set_color_filter_color_filter(
  self : AnimatedVectorDrawable,
  color_filter : T,
) -> Unit {
  m_animated_vector_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setHotspot", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setHotspot(float,%20float)>
pub fn AnimatedVectorDrawable::set_hotspot(
  self : AnimatedVectorDrawable,
  x : Float,
  y : Float,
) -> Unit {
  m_animated_vector_drawable__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_animated_vector_drawable__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setHotspotBounds", b"(IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn AnimatedVectorDrawable::set_hotspot_bounds(
  self : AnimatedVectorDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_animated_vector_drawable__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_animated_vector_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AnimatedVectorDrawable::set_tint_blend_mode(
  self : AnimatedVectorDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_animated_vector_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn AnimatedVectorDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_animated_vector_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AnimatedVectorDrawable::set_tint_list(
  self : AnimatedVectorDrawable,
  tint : T,
) -> Unit {
  m_animated_vector_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
let m_animated_vector_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#setVisible(boolean,%20boolean)>
pub fn AnimatedVectorDrawable::set_visible(
  self : AnimatedVectorDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_animated_vector_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_animated_vector_drawable__set_visible.invoke_bool(self.0, args)
  m_animated_vector_drawable__set_visible.release_args()
  value
}

///|
let m_animated_vector_drawable__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#start()>
pub fn AnimatedVectorDrawable::start(self : AnimatedVectorDrawable) -> Unit {
  m_animated_vector_drawable__start.invoke_void_0(self.0)
}

///|
let m_animated_vector_drawable__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"stop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#stop()>
pub fn AnimatedVectorDrawable::stop(self : AnimatedVectorDrawable) -> Unit {
  m_animated_vector_drawable__stop.invoke_void_0(self.0)
}

///|
let m_animated_vector_drawable__unregister_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedVectorDrawable", b"unregisterAnimationCallback",
  b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedVectorDrawable#unregisterAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] AnimatedVectorDrawable::unregister_animation_callback(
  self : AnimatedVectorDrawable,
  callback : T,
) -> Bool {
  let value = m_animated_vector_drawable__unregister_animation_callback.invoke_bool_obj(
    self.0,
    callback.as_animatable2_animation_callback().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatedVectorDrawable::cast(
  obj : T,
) -> AnimatedVectorDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn AnimatedVectorDrawable::set_bounds_int_int_int_int(
  self : AnimatedVectorDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] AnimatedVectorDrawable::set_bounds(
  self : AnimatedVectorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedVectorDrawable::copy_bounds_rect(
  self : AnimatedVectorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn AnimatedVectorDrawable::copy_bounds(
  self : AnimatedVectorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn AnimatedVectorDrawable::bounds(
  self : AnimatedVectorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn AnimatedVectorDrawable::dirty_bounds(
  self : AnimatedVectorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn AnimatedVectorDrawable::set_changing_configurations(
  self : AnimatedVectorDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn AnimatedVectorDrawable::set_dither(
  self : AnimatedVectorDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn AnimatedVectorDrawable::set_filter_bitmap(
  self : AnimatedVectorDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn AnimatedVectorDrawable::is_filter_bitmap(
  self : AnimatedVectorDrawable,
) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] AnimatedVectorDrawable::set_callback(
  self : AnimatedVectorDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn AnimatedVectorDrawable::callback(
  self : AnimatedVectorDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn AnimatedVectorDrawable::invalidate_self(
  self : AnimatedVectorDrawable,
) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AnimatedVectorDrawable::schedule_self(
  self : AnimatedVectorDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AnimatedVectorDrawable::unschedule_self(
  self : AnimatedVectorDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn AnimatedVectorDrawable::layout_direction(
  self : AnimatedVectorDrawable,
) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn AnimatedVectorDrawable::set_layout_direction(
  self : AnimatedVectorDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimatedVectorDrawable::set_color_filter_int_mode(
  self : AnimatedVectorDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn AnimatedVectorDrawable::set_tint(
  self : AnimatedVectorDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimatedVectorDrawable::set_tint_mode(
  self : AnimatedVectorDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn AnimatedVectorDrawable::clear_color_filter(
  self : AnimatedVectorDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Populates `outRect` with the hotspot bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedVectorDrawable::get_hotspot_bounds(
  self : AnimatedVectorDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn AnimatedVectorDrawable::is_projected(
  self : AnimatedVectorDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Indicates whether this drawable has at least one state spec explicitly specifying `android.R.attr#state_focused`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#hasFocusStateSpecified()>
pub fn AnimatedVectorDrawable::has_focus_state_specified(
  self : AnimatedVectorDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().has_focus_state_specified()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn AnimatedVectorDrawable::set_state(
  self : AnimatedVectorDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn AnimatedVectorDrawable::state(
  self : AnimatedVectorDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn AnimatedVectorDrawable::jump_to_current_state(
  self : AnimatedVectorDrawable,
) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn AnimatedVectorDrawable::current(
  self : AnimatedVectorDrawable,
) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn AnimatedVectorDrawable::set_level(
  self : AnimatedVectorDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn AnimatedVectorDrawable::level(self : AnimatedVectorDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn AnimatedVectorDrawable::is_visible(
  self : AnimatedVectorDrawable,
) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn AnimatedVectorDrawable::set_auto_mirrored(
  self : AnimatedVectorDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn AnimatedVectorDrawable::is_auto_mirrored(
  self : AnimatedVectorDrawable,
) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn AnimatedVectorDrawable::transparent_region(
  self : AnimatedVectorDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn AnimatedVectorDrawable::minimum_width(
  self : AnimatedVectorDrawable,
) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn AnimatedVectorDrawable::minimum_height(
  self : AnimatedVectorDrawable,
) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedVectorDrawable::get_padding(
  self : AnimatedVectorDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] AnimatedVectorDrawable::inflate(
  self : AnimatedVectorDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
