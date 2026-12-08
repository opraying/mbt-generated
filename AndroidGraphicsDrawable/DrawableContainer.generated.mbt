///|
/// A helper class that contains several `Drawable`s and selects which one to use.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer>
/// java: android.graphics.drawable.DrawableContainer
pub struct DrawableContainer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawableContainer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawableContainer with fn from_jobject(obj) {
  DrawableContainer(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawableContainer with fn static_class_name() {
  Some(b"android/graphics/drawable/DrawableContainer")
}

///|
pub impl Eq for DrawableContainer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawableContainer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawableContainer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawableContainer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawableContainer with Eq::{equal, not_equal}

///|
pub extend DrawableContainer with Hash::{hash_combine, hash}

///|
pub extend DrawableContainer with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawableContainer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawableContainer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawableContainer with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawableContainer {
  fn as_drawable_container(Self) -> DrawableContainer
}

///|
pub impl IsDrawableContainer for DrawableContainer with fn as_drawable_container(
  self,
) {
  self
}

///|
pub extend DrawableContainer with IsDrawableContainer::{as_drawable_container}

///|
pub impl IsDrawable for DrawableContainer with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend DrawableContainer with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for DrawableContainer with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend DrawableContainer with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl @JavaLang.IsObject for DrawableContainer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrawableContainer with @JavaLang.IsObject::{as_object}

///|
let m_drawable_container__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getAlpha()>
pub fn DrawableContainer::alpha(self : DrawableContainer) -> Int32 {
  let value = m_drawable_container__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] DrawableContainer::apply_theme(
  self : DrawableContainer,
  theme : T,
) -> Unit {
  m_drawable_container__apply_theme.invoke_void_obj(
    self.0,
    theme.as_resources_theme().as_jobject(),
  )
}

///|
let m_drawable_container__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#canApplyTheme()>
pub fn DrawableContainer::can_apply_theme(self : DrawableContainer) -> Bool {
  let value = m_drawable_container__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_drawable_container__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getChangingConfigurations()>
pub fn DrawableContainer::changing_configurations(
  self : DrawableContainer,
) -> Int32 {
  let value = m_drawable_container__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getConstantState()>
pub fn DrawableContainer::constant_state(
  self : DrawableContainer,
) -> Drawable_ConstantState? {
  let value = m_drawable_container__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_drawable_container__current : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getCurrent", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getCurrent()>
pub fn DrawableContainer::current(self : DrawableContainer) -> Drawable? {
  let value = m_drawable_container__current.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable_container__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] DrawableContainer::draw(
  self : DrawableContainer,
  canvas : T,
) -> Unit {
  m_drawable_container__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_drawable_container__get_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getHotspotBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableContainer::get_hotspot_bounds(
  self : DrawableContainer,
  out_rect : T,
) -> Unit {
  m_drawable_container__get_hotspot_bounds.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_drawable_container__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] DrawableContainer::get_outline(
  self : DrawableContainer,
  outline : T,
) -> Unit {
  m_drawable_container__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_drawable_container__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableContainer::get_padding(
  self : DrawableContainer,
  padding : T,
) -> Bool {
  let value = m_drawable_container__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_drawable_container__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#hasFocusStateSpecified()>
pub fn DrawableContainer::has_focus_state_specified(
  self : DrawableContainer,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_drawable_container__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn DrawableContainer::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_drawable_container__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getIntrinsicHeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicHeight()>
pub fn DrawableContainer::intrinsic_height(self : DrawableContainer) -> Int32 {
  let value = m_drawable_container__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicWidth()>
pub fn DrawableContainer::intrinsic_width(self : DrawableContainer) -> Int32 {
  let value = m_drawable_container__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] DrawableContainer::invalidate_drawable(
  self : DrawableContainer,
  who : T,
) -> Unit {
  m_drawable_container__invalidate_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
let m_drawable_container__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"isAutoMirrored", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isAutoMirrored()>
pub fn DrawableContainer::is_auto_mirrored(self : DrawableContainer) -> Bool {
  let value = m_drawable_container__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_drawable_container__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isStateful()>
pub fn DrawableContainer::is_stateful(self : DrawableContainer) -> Bool {
  let value = m_drawable_container__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_drawable_container__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"jumpToCurrentState", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#jumpToCurrentState()>
pub fn DrawableContainer::jump_to_current_state(
  self : DrawableContainer,
) -> Unit {
  m_drawable_container__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_drawable_container__minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getMinimumHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumHeight()>
pub fn DrawableContainer::minimum_height(self : DrawableContainer) -> Int32 {
  let value = m_drawable_container__minimum_height.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getMinimumWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumWidth()>
pub fn DrawableContainer::minimum_width(self : DrawableContainer) -> Int32 {
  let value = m_drawable_container__minimum_width.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#mutate()>
pub fn DrawableContainer::mutate(self : DrawableContainer) -> Drawable? {
  let value = m_drawable_container__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable_container__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#DrawableContainer()>
pub fn DrawableContainer::new() -> DrawableContainer {
  let made = m_drawable_container__new.invoke_new_0()
  match made {
    Some(obj) => DrawableContainer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DrawableContainer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drawable_container__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableContainer::on_bounds_change(
  self : DrawableContainer,
  bounds : T,
) -> Unit {
  m_drawable_container__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_drawable_container__on_layout_direction_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"onLayoutDirectionChanged", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLayoutDirectionChanged(int)>
pub fn DrawableContainer::on_layout_direction_changed(
  self : DrawableContainer,
  layout_direction : Int32,
) -> Bool {
  let value = m_drawable_container__on_layout_direction_changed.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
let m_drawable_container__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLevelChange(int)>
pub fn DrawableContainer::on_level_change(
  self : DrawableContainer,
  level : Int32,
) -> Bool {
  let value = m_drawable_container__on_level_change.invoke_bool_i32(
    self.0,
    level,
  )
  value
}

///|
let m_drawable_container__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onStateChange(int[])>
pub fn DrawableContainer::on_state_change(
  self : DrawableContainer,
  state : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_drawable_container__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
let m_drawable_container__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpacity()>
pub fn DrawableContainer::opacity(self : DrawableContainer) -> Int32 {
  let value = m_drawable_container__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_drawable_container__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpticalInsets()>
pub fn DrawableContainer::optical_insets(
  self : DrawableContainer,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_drawable_container__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn DrawableContainer::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable_container__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] DrawableContainer::schedule_drawable(
  self : DrawableContainer,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  let args = m_drawable_container__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_drawable_container__schedule_drawable.invoke_void(self.0, args)
  m_drawable_container__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_drawable_container__select_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"selectDrawable", b"(I)Z", false,
)

///|
/// Sets the currently displayed drawable by index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#selectDrawable(int)>
pub fn DrawableContainer::select_drawable(
  self : DrawableContainer,
  index : Int32,
) -> Bool {
  let value = m_drawable_container__select_drawable.invoke_bool_i32(
    self.0,
    index,
  )
  value
}

///|
let m_drawable_container__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAlpha(int)>
pub fn DrawableContainer::set_alpha(
  self : DrawableContainer,
  alpha : Int32,
) -> Unit {
  m_drawable_container__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_drawable_container__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setAutoMirrored", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAutoMirrored(boolean)>
pub fn DrawableContainer::set_auto_mirrored(
  self : DrawableContainer,
  mirrored : Bool,
) -> Unit {
  m_drawable_container__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_drawable_container__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] DrawableContainer::set_color_filter(
  self : DrawableContainer,
  color_filter : T,
) -> Unit {
  m_drawable_container__set_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_drawable_container__set_constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setConstantState", b"(Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setConstantState(android.graphics.drawable.DrawableContainer.DrawableContainerState)>
pub fn[T : IsDrawableContainer_DrawableContainerState] DrawableContainer::set_constant_state(
  self : DrawableContainer,
  state : T,
) -> Unit {
  m_drawable_container__set_constant_state.invoke_void_obj(
    self.0,
    state.as_drawable_container_drawable_container_state().as_jobject(),
  )
}

///|
let m_drawable_container__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setDither(boolean)>
pub fn DrawableContainer::set_dither(
  self : DrawableContainer,
  dither : Bool,
) -> Unit {
  m_drawable_container__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_drawable_container__set_enter_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setEnterFadeDuration", b"(I)V",
  false,
)

///|
/// Change the global fade duration when a new drawable is entering the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setEnterFadeDuration(int)>
pub fn DrawableContainer::set_enter_fade_duration(
  self : DrawableContainer,
  ms : Int32,
) -> Unit {
  m_drawable_container__set_enter_fade_duration.invoke_void_i32(self.0, ms)
}

///|
let m_drawable_container__set_exit_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setExitFadeDuration", b"(I)V",
  false,
)

///|
/// Change the global fade duration when a new drawable is leaving the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setExitFadeDuration(int)>
pub fn DrawableContainer::set_exit_fade_duration(
  self : DrawableContainer,
  ms : Int32,
) -> Unit {
  m_drawable_container__set_exit_fade_duration.invoke_void_i32(self.0, ms)
}

///|
let m_drawable_container__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setHotspot", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspot(float,%20float)>
pub fn DrawableContainer::set_hotspot(
  self : DrawableContainer,
  x : Float,
  y : Float,
) -> Unit {
  m_drawable_container__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_drawable_container__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setHotspotBounds", b"(IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn DrawableContainer::set_hotspot_bounds(
  self : DrawableContainer,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_drawable_container__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_drawable_container__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] DrawableContainer::set_tint_blend_mode(
  self : DrawableContainer,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_drawable_container__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn DrawableContainer::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable_container__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] DrawableContainer::set_tint_list(
  self : DrawableContainer,
  tint : T,
) -> Unit {
  m_drawable_container__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
let m_drawable_container__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setVisible(boolean,%20boolean)>
pub fn DrawableContainer::set_visible(
  self : DrawableContainer,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_drawable_container__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_drawable_container__set_visible.invoke_bool(self.0, args)
  m_drawable_container__set_visible.release_args()
  value
}

///|
let m_drawable_container__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] DrawableContainer::unschedule_drawable(
  self : DrawableContainer,
  who : T0,
  what : T1,
) -> Unit {
  m_drawable_container__unschedule_drawable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DrawableContainer::cast(
  obj : T,
) -> DrawableContainer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn DrawableContainer::set_bounds_int_int_int_int(
  self : DrawableContainer,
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
pub fn[T : @AndroidGraphics.IsRect] DrawableContainer::set_bounds(
  self : DrawableContainer,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DrawableContainer::copy_bounds_rect(
  self : DrawableContainer,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn DrawableContainer::copy_bounds(
  self : DrawableContainer,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn DrawableContainer::bounds(
  self : DrawableContainer,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn DrawableContainer::dirty_bounds(
  self : DrawableContainer,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn DrawableContainer::set_changing_configurations(
  self : DrawableContainer,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn DrawableContainer::set_filter_bitmap(
  self : DrawableContainer,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn DrawableContainer::is_filter_bitmap(self : DrawableContainer) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] DrawableContainer::set_callback(
  self : DrawableContainer,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn DrawableContainer::callback(
  self : DrawableContainer,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn DrawableContainer::invalidate_self(self : DrawableContainer) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] DrawableContainer::schedule_self(
  self : DrawableContainer,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] DrawableContainer::unschedule_self(
  self : DrawableContainer,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn DrawableContainer::layout_direction(self : DrawableContainer) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn DrawableContainer::set_layout_direction(
  self : DrawableContainer,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] DrawableContainer::set_color_filter_int_mode(
  self : DrawableContainer,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn DrawableContainer::set_tint(
  self : DrawableContainer,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] DrawableContainer::set_tint_mode(
  self : DrawableContainer,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn DrawableContainer::color_filter(
  self : DrawableContainer,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn DrawableContainer::clear_color_filter(self : DrawableContainer) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn DrawableContainer::is_projected(
  self : DrawableContainer,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn DrawableContainer::set_state(
  self : DrawableContainer,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn DrawableContainer::state(
  self : DrawableContainer,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn DrawableContainer::set_level(
  self : DrawableContainer,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn DrawableContainer::level(self : DrawableContainer) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn DrawableContainer::is_visible(self : DrawableContainer) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn DrawableContainer::transparent_region(
  self : DrawableContainer,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] DrawableContainer::inflate(
  self : DrawableContainer,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}

///|
/// Inflate this Drawable from an XML resource optionally styled by a theme.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] DrawableContainer::inflate_theme(
  self : DrawableContainer,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate_theme(r, parser, attrs, theme)
}
