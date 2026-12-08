///|
/// `Drawable` for drawing animated images (like GIF).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable>
/// java: android.graphics.drawable.AnimatedImageDrawable
pub struct AnimatedImageDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatedImageDrawable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatedImageDrawable with fn from_jobject(
  obj,
) {
  AnimatedImageDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatedImageDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/AnimatedImageDrawable")
}

///|
pub impl Eq for AnimatedImageDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatedImageDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatedImageDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatedImageDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatedImageDrawable with Eq::{equal, not_equal}

///|
pub extend AnimatedImageDrawable with Hash::{hash_combine, hash}

///|
pub extend AnimatedImageDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatedImageDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimatedImageDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimatedImageDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatedImageDrawable {
  fn as_animated_image_drawable(Self) -> AnimatedImageDrawable
}

///|
pub impl IsAnimatedImageDrawable for AnimatedImageDrawable with fn as_animated_image_drawable(
  self,
) {
  self
}

///|
pub extend AnimatedImageDrawable with IsAnimatedImageDrawable::{
  as_animated_image_drawable,
}

///|
pub impl IsAnimatable for AnimatedImageDrawable with fn as_animatable(self) {
  Animatable::from_jobject(self.0)
}

///|
pub extend AnimatedImageDrawable with IsAnimatable::{as_animatable}

///|
pub impl IsAnimatable2 for AnimatedImageDrawable with fn as_animatable2(self) {
  Animatable2::from_jobject(self.0)
}

///|
pub extend AnimatedImageDrawable with IsAnimatable2::{as_animatable2}

///|
pub impl IsDrawable for AnimatedImageDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend AnimatedImageDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for AnimatedImageDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatedImageDrawable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#REPEAT_INFINITE>
pub const AnimatedImageDrawable_REPEAT_INFINITE : Int32 = -1

