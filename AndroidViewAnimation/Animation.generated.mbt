///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation>
/// java: android.view.animation.Animation
pub struct Animation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animation with fn from_jobject(obj) {
  Animation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animation with fn static_class_name() {
  Some(b"android/view/animation/Animation")
}

///|
pub impl Eq for Animation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animation with Eq::{equal, not_equal}

///|
pub extend Animation with Hash::{hash_combine, hash}

///|
pub extend Animation with Show::{output, to_string}

///|
pub impl @debug.Debug for Animation with fn to_repr(self) {
  @debug.Repr::opaque_("Animation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Animation with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimation {
  fn as_animation(Self) -> Animation
}

///|
pub impl IsAnimation for Animation with fn as_animation(self) {
  self
}

///|
pub extend Animation with IsAnimation::{as_animation}

///|
pub impl @JavaLang.IsCloneable for Animation with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Animation with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Animation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animation with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ABSOLUTE>
pub const Animation_ABSOLUTE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#INFINITE>
pub const Animation_INFINITE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#RELATIVE_TO_PARENT>
pub const Animation_RELATIVE_TO_PARENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#RELATIVE_TO_SELF>
pub const Animation_RELATIVE_TO_SELF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#RESTART>
pub const Animation_RESTART : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#REVERSE>
pub const Animation_REVERSE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#START_ON_FIRST_FRAME>
pub const Animation_START_ON_FIRST_FRAME : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ZORDER_BOTTOM>
pub const Animation_ZORDER_BOTTOM : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ZORDER_NORMAL>
pub const Animation_ZORDER_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ZORDER_TOP>
pub const Animation_ZORDER_TOP : Int32 = 1

///|
let m_animation__apply_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"applyTransformation", b"(FLandroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#applyTransformation(float,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] Animation::apply_transformation(
  self : Animation,
  interpolated_time : Float,
  t : T,
) -> Unit {
  let args = m_animation__apply_transformation.borrow_args(2)
  args.set_f32(0, interpolated_time)
  let held1 = t.as_transformation().as_jobject()
  args.set_obj(1, held1)
  m_animation__apply_transformation.invoke_void(self.0, args)
  m_animation__apply_transformation.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_animation__backdrop_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getBackdropColor", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackdropColor()>
pub fn Animation::backdrop_color(
  self : Animation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_animation__backdrop_color.invoke_i32_0(self.0)
  value
}

///|
pub fn Animation::backdrop_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_animation__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getBackgroundColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackgroundColor()>
pub fn Animation::background_color(self : Animation) -> Int32 {
  let value = m_animation__background_color.invoke_i32_0(self.0)
  value
}

///|
let m_animation__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#cancel()>
pub fn Animation::cancel(self : Animation) -> Unit {
  m_animation__cancel.invoke_void_0(self.0)
}

///|
let m_animation__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"clone", b"()Landroid/view/animation/Animation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#clone()>
pub fn Animation::clone(
  self : Animation,
) -> Animation? raise @JniRuntime.JniError {
  let value = m_animation__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_animation__compute_duration_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"computeDurationHint", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#computeDurationHint()>
pub fn Animation::compute_duration_hint(self : Animation) -> Int64 {
  let value = m_animation__compute_duration_hint.invoke_i64_0(self.0)
  value
}

///|
let m_animation__detach_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getDetachWallpaper", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDetachWallpaper()>
pub fn Animation::detach_wallpaper(self : Animation) -> Bool {
  let value = m_animation__detach_wallpaper.invoke_bool_0(self.0)
  value
}

///|
let m_animation__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDuration()>
pub fn Animation::duration(self : Animation) -> Int64 {
  let value = m_animation__duration.invoke_i64_0(self.0)
  value
}

///|
let m_animation__ensure_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"ensureInterpolator", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ensureInterpolator()>
pub fn Animation::ensure_interpolator(self : Animation) -> Unit {
  m_animation__ensure_interpolator.invoke_void_0(self.0)
}

///|
let m_animation__fill_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getFillAfter", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillAfter()>
pub fn Animation::fill_after(self : Animation) -> Bool {
  let value = m_animation__fill_after.invoke_bool_0(self.0)
  value
}

///|
let m_animation__fill_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getFillBefore", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillBefore()>
pub fn Animation::fill_before(self : Animation) -> Bool {
  let value = m_animation__fill_before.invoke_bool_0(self.0)
  value
}

///|
let m_animation__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#finalize()>
pub fn Animation::finalize(self : Animation) -> Unit raise @JniRuntime.JniError {
  m_animation__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_animation__get_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getTransformation", b"(JLandroid/view/animation/Transformation;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] Animation::get_transformation(
  self : Animation,
  current_time : Int64,
  out_transformation : T,
) -> Bool {
  let args = m_animation__get_transformation.borrow_args(2)
  args.set_i64(0, current_time)
  let held1 = out_transformation.as_transformation().as_jobject()
  args.set_obj(1, held1)
  let value = m_animation__get_transformation.invoke_bool(self.0, args)
  m_animation__get_transformation.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_animation__get_transformation_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getTransformation", b"(JLandroid/view/animation/Transformation;F)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation,%20float)>
pub fn[T : IsTransformation] Animation::get_transformation_float(
  self : Animation,
  current_time : Int64,
  out_transformation : T,
  scale : Float,
) -> Bool {
  let args = m_animation__get_transformation_float.borrow_args(3)
  args.set_i64(0, current_time)
  let held1 = out_transformation.as_transformation().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, scale)
  let value = m_animation__get_transformation_float.invoke_bool(self.0, args)
  m_animation__get_transformation_float.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_animation__has_ended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"hasEnded", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasEnded()>
pub fn Animation::has_ended(self : Animation) -> Bool {
  let value = m_animation__has_ended.invoke_bool_0(self.0)
  value
}

///|
let m_animation__has_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"hasStarted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasStarted()>
pub fn Animation::has_started(self : Animation) -> Bool {
  let value = m_animation__has_started.invoke_bool_0(self.0)
  value
}

///|
let m_animation__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"initialize", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#initialize(int,%20int,%20int,%20int)>
pub fn Animation::initialize(
  self : Animation,
  width : Int32,
  height : Int32,
  parent_width : Int32,
  parent_height : Int32,
) -> Unit {
  m_animation__initialize.invoke_void_i32_i32_i32_i32(
    self.0,
    width,
    height,
    parent_width,
    parent_height,
  )
}

///|
let m_animation__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getInterpolator", b"()Landroid/view/animation/Interpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getInterpolator()>
pub fn Animation::interpolator(self : Animation) -> Interpolator? {
  let value = m_animation__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Interpolator::from_jobject(obj))
  }
}

///|
let m_animation__is_fill_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"isFillEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isFillEnabled()>
pub fn Animation::is_fill_enabled(self : Animation) -> Bool {
  let value = m_animation__is_fill_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_animation__is_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"isInitialized", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isInitialized()>
pub fn Animation::is_initialized(self : Animation) -> Bool {
  let value = m_animation__is_initialized.invoke_bool_0(self.0)
  value
}

///|
let m_animation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#Animation()>
pub fn Animation::new() -> Animation {
  let made = m_animation__new.invoke_new_0()
  match made {
    Some(obj) => Animation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Animation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animation__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#Animation(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Animation::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> Animation {
  let args = m_animation__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_animation__new_context_attribute_set.invoke_new(args)
  m_animation__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Animation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Animation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animation__repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getRepeatCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatCount()>
pub fn Animation::repeat_count(self : Animation) -> Int32 {
  let value = m_animation__repeat_count.invoke_i32_0(self.0)
  value
}

///|
let m_animation__repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getRepeatMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatMode()>
pub fn Animation::repeat_mode(self : Animation) -> Int32 {
  let value = m_animation__repeat_mode.invoke_i32_0(self.0)
  value
}

///|
let m_animation__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#reset()>
pub fn Animation::reset(self : Animation) -> Unit {
  m_animation__reset.invoke_void_0(self.0)
}

///|
let m_animation__resolve_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"resolveSize", b"(IFII)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#resolveSize(int,%20float,%20int,%20int)>
pub fn Animation::resolve_size(
  self : Animation,
  type_ : Int32,
  value : Float,
  size : Int32,
  parent_size : Int32,
) -> Float {
  let args = m_animation__resolve_size.borrow_args(4)
  args.set_i32(0, type_)
  args.set_f32(1, value)
  args.set_i32(2, size)
  args.set_i32(3, parent_size)
  let value = m_animation__resolve_size.invoke_f32(self.0, args)
  m_animation__resolve_size.release_args()
  value
}

///|
let m_animation__restrict_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"restrictDuration", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#restrictDuration(long)>
pub fn Animation::restrict_duration(
  self : Animation,
  duration_millis : Int64,
) -> Unit {
  m_animation__restrict_duration.invoke_void_i64(self.0, duration_millis)
}

///|
let m_animation__scale_current_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"scaleCurrentDuration", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#scaleCurrentDuration(float)>
pub fn Animation::scale_current_duration(
  self : Animation,
  scale : Float,
) -> Unit {
  m_animation__scale_current_duration.invoke_void_f32(self.0, scale)
}

///|
let m_animation__scale_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getScaleFactor", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getScaleFactor()>
pub fn Animation::scale_factor(self : Animation) -> Float {
  let value = m_animation__scale_factor.invoke_f32_0(self.0)
  value
}

///|
let m_animation__set_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setAnimationListener", b"(Landroid/view/animation/Animation$AnimationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn[T : IsAnimation_AnimationListener] Animation::set_animation_listener(
  self : Animation,
  listener : T,
) -> Unit {
  m_animation__set_animation_listener.invoke_void_obj(
    self.0,
    listener.as_animation_animation_listener().as_jobject(),
  )
}

///|
let m_animation__set_backdrop_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setBackdropColor", b"(I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackdropColor(int)>
pub fn Animation::set_backdrop_color(
  self : Animation,
  backdrop_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_animation__set_backdrop_color.invoke_void_i32(self.0, backdrop_color)
}

///|
pub fn Animation::set_backdrop_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_animation__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setBackgroundColor", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackgroundColor(int)>
pub fn Animation::set_background_color(self : Animation, bg : Int32) -> Unit {
  m_animation__set_background_color.invoke_void_i32(self.0, bg)
}

///|
let m_animation__set_detach_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setDetachWallpaper", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDetachWallpaper(boolean)>
pub fn Animation::set_detach_wallpaper(
  self : Animation,
  detach_wallpaper : Bool,
) -> Unit {
  m_animation__set_detach_wallpaper.invoke_void_bool(self.0, detach_wallpaper)
}

///|
let m_animation__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setDuration", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDuration(long)>
pub fn Animation::set_duration(
  self : Animation,
  duration_millis : Int64,
) -> Unit {
  m_animation__set_duration.invoke_void_i64(self.0, duration_millis)
}

///|
let m_animation__set_fill_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setFillAfter", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillAfter(boolean)>
pub fn Animation::set_fill_after(self : Animation, fill_after : Bool) -> Unit {
  m_animation__set_fill_after.invoke_void_bool(self.0, fill_after)
}

///|
let m_animation__set_fill_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setFillBefore", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillBefore(boolean)>
pub fn Animation::set_fill_before(self : Animation, fill_before : Bool) -> Unit {
  m_animation__set_fill_before.invoke_void_bool(self.0, fill_before)
}

///|
let m_animation__set_fill_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setFillEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillEnabled(boolean)>
pub fn Animation::set_fill_enabled(
  self : Animation,
  fill_enabled : Bool,
) -> Unit {
  m_animation__set_fill_enabled.invoke_void_bool(self.0, fill_enabled)
}

///|
let m_animation__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setInterpolator", b"(Landroid/view/animation/Interpolator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] Animation::set_interpolator(
  self : Animation,
  i : T,
) -> Unit {
  m_animation__set_interpolator.invoke_void_obj(
    self.0,
    i.as_interpolator().as_jobject(),
  )
}

///|
let m_animation__set_interpolator_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setInterpolator", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] Animation::set_interpolator_context_int(
  self : Animation,
  context : T,
  res_id : Int32,
) -> Unit {
  m_animation__set_interpolator_context_int.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    res_id,
  )
}

///|
let m_animation__set_repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setRepeatCount", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatCount(int)>
pub fn Animation::set_repeat_count(
  self : Animation,
  repeat_count : Int32,
) -> Unit {
  m_animation__set_repeat_count.invoke_void_i32(self.0, repeat_count)
}

///|
let m_animation__set_repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setRepeatMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatMode(int)>
pub fn Animation::set_repeat_mode(
  self : Animation,
  repeat_mode : Int32,
) -> Unit {
  m_animation__set_repeat_mode.invoke_void_i32(self.0, repeat_mode)
}

///|
let m_animation__set_show_backdrop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setShowBackdrop", b"(Z)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setShowBackdrop(boolean)>
pub fn Animation::set_show_backdrop(
  self : Animation,
  show_backdrop : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_animation__set_show_backdrop.invoke_void_bool(self.0, show_backdrop)
}

///|
pub fn Animation::set_show_backdrop_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_animation__set_start_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setStartOffset", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartOffset(long)>
pub fn Animation::set_start_offset(
  self : Animation,
  start_offset : Int64,
) -> Unit {
  m_animation__set_start_offset.invoke_void_i64(self.0, start_offset)
}

///|
let m_animation__set_start_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setStartTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartTime(long)>
pub fn Animation::set_start_time(
  self : Animation,
  start_time_millis : Int64,
) -> Unit {
  m_animation__set_start_time.invoke_void_i64(self.0, start_time_millis)
}

///|
let m_animation__set_z_adjustment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"setZAdjustment", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setZAdjustment(int)>
pub fn Animation::set_z_adjustment(
  self : Animation,
  z_adjustment : Int32,
) -> Unit {
  m_animation__set_z_adjustment.invoke_void_i32(self.0, z_adjustment)
}

///|
let m_animation__show_backdrop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getShowBackdrop", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getShowBackdrop()>
pub fn Animation::show_backdrop(
  self : Animation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_animation__show_backdrop.invoke_bool_0(self.0)
  value
}

///|
pub fn Animation::show_backdrop_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_animation__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#start()>
pub fn Animation::start(self : Animation) -> Unit {
  m_animation__start.invoke_void_0(self.0)
}

///|
let m_animation__start_now : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"startNow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#startNow()>
pub fn Animation::start_now(self : Animation) -> Unit {
  m_animation__start_now.invoke_void_0(self.0)
}

///|
let m_animation__start_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getStartOffset", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartOffset()>
pub fn Animation::start_offset(self : Animation) -> Int64 {
  let value = m_animation__start_offset.invoke_i64_0(self.0)
  value
}

///|
let m_animation__start_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getStartTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartTime()>
pub fn Animation::start_time(self : Animation) -> Int64 {
  let value = m_animation__start_time.invoke_i64_0(self.0)
  value
}

///|
let m_animation__will_change_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"willChangeBounds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeBounds()>
pub fn Animation::will_change_bounds(self : Animation) -> Bool {
  let value = m_animation__will_change_bounds.invoke_bool_0(self.0)
  value
}

///|
let m_animation__will_change_transformation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"willChangeTransformationMatrix", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeTransformationMatrix()>
pub fn Animation::will_change_transformation_matrix(self : Animation) -> Bool {
  let value = m_animation__will_change_transformation_matrix.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_animation__z_adjustment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation", b"getZAdjustment", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getZAdjustment()>
pub fn Animation::z_adjustment(self : Animation) -> Int32 {
  let value = m_animation__z_adjustment.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Animation::cast(obj : T) -> Animation? {
  @JniRuntime.cast(obj.as_jobject())
}
