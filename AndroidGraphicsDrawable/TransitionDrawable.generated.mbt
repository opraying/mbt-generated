///|
/// An extension of LayerDrawables that is intended to cross-fade between the first and second layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable>
/// java: android.graphics.drawable.TransitionDrawable
pub struct TransitionDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransitionDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransitionDrawable with fn from_jobject(obj) {
  TransitionDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransitionDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/TransitionDrawable")
}

///|
pub impl Eq for TransitionDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransitionDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransitionDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransitionDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransitionDrawable with Eq::{equal, not_equal}

///|
pub extend TransitionDrawable with Hash::{hash_combine, hash}

///|
pub extend TransitionDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for TransitionDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransitionDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransitionDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransitionDrawable {
  fn as_transition_drawable(Self) -> TransitionDrawable
}

///|
pub impl IsTransitionDrawable for TransitionDrawable with fn as_transition_drawable(
  self,
) {
  self
}

///|
pub extend TransitionDrawable with IsTransitionDrawable::{
  as_transition_drawable,
}

///|
pub impl IsDrawable for TransitionDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend TransitionDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for TransitionDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend TransitionDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsLayerDrawable for TransitionDrawable with fn as_layer_drawable(self) {
  LayerDrawable::from_jobject(self.0)
}

///|
pub extend TransitionDrawable with IsLayerDrawable::{as_layer_drawable}

///|
pub impl @JavaLang.IsObject for TransitionDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TransitionDrawable with @JavaLang.IsObject::{as_object}

///|
let m_transition_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TransitionDrawable::draw(
  self : TransitionDrawable,
  canvas : T,
) -> Unit {
  m_transition_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_transition_drawable__is_cross_fade_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"isCrossFadeEnabled", b"()Z",
  false,
)

///|
/// Indicates whether the cross fade is enabled for this transition.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#isCrossFadeEnabled()>
pub fn TransitionDrawable::is_cross_fade_enabled(
  self : TransitionDrawable,
) -> Bool {
  let value = m_transition_drawable__is_cross_fade_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_transition_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"<init>", b"([Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Create a new transition drawable with the specified list of layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#TransitionDrawable(android.graphics.drawable.Drawable[])>
pub fn TransitionDrawable::new(
  layers : @JniRuntime.JObjectArray[Drawable],
) -> TransitionDrawable {
  let made = m_transition_drawable__new.invoke_new_obj(layers.as_jobject())
  match made {
    Some(obj) => TransitionDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TransitionDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_transition_drawable__reset_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"resetTransition", b"()V", false,
)

///|
/// Show only the first layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#resetTransition()>
pub fn TransitionDrawable::reset_transition(self : TransitionDrawable) -> Unit {
  m_transition_drawable__reset_transition.invoke_void_0(self.0)
}

///|
let m_transition_drawable__reverse_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"reverseTransition", b"(I)V",
  false,
)

///|
/// Reverses the transition, picking up where the transition currently is.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#reverseTransition(int)>
pub fn TransitionDrawable::reverse_transition(
  self : TransitionDrawable,
  duration : Int32,
) -> Unit {
  m_transition_drawable__reverse_transition.invoke_void_i32(self.0, duration)
}

///|
let m_transition_drawable__set_cross_fade_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"setCrossFadeEnabled", b"(Z)V",
  false,
)

///|
/// Enables or disables the cross fade of the drawables.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#setCrossFadeEnabled(boolean)>
pub fn TransitionDrawable::set_cross_fade_enabled(
  self : TransitionDrawable,
  enabled : Bool,
) -> Unit {
  m_transition_drawable__set_cross_fade_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_transition_drawable__start_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/TransitionDrawable", b"startTransition", b"(I)V", false,
)

