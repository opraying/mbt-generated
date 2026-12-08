///|
/// This class performs the graphical effect used at the edges of scrollable widgets when the user scrolls beyond the content bounds in 2D space.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect>
/// java: android.widget.EdgeEffect
pub struct EdgeEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EdgeEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EdgeEffect with fn from_jobject(obj) {
  EdgeEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for EdgeEffect with fn static_class_name() {
  Some(b"android/widget/EdgeEffect")
}

///|
pub impl Eq for EdgeEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EdgeEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EdgeEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EdgeEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EdgeEffect with Eq::{equal, not_equal}

///|
pub extend EdgeEffect with Hash::{hash_combine, hash}

///|
pub extend EdgeEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for EdgeEffect with fn to_repr(self) {
  @debug.Repr::opaque_("EdgeEffect", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EdgeEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsEdgeEffect {
  fn as_edge_effect(Self) -> EdgeEffect
}

///|
pub impl IsEdgeEffect for EdgeEffect with fn as_edge_effect(self) {
  self
}

///|
pub extend EdgeEffect with IsEdgeEffect::{as_edge_effect}

///|
pub impl @JavaLang.IsObject for EdgeEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EdgeEffect with @JavaLang.IsObject::{as_object}

///|
let f_edge_effect__default_blend_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/EdgeEffect", b"DEFAULT_BLEND_MODE", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#DEFAULT_BLEND_MODE>
pub fn EdgeEffect::get_default_blend_mode() -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_edge_effect__default_blend_mode.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidGraphics.BlendMode::from_jobject(obj))
  }
}

///|
pub fn EdgeEffect::default_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edge_effect__blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"getBlendMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Returns the blend mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#getBlendMode()>
pub fn EdgeEffect::blend_mode(
  self : EdgeEffect,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edge_effect__blend_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.BlendMode::from_jobject(obj))
  }
}

///|
pub fn EdgeEffect::blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edge_effect__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"getColor", b"()I", false,
)

///|
/// Return the color of this edge effect in argb.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#getColor()>
pub fn EdgeEffect::color(self : EdgeEffect) -> Int32 {
  let value = m_edge_effect__color.invoke_i32_0(self.0)
  value
}

///|
let m_edge_effect__distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"getDistance", b"()F", false,
)

///|
/// Returns the pull distance needed to be released to remove the showing effect.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#getDistance()>
pub fn EdgeEffect::distance(
  self : EdgeEffect,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_edge_effect__distance.invoke_f32_0(self.0)
  value
}

///|
pub fn EdgeEffect::distance_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_edge_effect__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"draw", b"(Landroid/graphics/Canvas;)Z", false,
)

///|
/// Draw into the provided canvas.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] EdgeEffect::draw(
  self : EdgeEffect,
  canvas : T,
) -> Bool {
  let value = m_edge_effect__draw.invoke_bool_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
  value
}

///|
let m_edge_effect__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"finish", b"()V", false,
)

///|
/// Immediately finish the current animation.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#finish()>
pub fn EdgeEffect::finish(self : EdgeEffect) -> Unit {
  m_edge_effect__finish.invoke_void_0(self.0)
}

///|
let m_edge_effect__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"isFinished", b"()Z", false,
)

///|
/// Reports if this EdgeEffect's animation is finished.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#isFinished()>
pub fn EdgeEffect::is_finished(self : EdgeEffect) -> Bool {
  let value = m_edge_effect__is_finished.invoke_bool_0(self.0)
  value
}

///|
let m_edge_effect__max_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"getMaxHeight", b"()I", false,
)

///|
/// Return the maximum height that the edge effect will be drawn at given the original `#setSize(int, int) input size`.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#getMaxHeight()>
pub fn EdgeEffect::max_height(self : EdgeEffect) -> Int32 {
  let value = m_edge_effect__max_height.invoke_i32_0(self.0)
  value
}