///|
let m_animated_image_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"getAlpha", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#getAlpha()>
pub fn AnimatedImageDrawable::alpha(
  self : AnimatedImageDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::alpha_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__clear_animation_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"clearAnimationCallbacks",
  b"()V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#clearAnimationCallbacks()>
pub fn AnimatedImageDrawable::clear_animation_callbacks(
  self : AnimatedImageDrawable,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__clear_animation_callbacks.invoke_void_0(self.0)
}

///|
pub fn AnimatedImageDrawable::clear_animation_callbacks_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#getColorFilter()>
pub fn AnimatedImageDrawable::color_filter(
  self : AnimatedImageDrawable,
) -> @AndroidGraphics.ColorFilter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
pub fn AnimatedImageDrawable::color_filter_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AnimatedImageDrawable::draw(
  self : AnimatedImageDrawable,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
pub fn AnimatedImageDrawable::draw_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] AnimatedImageDrawable::inflate_theme(
  self : AnimatedImageDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_animated_image_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_animated_image_drawable__inflate_theme.invoke_void(self.0, args)
  m_animated_image_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
pub fn AnimatedImageDrawable::inflate_theme_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"getIntrinsicHeight", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#getIntrinsicHeight()>
pub fn AnimatedImageDrawable::intrinsic_height(
  self : AnimatedImageDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::intrinsic_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"getIntrinsicWidth", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#getIntrinsicWidth()>
pub fn AnimatedImageDrawable::intrinsic_width(
  self : AnimatedImageDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::intrinsic_width_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"isAutoMirrored", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#isAutoMirrored()>
pub fn AnimatedImageDrawable::is_auto_mirrored(
  self : AnimatedImageDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::is_auto_mirrored_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"isRunning", b"()Z", false,
)

///|
/// Return whether the animation is currently running.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#isRunning()>
pub fn AnimatedImageDrawable::is_running(
  self : AnimatedImageDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__is_running.invoke_bool_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::is_running_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"<init>", b"()V", false,
)

///|
/// Create an empty AnimatedImageDrawable.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#AnimatedImageDrawable()>
pub fn AnimatedImageDrawable::new() -> AnimatedImageDrawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_animated_image_drawable__new.invoke_new_0()
  match made {
    Some(obj) => AnimatedImageDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimatedImageDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AnimatedImageDrawable::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedImageDrawable::on_bounds_change(
  self : AnimatedImageDrawable,
  bounds : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
pub fn AnimatedImageDrawable::on_bounds_change_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__on_layout_direction_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"onLayoutDirectionChanged",
  b"(I)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#onLayoutDirectionChanged(int)>
pub fn AnimatedImageDrawable::on_layout_direction_changed(
  self : AnimatedImageDrawable,
  layout_direction : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__on_layout_direction_changed.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
pub fn AnimatedImageDrawable::on_layout_direction_changed_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"getOpacity", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#getOpacity()>
pub fn AnimatedImageDrawable::opacity(
  self : AnimatedImageDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::opacity_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__register_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"registerAnimationCallback",
  b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#registerAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] AnimatedImageDrawable::register_animation_callback(
  self : AnimatedImageDrawable,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__register_animation_callback.invoke_void_obj(
    self.0,
    callback.as_animatable2_animation_callback().as_jobject(),
  )
}

///|
pub fn AnimatedImageDrawable::register_animation_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"getRepeatCount", b"()I",
  false,
)

///|
/// Retrieve the number of times the animation will repeat.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#getRepeatCount()>
pub fn AnimatedImageDrawable::repeat_count(
  self : AnimatedImageDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__repeat_count.invoke_i32_0(self.0)
  value
}

///|
pub fn AnimatedImageDrawable::repeat_count_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#setAlpha(int)>
pub fn AnimatedImageDrawable::set_alpha(
  self : AnimatedImageDrawable,
  alpha : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
pub fn AnimatedImageDrawable::set_alpha_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"setAutoMirrored", b"(Z)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#setAutoMirrored(boolean)>
pub fn AnimatedImageDrawable::set_auto_mirrored(
  self : AnimatedImageDrawable,
  mirrored : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__set_auto_mirrored.invoke_void_bool(
    self.0,
    mirrored,
  )
}

///|
pub fn AnimatedImageDrawable::set_auto_mirrored_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] AnimatedImageDrawable::set_color_filter_color_filter(
  self : AnimatedImageDrawable,
  color_filter : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match color_filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_animated_image_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn AnimatedImageDrawable::set_color_filter_color_filter_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__set_repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"setRepeatCount", b"(I)V",
  false,
)

///|
/// Specify the number of times to repeat the animation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#setRepeatCount(int)>
pub fn AnimatedImageDrawable::set_repeat_count(
  self : AnimatedImageDrawable,
  repeat_count : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__set_repeat_count.invoke_void_i32(
    self.0,
    repeat_count,
  )
}

///|
pub fn AnimatedImageDrawable::set_repeat_count_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"start", b"()V", false,
)

///|
/// Start the animation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#start()>
pub fn AnimatedImageDrawable::start(
  self : AnimatedImageDrawable,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__start.invoke_void_0(self.0)
}

///|
pub fn AnimatedImageDrawable::start_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"stop", b"()V", false,
)

///|
/// Stop the animation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#stop()>
pub fn AnimatedImageDrawable::stop(
  self : AnimatedImageDrawable,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_animated_image_drawable__stop.invoke_void_0(self.0)
}

///|
pub fn AnimatedImageDrawable::stop_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_animated_image_drawable__unregister_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedImageDrawable", b"unregisterAnimationCallback",
  b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedImageDrawable#unregisterAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] AnimatedImageDrawable::unregister_animation_callback(
  self : AnimatedImageDrawable,
  callback : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_animated_image_drawable__unregister_animation_callback.invoke_bool_obj(
    self.0,
    callback.as_animatable2_animation_callback().as_jobject(),
  )
  value
}

///|
pub fn AnimatedImageDrawable::unregister_animation_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatedImageDrawable::cast(
  obj : T,
) -> AnimatedImageDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn AnimatedImageDrawable::set_bounds_int_int_int_int(
  self : AnimatedImageDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] AnimatedImageDrawable::set_bounds(
  self : AnimatedImageDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedImageDrawable::copy_bounds_rect(
  self : AnimatedImageDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn AnimatedImageDrawable::copy_bounds(
  self : AnimatedImageDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn AnimatedImageDrawable::bounds(
  self : AnimatedImageDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn AnimatedImageDrawable::dirty_bounds(
  self : AnimatedImageDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn AnimatedImageDrawable::set_changing_configurations(
  self : AnimatedImageDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Return a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getChangingConfigurations()>
pub fn AnimatedImageDrawable::changing_configurations(
  self : AnimatedImageDrawable,
) -> Int32 {
  self.as_drawable().changing_configurations()
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn AnimatedImageDrawable::set_dither(
  self : AnimatedImageDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn AnimatedImageDrawable::set_filter_bitmap(
  self : AnimatedImageDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn AnimatedImageDrawable::is_filter_bitmap(
  self : AnimatedImageDrawable,
) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] AnimatedImageDrawable::set_callback(
  self : AnimatedImageDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn AnimatedImageDrawable::callback(
  self : AnimatedImageDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn AnimatedImageDrawable::invalidate_self(
  self : AnimatedImageDrawable,
) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AnimatedImageDrawable::schedule_self(
  self : AnimatedImageDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AnimatedImageDrawable::unschedule_self(
  self : AnimatedImageDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn AnimatedImageDrawable::layout_direction(
  self : AnimatedImageDrawable,
) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn AnimatedImageDrawable::set_layout_direction(
  self : AnimatedImageDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimatedImageDrawable::set_color_filter_int_mode(
  self : AnimatedImageDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn AnimatedImageDrawable::set_tint(
  self : AnimatedImageDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies tint color for this drawable as a color state list.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AnimatedImageDrawable::set_tint_list(
  self : AnimatedImageDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable().set_tint_list(tint)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimatedImageDrawable::set_tint_mode(
  self : AnimatedImageDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AnimatedImageDrawable::set_tint_blend_mode(
  self : AnimatedImageDrawable,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn AnimatedImageDrawable::clear_color_filter(
  self : AnimatedImageDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn AnimatedImageDrawable::set_hotspot(
  self : AnimatedImageDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn AnimatedImageDrawable::set_hotspot_bounds(
  self : AnimatedImageDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] AnimatedImageDrawable::get_hotspot_bounds(
  self : AnimatedImageDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn AnimatedImageDrawable::is_projected(
  self : AnimatedImageDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Indicates whether this drawable will change its appearance based on state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isStateful()>
pub fn AnimatedImageDrawable::is_stateful(self : AnimatedImageDrawable) -> Bool {
  self.as_drawable().is_stateful()
}

///|
/// Indicates whether this drawable has at least one state spec explicitly specifying `android.R.attr#state_focused`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#hasFocusStateSpecified()>
pub fn AnimatedImageDrawable::has_focus_state_specified(
  self : AnimatedImageDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().has_focus_state_specified()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn AnimatedImageDrawable::set_state(
  self : AnimatedImageDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn AnimatedImageDrawable::state(
  self : AnimatedImageDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn AnimatedImageDrawable::jump_to_current_state(
  self : AnimatedImageDrawable,
) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn AnimatedImageDrawable::current(self : AnimatedImageDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn AnimatedImageDrawable::set_level(
  self : AnimatedImageDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn AnimatedImageDrawable::level(self : AnimatedImageDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn AnimatedImageDrawable::set_visible(
  self : AnimatedImageDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn AnimatedImageDrawable::is_visible(self : AnimatedImageDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Applies the specified theme to this Drawable and its children.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AnimatedImageDrawable::apply_theme(
  self : AnimatedImageDrawable,
  t : T,
) -> Unit {
  self.as_drawable().apply_theme(t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn AnimatedImageDrawable::can_apply_theme(
  self : AnimatedImageDrawable,
) -> Bool {
  self.as_drawable().can_apply_theme()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn AnimatedImageDrawable::transparent_region(
  self : AnimatedImageDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you recognize the specified state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onStateChange(int[])>
pub fn AnimatedImageDrawable::on_state_change(
  self : AnimatedImageDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().on_state_change(state)
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn AnimatedImageDrawable::on_level_change(
  self : AnimatedImageDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn AnimatedImageDrawable::minimum_width(
  self : AnimatedImageDrawable,
) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn AnimatedImageDrawable::minimum_height(
  self : AnimatedImageDrawable,
) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedImageDrawable::get_padding(
  self : AnimatedImageDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn AnimatedImageDrawable::optical_insets(
  self : AnimatedImageDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] AnimatedImageDrawable::get_outline(
  self : AnimatedImageDrawable,
  outline : T,
) -> Unit {
  self.as_drawable().get_outline(outline)
}

///|
/// Make this drawable mutable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#mutate()>
pub fn AnimatedImageDrawable::mutate(self : AnimatedImageDrawable) -> Drawable {
  self.as_drawable().mutate()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] AnimatedImageDrawable::inflate(
  self : AnimatedImageDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}

///|
/// Return a `ConstantState` instance that holds the shared state of this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getConstantState()>
pub fn AnimatedImageDrawable::constant_state(
  self : AnimatedImageDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable().constant_state()
}
