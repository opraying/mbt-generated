///|
/// This class can also be created via XML inflation using &lt;adaptive-icon> tag in addition to dynamic creation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable>
/// java: android.graphics.drawable.AdaptiveIconDrawable
pub struct AdaptiveIconDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdaptiveIconDrawable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdaptiveIconDrawable with fn from_jobject(
  obj,
) {
  AdaptiveIconDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdaptiveIconDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/AdaptiveIconDrawable")
}

///|
pub impl Eq for AdaptiveIconDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdaptiveIconDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdaptiveIconDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdaptiveIconDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdaptiveIconDrawable with Eq::{equal, not_equal}

///|
pub extend AdaptiveIconDrawable with Hash::{hash_combine, hash}

///|
pub extend AdaptiveIconDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for AdaptiveIconDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdaptiveIconDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdaptiveIconDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdaptiveIconDrawable {
  fn as_adaptive_icon_drawable(Self) -> AdaptiveIconDrawable
}

///|
pub impl IsAdaptiveIconDrawable for AdaptiveIconDrawable with fn as_adaptive_icon_drawable(
  self,
) {
  self
}

///|
pub extend AdaptiveIconDrawable with IsAdaptiveIconDrawable::{
  as_adaptive_icon_drawable,
}

///|
pub impl IsDrawable for AdaptiveIconDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend AdaptiveIconDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for AdaptiveIconDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend AdaptiveIconDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl @JavaLang.IsObject for AdaptiveIconDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdaptiveIconDrawable with @JavaLang.IsObject::{as_object}

