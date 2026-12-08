///|
/// Helper for accessing `EdgeEffect`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat>
/// java: androidx.core.widget.EdgeEffectCompat
pub struct EdgeEffectCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EdgeEffectCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EdgeEffectCompat with fn from_jobject(obj) {
  EdgeEffectCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for EdgeEffectCompat with fn static_class_name() {
  Some(b"androidx/core/widget/EdgeEffectCompat")
}

///|
pub impl Eq for EdgeEffectCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EdgeEffectCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EdgeEffectCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EdgeEffectCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EdgeEffectCompat with Eq::{equal, not_equal}

///|
pub extend EdgeEffectCompat with Hash::{hash_combine, hash}

///|
pub extend EdgeEffectCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for EdgeEffectCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EdgeEffectCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EdgeEffectCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsEdgeEffectCompat {
  fn as_edge_effect_compat(Self) -> EdgeEffectCompat
}

///|
pub impl IsEdgeEffectCompat for EdgeEffectCompat with fn as_edge_effect_compat(
  self,
) {
  self
}

///|
pub extend EdgeEffectCompat with IsEdgeEffectCompat::{as_edge_effect_compat}

///|
pub impl @JavaLang.IsObject for EdgeEffectCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EdgeEffectCompat with @JavaLang.IsObject::{as_object}

///|
let m_edge_effect_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"create", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/EdgeEffect;",
  true,
)

///|
/// Constructs and returns a new EdgeEffect themed using the given context, allowing support for the view attributes.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#create(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] EdgeEffectCompat::create(
  context : T0,
  attrs : T1?,
) -> @AndroidWidget.EdgeEffect {
  let args = m_edge_effect_compat__create.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_edge_effect_compat__create.invoke_static_obj(args)
  m_edge_effect_compat__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.EdgeEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.EdgeEffect::from_jobject(obj)
  }
}

///|
let m_edge_effect_compat__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"draw", b"(Landroid/graphics/Canvas;)Z",
  false,
)

///|
/// Draw into the provided canvas.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] EdgeEffectCompat::draw(
  self : EdgeEffectCompat,
  canvas : T,
) -> Bool {
  let value = m_edge_effect_compat__draw.invoke_bool_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
  value
}

///|
let m_edge_effect_compat__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"finish", b"()V", false,
)

///|
/// Immediately finish the current animation.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#finish()>
pub fn EdgeEffectCompat::finish(self : EdgeEffectCompat) -> Unit {
  m_edge_effect_compat__finish.invoke_void_0(self.0)
}

///|
let m_edge_effect_compat__get_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"getDistance", b"(Landroid/widget/EdgeEffect;)F",
  true,
)

///|
/// Returns the pull distance needed to be released to remove the showing effect.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#getDistance(android.widget.EdgeEffect)>
pub fn[T : @AndroidWidget.IsEdgeEffect] EdgeEffectCompat::get_distance(
  edge_effect : T,
) -> Float {
  let args = m_edge_effect_compat__get_distance.borrow_args(1)
  let held0 = edge_effect.as_edge_effect().as_jobject()
  args.set_obj(0, held0)
  let value = m_edge_effect_compat__get_distance.invoke_static_f32(args)
  m_edge_effect_compat__get_distance.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_edge_effect_compat__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"isFinished", b"()Z", false,
)

///|
/// Reports if this EdgeEffectCompat's animation is finished.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#isFinished()>
pub fn EdgeEffectCompat::is_finished(self : EdgeEffectCompat) -> Bool {
  let value = m_edge_effect_compat__is_finished.invoke_bool_0(self.0)
  value
}

///|
let m_edge_effect_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Construct a new EdgeEffect themed using the given context.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#EdgeEffectCompat(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] EdgeEffectCompat::new(
  context : T,
) -> EdgeEffectCompat {
  let made = m_edge_effect_compat__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => EdgeEffectCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EdgeEffectCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edge_effect_compat__on_absorb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"onAbsorb", b"(I)Z", false,
)

