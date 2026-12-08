///|
/// Drawable container with only one child element.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper>
/// java: android.graphics.drawable.DrawableWrapper
pub struct DrawableWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawableWrapper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawableWrapper with fn from_jobject(obj) {
  DrawableWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawableWrapper with fn static_class_name() {
  Some(b"android/graphics/drawable/DrawableWrapper")
}

///|
pub impl Eq for DrawableWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawableWrapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawableWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawableWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawableWrapper with Eq::{equal, not_equal}

///|
pub extend DrawableWrapper with Hash::{hash_combine, hash}

///|
pub extend DrawableWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawableWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawableWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawableWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawableWrapper {
  fn as_drawable_wrapper(Self) -> DrawableWrapper
}

///|
pub impl IsDrawableWrapper for DrawableWrapper with fn as_drawable_wrapper(self) {
  self
}

///|
pub extend DrawableWrapper with IsDrawableWrapper::{as_drawable_wrapper}

///|
pub impl IsDrawable for DrawableWrapper with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend DrawableWrapper with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for DrawableWrapper with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend DrawableWrapper with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl @JavaLang.IsObject for DrawableWrapper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrawableWrapper with @JavaLang.IsObject::{as_object}

///|
let m_drawable_wrapper__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getAlpha()>
pub fn DrawableWrapper::alpha(self : DrawableWrapper) -> Int32 {
  let value = m_drawable_wrapper__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_wrapper__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] DrawableWrapper::apply_theme(
  self : DrawableWrapper,
  t : T,
) -> Unit {
  m_drawable_wrapper__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_drawable_wrapper__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#canApplyTheme()>
pub fn DrawableWrapper::can_apply_theme(self : DrawableWrapper) -> Bool {
  let value = m_drawable_wrapper__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_drawable_wrapper__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getChangingConfigurations()>
pub fn DrawableWrapper::changing_configurations(
  self : DrawableWrapper,
) -> Int32 {
  let value = m_drawable_wrapper__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_wrapper__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getColorFilter()>
pub fn DrawableWrapper::color_filter(
  self : DrawableWrapper,
) -> @AndroidGraphics.ColorFilter? {
  let value = m_drawable_wrapper__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_drawable_wrapper__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getConstantState()>
pub fn DrawableWrapper::constant_state(
  self : DrawableWrapper,
) -> Drawable_ConstantState? {
  let value = m_drawable_wrapper__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_drawable_wrapper__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] DrawableWrapper::draw(
  self : DrawableWrapper,
  canvas : T,
) -> Unit {
  m_drawable_wrapper__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_drawable_wrapper__drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getDrawable()>
pub fn DrawableWrapper::drawable(self : DrawableWrapper) -> Drawable? {
  let value = m_drawable_wrapper__drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable_wrapper__get_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getHotspotBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableWrapper::get_hotspot_bounds(
  self : DrawableWrapper,
  out_rect : T,
) -> Unit {
  m_drawable_wrapper__get_hotspot_bounds.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_drawable_wrapper__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] DrawableWrapper::get_outline(
  self : DrawableWrapper,
  outline : T,
) -> Unit {
  m_drawable_wrapper__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_drawable_wrapper__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableWrapper::get_padding(
  self : DrawableWrapper,
  padding : T,
) -> Bool {
  let value = m_drawable_wrapper__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_drawable_wrapper__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#hasFocusStateSpecified()>
pub fn DrawableWrapper::has_focus_state_specified(
  self : DrawableWrapper,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_drawable_wrapper__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn DrawableWrapper::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_drawable_wrapper__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] DrawableWrapper::inflate_theme(
  self : DrawableWrapper,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_drawable_wrapper__inflate_theme.borrow_args(4)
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
  m_drawable_wrapper__inflate_theme.invoke_void(self.0, args)
  m_drawable_wrapper__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_drawable_wrapper__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicHeight()>
pub fn DrawableWrapper::intrinsic_height(self : DrawableWrapper) -> Int32 {
  let value = m_drawable_wrapper__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_wrapper__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicWidth()>
pub fn DrawableWrapper::intrinsic_width(self : DrawableWrapper) -> Int32 {
  let value = m_drawable_wrapper__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_wrapper__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] DrawableWrapper::invalidate_drawable(
  self : DrawableWrapper,
  who : T,
) -> Unit {
  m_drawable_wrapper__invalidate_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
let m_drawable_wrapper__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#isStateful()>
pub fn DrawableWrapper::is_stateful(self : DrawableWrapper) -> Bool {
  let value = m_drawable_wrapper__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_drawable_wrapper__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"jumpToCurrentState", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#jumpToCurrentState()>
pub fn DrawableWrapper::jump_to_current_state(self : DrawableWrapper) -> Unit {
  m_drawable_wrapper__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_drawable_wrapper__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#mutate()>
pub fn DrawableWrapper::mutate(self : DrawableWrapper) -> Drawable {
  let value = m_drawable_wrapper__mutate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"<init>", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Creates a new wrapper around the specified drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#DrawableWrapper(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] DrawableWrapper::new(dr : T?) -> DrawableWrapper {
  let held0 = match dr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  let made = m_drawable_wrapper__new.invoke_new_obj(held0)
  match made {
    Some(obj) => DrawableWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DrawableWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drawable_wrapper__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableWrapper::on_bounds_change(
  self : DrawableWrapper,
  bounds : T,
) -> Unit {
  m_drawable_wrapper__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_drawable_wrapper__on_layout_direction_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"onLayoutDirectionChanged", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLayoutDirectionChanged(int)>
pub fn DrawableWrapper::on_layout_direction_changed(
  self : DrawableWrapper,
  layout_direction : Int32,
) -> Bool {
  let value = m_drawable_wrapper__on_layout_direction_changed.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
let m_drawable_wrapper__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLevelChange(int)>
pub fn DrawableWrapper::on_level_change(
  self : DrawableWrapper,
  level : Int32,
) -> Bool {
  let value = m_drawable_wrapper__on_level_change.invoke_bool_i32(self.0, level)
  value
}

///|
let m_drawable_wrapper__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onStateChange(int[])>
pub fn DrawableWrapper::on_state_change(
  self : DrawableWrapper,
  state : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_drawable_wrapper__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
let m_drawable_wrapper__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOpacity()>
pub fn DrawableWrapper::opacity(self : DrawableWrapper) -> Int32 {
  let value = m_drawable_wrapper__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_wrapper__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOpticalInsets()>
pub fn DrawableWrapper::optical_insets(
  self : DrawableWrapper,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_drawable_wrapper__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn DrawableWrapper::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable_wrapper__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] DrawableWrapper::schedule_drawable(
  self : DrawableWrapper,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  let args = m_drawable_wrapper__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_drawable_wrapper__schedule_drawable.invoke_void(self.0, args)
  m_drawable_wrapper__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_drawable_wrapper__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setAlpha(int)>
pub fn DrawableWrapper::set_alpha(
  self : DrawableWrapper,
  alpha : Int32,
) -> Unit {
  m_drawable_wrapper__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_drawable_wrapper__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] DrawableWrapper::set_color_filter_color_filter(
  self : DrawableWrapper,
  color_filter : T?,
) -> Unit {
  let held0 = match color_filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_drawable_wrapper__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_drawable_wrapper__set_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the wrapped drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] DrawableWrapper::set_drawable(
  self : DrawableWrapper,
  dr : T?,
) -> Unit {
  let held0 = match dr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_drawable_wrapper__set_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_drawable_wrapper__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setHotspot", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspot(float,%20float)>
pub fn DrawableWrapper::set_hotspot(
  self : DrawableWrapper,
  x : Float,
  y : Float,
) -> Unit {
  m_drawable_wrapper__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_drawable_wrapper__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setHotspotBounds", b"(IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn DrawableWrapper::set_hotspot_bounds(
  self : DrawableWrapper,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_drawable_wrapper__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_drawable_wrapper__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] DrawableWrapper::set_tint_blend_mode(
  self : DrawableWrapper,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_drawable_wrapper__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn DrawableWrapper::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable_wrapper__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] DrawableWrapper::set_tint_list(
  self : DrawableWrapper,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_drawable_wrapper__set_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_drawable_wrapper__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setVisible(boolean,%20boolean)>
pub fn DrawableWrapper::set_visible(
  self : DrawableWrapper,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_drawable_wrapper__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_drawable_wrapper__set_visible.invoke_bool(self.0, args)
  m_drawable_wrapper__set_visible.release_args()
  value
}

///|
let m_drawable_wrapper__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableWrapper", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] DrawableWrapper::unschedule_drawable(
  self : DrawableWrapper,
  who : T0,
  what : T1,
) -> Unit {
  m_drawable_wrapper__unschedule_drawable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DrawableWrapper::cast(
  obj : T,
) -> DrawableWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn DrawableWrapper::set_bounds_int_int_int_int(
  self : DrawableWrapper,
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
pub fn[T : @AndroidGraphics.IsRect] DrawableWrapper::set_bounds(
  self : DrawableWrapper,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableWrapper::copy_bounds_rect(
  self : DrawableWrapper,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn DrawableWrapper::copy_bounds(
  self : DrawableWrapper,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn DrawableWrapper::bounds(self : DrawableWrapper) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn DrawableWrapper::dirty_bounds(
  self : DrawableWrapper,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn DrawableWrapper::set_changing_configurations(
  self : DrawableWrapper,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn DrawableWrapper::set_dither(
  self : DrawableWrapper,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn DrawableWrapper::set_filter_bitmap(
  self : DrawableWrapper,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn DrawableWrapper::is_filter_bitmap(self : DrawableWrapper) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] DrawableWrapper::set_callback(
  self : DrawableWrapper,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn DrawableWrapper::callback(self : DrawableWrapper) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn DrawableWrapper::invalidate_self(self : DrawableWrapper) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] DrawableWrapper::schedule_self(
  self : DrawableWrapper,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] DrawableWrapper::unschedule_self(
  self : DrawableWrapper,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn DrawableWrapper::layout_direction(self : DrawableWrapper) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn DrawableWrapper::set_layout_direction(
  self : DrawableWrapper,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] DrawableWrapper::set_color_filter_int_mode(
  self : DrawableWrapper,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn DrawableWrapper::set_tint(
  self : DrawableWrapper,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] DrawableWrapper::set_tint_mode(
  self : DrawableWrapper,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn DrawableWrapper::clear_color_filter(self : DrawableWrapper) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn DrawableWrapper::is_projected(
  self : DrawableWrapper,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn DrawableWrapper::set_state(
  self : DrawableWrapper,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn DrawableWrapper::state(self : DrawableWrapper) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn DrawableWrapper::current(self : DrawableWrapper) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn DrawableWrapper::set_level(
  self : DrawableWrapper,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn DrawableWrapper::level(self : DrawableWrapper) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn DrawableWrapper::is_visible(self : DrawableWrapper) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn DrawableWrapper::set_auto_mirrored(
  self : DrawableWrapper,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn DrawableWrapper::is_auto_mirrored(self : DrawableWrapper) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn DrawableWrapper::transparent_region(
  self : DrawableWrapper,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn DrawableWrapper::minimum_width(self : DrawableWrapper) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn DrawableWrapper::minimum_height(self : DrawableWrapper) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] DrawableWrapper::inflate(
  self : DrawableWrapper,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