///|
let m_adaptive_icon_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getAlpha()>
pub fn AdaptiveIconDrawable::alpha(self : AdaptiveIconDrawable) -> Int32 {
  let value = m_adaptive_icon_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AdaptiveIconDrawable::apply_theme(
  self : AdaptiveIconDrawable,
  t : T,
) -> Unit {
  m_adaptive_icon_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getBackground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the foreground drawable managed by this class.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getBackground()>
pub fn AdaptiveIconDrawable::background(
  self : AdaptiveIconDrawable,
) -> Drawable? {
  let value = m_adaptive_icon_drawable__background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_adaptive_icon_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#canApplyTheme()>
pub fn AdaptiveIconDrawable::can_apply_theme(
  self : AdaptiveIconDrawable,
) -> Bool {
  let value = m_adaptive_icon_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getChangingConfigurations",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getChangingConfigurations()>
pub fn AdaptiveIconDrawable::changing_configurations(
  self : AdaptiveIconDrawable,
) -> Int32 {
  let value = m_adaptive_icon_drawable__changing_configurations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_adaptive_icon_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getConstantState()>
pub fn AdaptiveIconDrawable::constant_state(
  self : AdaptiveIconDrawable,
) -> Drawable_ConstantState? {
  let value = m_adaptive_icon_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_adaptive_icon_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AdaptiveIconDrawable::draw(
  self : AdaptiveIconDrawable,
  canvas : T,
) -> Unit {
  m_adaptive_icon_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__extra_inset_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getExtraInsetFraction", b"()F",
  true,
)

///|
/// All four sides of the layers are padded with extra inset so as to provide extra content to reveal within the clip path when performing affine transformations on the layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getExtraInsetFraction()>
pub fn AdaptiveIconDrawable::extra_inset_fraction() -> Float {
  let value = m_adaptive_icon_drawable__extra_inset_fraction.invoke_static_f32_0()
  value
}

///|
let m_adaptive_icon_drawable__foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getForeground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the foreground drawable managed by this class.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getForeground()>
pub fn AdaptiveIconDrawable::foreground(
  self : AdaptiveIconDrawable,
) -> Drawable? {
  let value = m_adaptive_icon_drawable__foreground.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_adaptive_icon_drawable__get_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getHotspotBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AdaptiveIconDrawable::get_hotspot_bounds(
  self : AdaptiveIconDrawable,
  out_rect : T,
) -> Unit {
  m_adaptive_icon_drawable__get_hotspot_bounds.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] AdaptiveIconDrawable::get_outline(
  self : AdaptiveIconDrawable,
  outline : T,
) -> Unit {
  m_adaptive_icon_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#hasFocusStateSpecified()>
pub fn AdaptiveIconDrawable::has_focus_state_specified(
  self : AdaptiveIconDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_adaptive_icon_drawable__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AdaptiveIconDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_adaptive_icon_drawable__icon_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getIconMask", b"()Landroid/graphics/Path;",
  false,
)

///|
/// When called before the bound is set, the returned path is identical to R.string.config_icon_mask.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getIconMask()>
pub fn AdaptiveIconDrawable::icon_mask(
  self : AdaptiveIconDrawable,
) -> @AndroidGraphics.Path? {
  let value = m_adaptive_icon_drawable__icon_mask.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Path::from_jobject(obj))
  }
}

///|
let m_adaptive_icon_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] AdaptiveIconDrawable::inflate_theme(
  self : AdaptiveIconDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_adaptive_icon_drawable__inflate_theme.borrow_args(4)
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
  m_adaptive_icon_drawable__inflate_theme.invoke_void(self.0, args)
  m_adaptive_icon_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_adaptive_icon_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getIntrinsicHeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getIntrinsicHeight()>
pub fn AdaptiveIconDrawable::intrinsic_height(
  self : AdaptiveIconDrawable,
) -> Int32 {
  let value = m_adaptive_icon_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getIntrinsicWidth", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getIntrinsicWidth()>
pub fn AdaptiveIconDrawable::intrinsic_width(
  self : AdaptiveIconDrawable,
) -> Int32 {
  let value = m_adaptive_icon_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] AdaptiveIconDrawable::invalidate_drawable(
  self : AdaptiveIconDrawable,
  who : T,
) -> Unit {
  m_adaptive_icon_drawable__invalidate_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__invalidate_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"invalidateSelf", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#invalidateSelf()>
pub fn AdaptiveIconDrawable::invalidate_self(
  self : AdaptiveIconDrawable,
) -> Unit {
  m_adaptive_icon_drawable__invalidate_self.invoke_void_0(self.0)
}

///|
let m_adaptive_icon_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"isAutoMirrored", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#isAutoMirrored()>
pub fn AdaptiveIconDrawable::is_auto_mirrored(
  self : AdaptiveIconDrawable,
) -> Bool {
  let value = m_adaptive_icon_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__is_projected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"isProjected", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#isProjected()>
pub fn AdaptiveIconDrawable::is_projected(
  self : AdaptiveIconDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_adaptive_icon_drawable__is_projected.invoke_bool_0(self.0)
  value
}

///|
pub fn AdaptiveIconDrawable::is_projected_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_adaptive_icon_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#isStateful()>
pub fn AdaptiveIconDrawable::is_stateful(self : AdaptiveIconDrawable) -> Bool {
  let value = m_adaptive_icon_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"jumpToCurrentState", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#jumpToCurrentState()>
pub fn AdaptiveIconDrawable::jump_to_current_state(
  self : AdaptiveIconDrawable,
) -> Unit {
  m_adaptive_icon_drawable__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_adaptive_icon_drawable__monochrome : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getMonochrome", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the monochrome version of this drawable.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getMonochrome()>
pub fn AdaptiveIconDrawable::monochrome(
  self : AdaptiveIconDrawable,
) -> Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_adaptive_icon_drawable__monochrome.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
pub fn AdaptiveIconDrawable::monochrome_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_adaptive_icon_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#mutate()>
pub fn AdaptiveIconDrawable::mutate(self : AdaptiveIconDrawable) -> Drawable? {
  let value = m_adaptive_icon_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_adaptive_icon_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Constructor used to dynamically create this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#AdaptiveIconDrawable(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[T0 : IsDrawable, T1 : IsDrawable] AdaptiveIconDrawable::new(
  background_drawable : T0,
  foreground_drawable : T1,
) -> AdaptiveIconDrawable {
  let args = m_adaptive_icon_drawable__new.borrow_args(2)
  let held0 = background_drawable.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = foreground_drawable.as_drawable().as_jobject()
  args.set_obj(1, held1)
  let made = m_adaptive_icon_drawable__new.invoke_new(args)
  m_adaptive_icon_drawable__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AdaptiveIconDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdaptiveIconDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_adaptive_icon_drawable__new_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Constructor used to dynamically create this drawable.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#AdaptiveIconDrawable(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[T0 : IsDrawable, T1 : IsDrawable, T2 : IsDrawable] AdaptiveIconDrawable::new_drawable(
  background_drawable : T0?,
  foreground_drawable : T1?,
  monochrome_drawable : T2?,
) -> AdaptiveIconDrawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_adaptive_icon_drawable__new_drawable.borrow_args(3)
  let held0 = match background_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match foreground_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match monochrome_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_adaptive_icon_drawable__new_drawable.invoke_new(args)
  m_adaptive_icon_drawable__new_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => AdaptiveIconDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdaptiveIconDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AdaptiveIconDrawable::new_drawable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_adaptive_icon_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AdaptiveIconDrawable::on_bounds_change(
  self : AdaptiveIconDrawable,
  bounds : T,
) -> Unit {
  m_adaptive_icon_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#onLevelChange(int)>
pub fn AdaptiveIconDrawable::on_level_change(
  self : AdaptiveIconDrawable,
  level : Int32,
) -> Bool {
  let value = m_adaptive_icon_drawable__on_level_change.invoke_bool_i32(
    self.0,
    level,
  )
  value
}

///|
let m_adaptive_icon_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"onStateChange", b"([I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#onStateChange(int[])>
pub fn AdaptiveIconDrawable::on_state_change(
  self : AdaptiveIconDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_adaptive_icon_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
let m_adaptive_icon_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getOpacity()>
pub fn AdaptiveIconDrawable::opacity(self : AdaptiveIconDrawable) -> Int32 {
  let value = m_adaptive_icon_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_adaptive_icon_drawable__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] AdaptiveIconDrawable::schedule_drawable(
  self : AdaptiveIconDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  let args = m_adaptive_icon_drawable__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_adaptive_icon_drawable__schedule_drawable.invoke_void(self.0, args)
  m_adaptive_icon_drawable__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_adaptive_icon_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setAlpha(int)>
pub fn AdaptiveIconDrawable::set_alpha(
  self : AdaptiveIconDrawable,
  alpha : Int32,
) -> Unit {
  m_adaptive_icon_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_adaptive_icon_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setAutoMirrored", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setAutoMirrored(boolean)>
pub fn AdaptiveIconDrawable::set_auto_mirrored(
  self : AdaptiveIconDrawable,
  mirrored : Bool,
) -> Unit {
  m_adaptive_icon_drawable__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_adaptive_icon_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] AdaptiveIconDrawable::set_color_filter_color_filter(
  self : AdaptiveIconDrawable,
  color_filter : T,
) -> Unit {
  m_adaptive_icon_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setDither(boolean)>
pub fn AdaptiveIconDrawable::set_dither(
  self : AdaptiveIconDrawable,
  dither : Bool,
) -> Unit {
  m_adaptive_icon_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_adaptive_icon_drawable__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setHotspot", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setHotspot(float,%20float)>
pub fn AdaptiveIconDrawable::set_hotspot(
  self : AdaptiveIconDrawable,
  x : Float,
  y : Float,
) -> Unit {
  m_adaptive_icon_drawable__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_adaptive_icon_drawable__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setHotspotBounds", b"(IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn AdaptiveIconDrawable::set_hotspot_bounds(
  self : AdaptiveIconDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_adaptive_icon_drawable__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_adaptive_icon_drawable__set_opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setOpacity", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setOpacity(int)>
pub fn AdaptiveIconDrawable::set_opacity(
  self : AdaptiveIconDrawable,
  opacity : Int32,
) -> Unit {
  m_adaptive_icon_drawable__set_opacity.invoke_void_i32(self.0, opacity)
}

///|
let m_adaptive_icon_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AdaptiveIconDrawable::set_tint_blend_mode(
  self : AdaptiveIconDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_adaptive_icon_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn AdaptiveIconDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_adaptive_icon_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AdaptiveIconDrawable::set_tint_list(
  self : AdaptiveIconDrawable,
  tint : T,
) -> Unit {
  m_adaptive_icon_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
let m_adaptive_icon_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#setVisible(boolean,%20boolean)>
pub fn AdaptiveIconDrawable::set_visible(
  self : AdaptiveIconDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_adaptive_icon_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_adaptive_icon_drawable__set_visible.invoke_bool(self.0, args)
  m_adaptive_icon_drawable__set_visible.release_args()
  value
}

///|
let m_adaptive_icon_drawable__transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"getTransparentRegion", b"()Landroid/graphics/Region;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#getTransparentRegion()>
pub fn AdaptiveIconDrawable::transparent_region(
  self : AdaptiveIconDrawable,
) -> @AndroidGraphics.Region? {
  let value = m_adaptive_icon_drawable__transparent_region.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Region::from_jobject(obj))
  }
}

///|
let m_adaptive_icon_drawable__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AdaptiveIconDrawable", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AdaptiveIconDrawable#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] AdaptiveIconDrawable::unschedule_drawable(
  self : AdaptiveIconDrawable,
  who : T0,
  what : T1,
) -> Unit {
  m_adaptive_icon_drawable__unschedule_drawable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdaptiveIconDrawable::cast(
  obj : T,
) -> AdaptiveIconDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn AdaptiveIconDrawable::set_bounds_int_int_int_int(
  self : AdaptiveIconDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] AdaptiveIconDrawable::set_bounds(
  self : AdaptiveIconDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AdaptiveIconDrawable::copy_bounds_rect(
  self : AdaptiveIconDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn AdaptiveIconDrawable::copy_bounds(
  self : AdaptiveIconDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn AdaptiveIconDrawable::bounds(
  self : AdaptiveIconDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn AdaptiveIconDrawable::dirty_bounds(
  self : AdaptiveIconDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn AdaptiveIconDrawable::set_changing_configurations(
  self : AdaptiveIconDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn AdaptiveIconDrawable::set_filter_bitmap(
  self : AdaptiveIconDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn AdaptiveIconDrawable::is_filter_bitmap(
  self : AdaptiveIconDrawable,
) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] AdaptiveIconDrawable::set_callback(
  self : AdaptiveIconDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn AdaptiveIconDrawable::callback(
  self : AdaptiveIconDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AdaptiveIconDrawable::schedule_self(
  self : AdaptiveIconDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AdaptiveIconDrawable::unschedule_self(
  self : AdaptiveIconDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn AdaptiveIconDrawable::layout_direction(
  self : AdaptiveIconDrawable,
) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn AdaptiveIconDrawable::set_layout_direction(
  self : AdaptiveIconDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn AdaptiveIconDrawable::on_layout_direction_changed(
  self : AdaptiveIconDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AdaptiveIconDrawable::set_color_filter_int_mode(
  self : AdaptiveIconDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn AdaptiveIconDrawable::set_tint(
  self : AdaptiveIconDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AdaptiveIconDrawable::set_tint_mode(
  self : AdaptiveIconDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn AdaptiveIconDrawable::color_filter(
  self : AdaptiveIconDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn AdaptiveIconDrawable::clear_color_filter(
  self : AdaptiveIconDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn AdaptiveIconDrawable::set_state(
  self : AdaptiveIconDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn AdaptiveIconDrawable::state(
  self : AdaptiveIconDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn AdaptiveIconDrawable::current(self : AdaptiveIconDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn AdaptiveIconDrawable::set_level(
  self : AdaptiveIconDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn AdaptiveIconDrawable::level(self : AdaptiveIconDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn AdaptiveIconDrawable::is_visible(self : AdaptiveIconDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn AdaptiveIconDrawable::minimum_width(
  self : AdaptiveIconDrawable,
) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn AdaptiveIconDrawable::minimum_height(
  self : AdaptiveIconDrawable,
) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AdaptiveIconDrawable::get_padding(
  self : AdaptiveIconDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn AdaptiveIconDrawable::optical_insets(
  self : AdaptiveIconDrawable,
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
] AdaptiveIconDrawable::inflate(
  self : AdaptiveIconDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