///|
/// Begin the second layer on top of the first layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/TransitionDrawable#startTransition(int)>
pub fn TransitionDrawable::start_transition(
  self : TransitionDrawable,
  duration_millis : Int32,
) -> Unit {
  m_transition_drawable__start_transition.invoke_void_i32(
    self.0,
    duration_millis,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TransitionDrawable::cast(
  obj : T,
) -> TransitionDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] TransitionDrawable::inflate_theme(
  self : TransitionDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  self.as_layer_drawable().inflate_theme(r, parser, attrs, theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] TransitionDrawable::apply_theme(
  self : TransitionDrawable,
  t : T,
) -> Unit {
  self.as_layer_drawable().apply_theme(t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#canApplyTheme()>
pub fn TransitionDrawable::can_apply_theme(self : TransitionDrawable) -> Bool {
  self.as_layer_drawable().can_apply_theme()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isProjected()>
pub fn TransitionDrawable::is_projected(
  self : TransitionDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_layer_drawable().is_projected()
}

///|
/// Adds a new layer containing the specified `drawable` to the end of the layer list and returns its index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#addLayer(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] TransitionDrawable::add_layer(
  self : TransitionDrawable,
  dr : T,
) -> Int32 {
  self.as_layer_drawable().add_layer(dr)
}

///|
/// Looks for a layer with the given ID and returns its `Drawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#findDrawableByLayerId(int)>
pub fn TransitionDrawable::find_drawable_by_layer_id(
  self : TransitionDrawable,
  id : Int32,
) -> Drawable? {
  self.as_layer_drawable().find_drawable_by_layer_id(id)
}

///|
/// Sets the ID of a layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setId(int,%20int)>
pub fn TransitionDrawable::set_id(
  self : TransitionDrawable,
  index : Int32,
  id : Int32,
) -> Unit {
  self.as_layer_drawable().set_id(index, id)
}

///|
/// Returns the ID of the specified layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getId(int)>
pub fn TransitionDrawable::get_id(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_id(index)
}

///|
/// Returns the number of layers contained within this layer drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getNumberOfLayers()>
pub fn TransitionDrawable::number_of_layers(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().number_of_layers()
}

///|
/// Replaces the `Drawable` for the layer with the given id.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDrawableByLayerId(int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] TransitionDrawable::set_drawable_by_layer_id(
  self : TransitionDrawable,
  id : Int32,
  drawable : T,
) -> Bool {
  self.as_layer_drawable().set_drawable_by_layer_id(id, drawable)
}

///|
/// Returns the layer with the specified `id`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#findIndexByLayerId(int)>
pub fn TransitionDrawable::find_index_by_layer_id(
  self : TransitionDrawable,
  id : Int32,
) -> Int32 {
  self.as_layer_drawable().find_index_by_layer_id(id)
}

///|
/// Sets the drawable for the layer at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] TransitionDrawable::set_drawable(
  self : TransitionDrawable,
  index : Int32,
  drawable : T,
) -> Unit {
  self.as_layer_drawable().set_drawable(index, drawable)
}

///|
/// Returns the drawable for the layer at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getDrawable(int)>
pub fn TransitionDrawable::get_drawable(
  self : TransitionDrawable,
  index : Int32,
) -> Drawable? {
  self.as_layer_drawable().get_drawable(index)
}

///|
/// Sets an explicit size for the specified layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerSize(int,%20int,%20int)>
pub fn TransitionDrawable::set_layer_size(
  self : TransitionDrawable,
  index : Int32,
  w : Int32,
  h : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_size(index, w, h)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerWidth(int,%20int)>
pub fn TransitionDrawable::set_layer_width(
  self : TransitionDrawable,
  index : Int32,
  w : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_width(index, w)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerWidth(int)>
pub fn TransitionDrawable::get_layer_width(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_width(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerHeight(int,%20int)>
pub fn TransitionDrawable::set_layer_height(
  self : TransitionDrawable,
  index : Int32,
  h : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_height(index, h)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerHeight(int)>
pub fn TransitionDrawable::get_layer_height(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_height(index)
}

///|
/// Sets the gravity used to position or stretch the specified layer within its container.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerGravity(int,%20int)>
pub fn TransitionDrawable::set_layer_gravity(
  self : TransitionDrawable,
  index : Int32,
  gravity : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_gravity(index, gravity)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerGravity(int)>
pub fn TransitionDrawable::get_layer_gravity(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_gravity(index)
}

///|
/// Specifies the insets in pixels for the drawable at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInset(int,%20int,%20int,%20int,%20int)>
pub fn TransitionDrawable::set_layer_inset(
  self : TransitionDrawable,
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
pub fn TransitionDrawable::set_layer_inset_relative(
  self : TransitionDrawable,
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
pub fn TransitionDrawable::set_layer_inset_left(
  self : TransitionDrawable,
  index : Int32,
  l : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_left(index, l)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetLeft(int)>
pub fn TransitionDrawable::get_layer_inset_left(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_left(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetRight(int,%20int)>
pub fn TransitionDrawable::set_layer_inset_right(
  self : TransitionDrawable,
  index : Int32,
  r : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_right(index, r)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetRight(int)>
pub fn TransitionDrawable::get_layer_inset_right(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_right(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetTop(int,%20int)>
pub fn TransitionDrawable::set_layer_inset_top(
  self : TransitionDrawable,
  index : Int32,
  t : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_top(index, t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetTop(int)>
pub fn TransitionDrawable::get_layer_inset_top(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_top(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetBottom(int,%20int)>
pub fn TransitionDrawable::set_layer_inset_bottom(
  self : TransitionDrawable,
  index : Int32,
  b : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_bottom(index, b)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetBottom(int)>
pub fn TransitionDrawable::get_layer_inset_bottom(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_bottom(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetStart(int,%20int)>
pub fn TransitionDrawable::set_layer_inset_start(
  self : TransitionDrawable,
  index : Int32,
  s : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_start(index, s)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetStart(int)>
pub fn TransitionDrawable::get_layer_inset_start(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_start(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetEnd(int,%20int)>
pub fn TransitionDrawable::set_layer_inset_end(
  self : TransitionDrawable,
  index : Int32,
  e : Int32,
) -> Unit {
  self.as_layer_drawable().set_layer_inset_end(index, e)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetEnd(int)>
pub fn TransitionDrawable::get_layer_inset_end(
  self : TransitionDrawable,
  index : Int32,
) -> Int32 {
  self.as_layer_drawable().get_layer_inset_end(index)
}

///|
/// Specifies how layer padding should affect the bounds of subsequent layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPaddingMode(int)>
pub fn TransitionDrawable::set_padding_mode(
  self : TransitionDrawable,
  mode : Int32,
) -> Unit {
  self.as_layer_drawable().set_padding_mode(mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getPaddingMode()>
pub fn TransitionDrawable::padding_mode(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().padding_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] TransitionDrawable::invalidate_drawable(
  self : TransitionDrawable,
  who : T,
) -> Unit {
  self.as_layer_drawable().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] TransitionDrawable::schedule_drawable(
  self : TransitionDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_layer_drawable().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] TransitionDrawable::unschedule_drawable(
  self : TransitionDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_layer_drawable().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getChangingConfigurations()>
pub fn TransitionDrawable::changing_configurations(
  self : TransitionDrawable,
) -> Int32 {
  self.as_layer_drawable().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TransitionDrawable::get_padding(
  self : TransitionDrawable,
  padding : T,
) -> Bool {
  self.as_layer_drawable().get_padding(padding)
}

///|
/// Sets the absolute padding.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPadding(int,%20int,%20int,%20int)>
pub fn TransitionDrawable::set_padding(
  self : TransitionDrawable,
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
pub fn TransitionDrawable::set_padding_relative(
  self : TransitionDrawable,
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
pub fn TransitionDrawable::left_padding(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().left_padding()
}

///|
/// Returns the right padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getRightPadding()>
pub fn TransitionDrawable::right_padding(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().right_padding()
}

///|
/// Returns the start padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getStartPadding()>
pub fn TransitionDrawable::start_padding(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().start_padding()
}

///|
/// Returns the end padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getEndPadding()>
pub fn TransitionDrawable::end_padding(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().end_padding()
}

///|
/// Returns the top padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getTopPadding()>
pub fn TransitionDrawable::top_padding(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().top_padding()
}

///|
/// Returns the bottom padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getBottomPadding()>
pub fn TransitionDrawable::bottom_padding(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().bottom_padding()
}

///|
/// Populates outline with the first available (non-empty) layer outline.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] TransitionDrawable::get_outline(
  self : TransitionDrawable,
  outline : T,
) -> Unit {
  self.as_layer_drawable().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setHotspot(float,%20float)>
pub fn TransitionDrawable::set_hotspot(
  self : TransitionDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_layer_drawable().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn TransitionDrawable::set_hotspot_bounds(
  self : TransitionDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_layer_drawable().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TransitionDrawable::get_hotspot_bounds(
  self : TransitionDrawable,
  out_rect : T,
) -> Unit {
  self.as_layer_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setVisible(boolean,%20boolean)>
pub fn TransitionDrawable::set_visible(
  self : TransitionDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_layer_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDither(boolean)>
pub fn TransitionDrawable::set_dither(
  self : TransitionDrawable,
  dither : Bool,
) -> Unit {
  self.as_layer_drawable().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setAlpha(int)>
pub fn TransitionDrawable::set_alpha(
  self : TransitionDrawable,
  alpha : Int32,
) -> Unit {
  self.as_layer_drawable().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getAlpha()>
pub fn TransitionDrawable::alpha(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] TransitionDrawable::set_color_filter(
  self : TransitionDrawable,
  color_filter : T,
) -> Unit {
  self.as_layer_drawable().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TransitionDrawable::set_tint_list(
  self : TransitionDrawable,
  tint : T,
) -> Unit {
  self.as_layer_drawable().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TransitionDrawable::set_tint_blend_mode(
  self : TransitionDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_layer_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Sets the opacity of this drawable directly instead of collecting the states from the layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setOpacity(int)>
pub fn TransitionDrawable::set_opacity(
  self : TransitionDrawable,
  opacity : Int32,
) -> Unit {
  self.as_layer_drawable().set_opacity(opacity)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getOpacity()>
pub fn TransitionDrawable::opacity(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().opacity()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setAutoMirrored(boolean)>
pub fn TransitionDrawable::set_auto_mirrored(
  self : TransitionDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_layer_drawable().set_auto_mirrored(mirrored)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isAutoMirrored()>
pub fn TransitionDrawable::is_auto_mirrored(self : TransitionDrawable) -> Bool {
  self.as_layer_drawable().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#jumpToCurrentState()>
pub fn TransitionDrawable::jump_to_current_state(
  self : TransitionDrawable,
) -> Unit {
  self.as_layer_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isStateful()>
pub fn TransitionDrawable::is_stateful(self : TransitionDrawable) -> Bool {
  self.as_layer_drawable().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#hasFocusStateSpecified()>
pub fn TransitionDrawable::has_focus_state_specified(
  self : TransitionDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_layer_drawable().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onStateChange(int[])>
pub fn TransitionDrawable::on_state_change(
  self : TransitionDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_layer_drawable().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onLevelChange(int)>
pub fn TransitionDrawable::on_level_change(
  self : TransitionDrawable,
  level : Int32,
) -> Bool {
  self.as_layer_drawable().on_level_change(level)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TransitionDrawable::on_bounds_change(
  self : TransitionDrawable,
  bounds : T,
) -> Unit {
  self.as_layer_drawable().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getIntrinsicWidth()>
pub fn TransitionDrawable::intrinsic_width(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getIntrinsicHeight()>
pub fn TransitionDrawable::intrinsic_height(self : TransitionDrawable) -> Int32 {
  self.as_layer_drawable().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getConstantState()>
pub fn TransitionDrawable::constant_state(
  self : TransitionDrawable,
) -> Drawable_ConstantState? {
  self.as_layer_drawable().constant_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#mutate()>
pub fn TransitionDrawable::mutate(self : TransitionDrawable) -> Drawable? {
  self.as_layer_drawable().mutate()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onLayoutDirectionChanged(int)>
pub fn TransitionDrawable::on_layout_direction_changed(
  self : TransitionDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_layer_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn TransitionDrawable::set_bounds_int_int_int_int(
  self : TransitionDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] TransitionDrawable::set_bounds(
  self : TransitionDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TransitionDrawable::copy_bounds_rect(
  self : TransitionDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn TransitionDrawable::copy_bounds(
  self : TransitionDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn TransitionDrawable::bounds(
  self : TransitionDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn TransitionDrawable::dirty_bounds(
  self : TransitionDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn TransitionDrawable::set_changing_configurations(
  self : TransitionDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn TransitionDrawable::set_filter_bitmap(
  self : TransitionDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn TransitionDrawable::is_filter_bitmap(self : TransitionDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] TransitionDrawable::set_callback(
  self : TransitionDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn TransitionDrawable::callback(
  self : TransitionDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn TransitionDrawable::invalidate_self(self : TransitionDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] TransitionDrawable::schedule_self(
  self : TransitionDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TransitionDrawable::unschedule_self(
  self : TransitionDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn TransitionDrawable::layout_direction(self : TransitionDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn TransitionDrawable::set_layout_direction(
  self : TransitionDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TransitionDrawable::set_color_filter_int_mode(
  self : TransitionDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn TransitionDrawable::set_tint(
  self : TransitionDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TransitionDrawable::set_tint_mode(
  self : TransitionDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn TransitionDrawable::color_filter(
  self : TransitionDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn TransitionDrawable::clear_color_filter(
  self : TransitionDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn TransitionDrawable::set_state(
  self : TransitionDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn TransitionDrawable::state(
  self : TransitionDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn TransitionDrawable::current(self : TransitionDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn TransitionDrawable::set_level(
  self : TransitionDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn TransitionDrawable::level(self : TransitionDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn TransitionDrawable::is_visible(self : TransitionDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn TransitionDrawable::transparent_region(
  self : TransitionDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn TransitionDrawable::minimum_width(self : TransitionDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn TransitionDrawable::minimum_height(self : TransitionDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn TransitionDrawable::optical_insets(
  self : TransitionDrawable,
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
] TransitionDrawable::inflate(
  self : TransitionDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