///|
let m_edge_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Construct a new EdgeEffect with a theme appropriate for the provided context.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#EdgeEffect(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] EdgeEffect::new(
  context : T,
) -> EdgeEffect {
  let made = m_edge_effect__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => EdgeEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EdgeEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edge_effect__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Construct a new EdgeEffect with a theme appropriate for the provided context.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#EdgeEffect(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] EdgeEffect::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> EdgeEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_edge_effect__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_edge_effect__new_attribute_set.invoke_new(args)
  m_edge_effect__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => EdgeEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EdgeEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn EdgeEffect::new_attribute_set_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_edge_effect__on_absorb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"onAbsorb", b"(I)V", false,
)

///|
/// Call when the effect absorbs an impact at the given velocity.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#onAbsorb(int)>
pub fn EdgeEffect::on_absorb(self : EdgeEffect, velocity : Int32) -> Unit {
  m_edge_effect__on_absorb.invoke_void_i32(self.0, velocity)
}

///|
let m_edge_effect__on_pull : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"onPull", b"(F)V", false,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#onPull(float)>
pub fn EdgeEffect::on_pull(self : EdgeEffect, delta_distance : Float) -> Unit {
  m_edge_effect__on_pull.invoke_void_f32(self.0, delta_distance)
}

///|
let m_edge_effect__on_pull_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"onPullDistance", b"(FF)F", false,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#onPullDistance(float,%20float)>
pub fn EdgeEffect::on_pull_distance(
  self : EdgeEffect,
  delta_distance : Float,
  displacement : Float,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_edge_effect__on_pull_distance.borrow_args(2)
  args.set_f32(0, delta_distance)
  args.set_f32(1, displacement)
  let value = m_edge_effect__on_pull_distance.invoke_f32(self.0, args)
  m_edge_effect__on_pull_distance.release_args()
  value
}

///|
pub fn EdgeEffect::on_pull_distance_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_edge_effect__on_pull_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"onPull", b"(FF)V", false,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#onPull(float,%20float)>
pub fn EdgeEffect::on_pull_float(
  self : EdgeEffect,
  delta_distance : Float,
  displacement : Float,
) -> Unit {
  m_edge_effect__on_pull_float.invoke_void_f32_f32(
    self.0,
    delta_distance,
    displacement,
  )
}

///|
let m_edge_effect__on_release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"onRelease", b"()V", false,
)

///|
/// Call when the object is released after being pulled.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#onRelease()>
pub fn EdgeEffect::on_release(self : EdgeEffect) -> Unit {
  m_edge_effect__on_release.invoke_void_0(self.0)
}

///|
let m_edge_effect__set_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"setBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Set or clear the blend mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#setBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] EdgeEffect::set_blend_mode(
  self : EdgeEffect,
  blendmode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blendmode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_edge_effect__set_blend_mode.invoke_void_obj(self.0, held0)
}

///|
pub fn EdgeEffect::set_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edge_effect__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"setColor", b"(I)V", false,
)

///|
/// Set the color of this edge effect in argb.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#setColor(int)>
pub fn EdgeEffect::set_color(self : EdgeEffect, color : Int32) -> Unit {
  m_edge_effect__set_color.invoke_void_i32(self.0, color)
}

///|
let m_edge_effect__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/EdgeEffect", b"setSize", b"(II)V", false,
)

///|
/// Set the size of this edge effect in pixels.
/// Docs: <https://developer.android.com/reference/android/widget/EdgeEffect#setSize(int,%20int)>
pub fn EdgeEffect::set_size(
  self : EdgeEffect,
  width : Int32,
  height : Int32,
) -> Unit {
  m_edge_effect__set_size.invoke_void_i32_i32(self.0, width, height)
}

///|
pub fn[T : @JniRuntime.JavaObject] EdgeEffect::cast(obj : T) -> EdgeEffect? {
  @JniRuntime.cast(obj.as_jobject())
}