///|
/// Call when the effect absorbs an impact at the given velocity.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#onAbsorb(int)>
pub fn EdgeEffectCompat::on_absorb(
  self : EdgeEffectCompat,
  velocity : Int32,
) -> Bool {
  let value = m_edge_effect_compat__on_absorb.invoke_bool_i32(self.0, velocity)
  value
}

///|
let m_edge_effect_compat__on_pull : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"onPull", b"(F)Z", false,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#onPull(float)>
pub fn EdgeEffectCompat::on_pull(
  self : EdgeEffectCompat,
  delta_distance : Float,
) -> Bool {
  let args = m_edge_effect_compat__on_pull.borrow_args(1)
  args.set_f32(0, delta_distance)
  let value = m_edge_effect_compat__on_pull.invoke_bool(self.0, args)
  m_edge_effect_compat__on_pull.release_args()
  value
}

///|
let m_edge_effect_compat__on_pull_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"onPullDistance", b"(Landroid/widget/EdgeEffect;FF)F",
  true,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#onPullDistance(android.widget.EdgeEffect,%20float,%20float)>
pub fn[T : @AndroidWidget.IsEdgeEffect] EdgeEffectCompat::on_pull_distance(
  edge_effect : T,
  delta_distance : Float,
  displacement : Float,
) -> Float {
  let args = m_edge_effect_compat__on_pull_distance.borrow_args(3)
  let held0 = edge_effect.as_edge_effect().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, delta_distance)
  args.set_f32(2, displacement)
  let value = m_edge_effect_compat__on_pull_distance.invoke_static_f32(args)
  m_edge_effect_compat__on_pull_distance.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_edge_effect_compat__on_pull_edge_effect_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"onPull", b"(Landroid/widget/EdgeEffect;FF)V",
  true,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#onPull(android.widget.EdgeEffect,%20float,%20float)>
pub fn[T : @AndroidWidget.IsEdgeEffect] EdgeEffectCompat::on_pull_edge_effect_float_float(
  edge_effect : T,
  delta_distance : Float,
  displacement : Float,
) -> Unit {
  let args = m_edge_effect_compat__on_pull_edge_effect_float_float.borrow_args(
    3,
  )
  let held0 = edge_effect.as_edge_effect().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, delta_distance)
  args.set_f32(2, displacement)
  m_edge_effect_compat__on_pull_edge_effect_float_float.invoke_static_void(args)
  m_edge_effect_compat__on_pull_edge_effect_float_float.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_edge_effect_compat__on_pull_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"onPull", b"(FF)Z", false,
)

///|
/// A view should call this when content is pulled away from an edge by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#onPull(float,%20float)>
pub fn EdgeEffectCompat::on_pull_float(
  self : EdgeEffectCompat,
  delta_distance : Float,
  displacement : Float,
) -> Bool {
  let args = m_edge_effect_compat__on_pull_float.borrow_args(2)
  args.set_f32(0, delta_distance)
  args.set_f32(1, displacement)
  let value = m_edge_effect_compat__on_pull_float.invoke_bool(self.0, args)
  m_edge_effect_compat__on_pull_float.release_args()
  value
}

///|
let m_edge_effect_compat__on_release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"onRelease", b"()Z", false,
)

///|
/// Call when the object is released after being pulled.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#onRelease()>
pub fn EdgeEffectCompat::on_release(self : EdgeEffectCompat) -> Bool {
  let value = m_edge_effect_compat__on_release.invoke_bool_0(self.0)
  value
}

///|
let m_edge_effect_compat__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/EdgeEffectCompat", b"setSize", b"(II)V", false,
)

///|
/// Set the size of this edge effect in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/EdgeEffectCompat#setSize(int,%20int)>
pub fn EdgeEffectCompat::set_size(
  self : EdgeEffectCompat,
  width : Int32,
  height : Int32,
) -> Unit {
  m_edge_effect_compat__set_size.invoke_void_i32_i32(self.0, width, height)
}

///|
pub fn[T : @JniRuntime.JavaObject] EdgeEffectCompat::cast(
  obj : T,
) -> EdgeEffectCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
