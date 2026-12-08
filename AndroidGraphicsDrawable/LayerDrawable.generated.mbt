///|
/// A Drawable that manages an array of other Drawables.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable>
/// java: android.graphics.drawable.LayerDrawable
pub struct LayerDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayerDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayerDrawable with fn from_jobject(obj) {
  LayerDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayerDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/LayerDrawable")
}

///|
pub impl Eq for LayerDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayerDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayerDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayerDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayerDrawable with Eq::{equal, not_equal}

///|
pub extend LayerDrawable with Hash::{hash_combine, hash}

///|
pub extend LayerDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for LayerDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayerDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayerDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayerDrawable {
  fn as_layer_drawable(Self) -> LayerDrawable
}

///|
pub impl IsLayerDrawable for LayerDrawable with fn as_layer_drawable(self) {
  self
}

///|
pub extend LayerDrawable with IsLayerDrawable::{as_layer_drawable}

///|
pub impl IsDrawable for LayerDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend LayerDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for LayerDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend LayerDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl @JavaLang.IsObject for LayerDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayerDrawable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#INSET_UNDEFINED>
pub const LayerDrawable_INSET_UNDEFINED : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#PADDING_MODE_NEST>
pub const LayerDrawable_PADDING_MODE_NEST : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#PADDING_MODE_STACK>
pub const LayerDrawable_PADDING_MODE_STACK : Int32 = 1

///|
let m_layer_drawable__add_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"addLayer", b"(Landroid/graphics/drawable/Drawable;)I",
  false,
)

///|
/// Adds a new layer containing the specified `drawable` to the end of the layer list and returns its index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#addLayer(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] LayerDrawable::add_layer(
  self : LayerDrawable,
  dr : T,
) -> Int32 {
  let value = m_layer_drawable__add_layer.invoke_i32_obj(
    self.0,
    dr.as_drawable().as_jobject(),
  )
  value
}

///|
let m_layer_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getAlpha()>
pub fn LayerDrawable::alpha(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] LayerDrawable::apply_theme(
  self : LayerDrawable,
  t : T,
) -> Unit {
  m_layer_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_layer_drawable__bottom_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getBottomPadding", b"()I", false,
)

///|
/// Returns the bottom padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getBottomPadding()>
pub fn LayerDrawable::bottom_padding(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__bottom_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#canApplyTheme()>
pub fn LayerDrawable::can_apply_theme(self : LayerDrawable) -> Bool {
  let value = m_layer_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_layer_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getChangingConfigurations()>
pub fn LayerDrawable::changing_configurations(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getConstantState()>
pub fn LayerDrawable::constant_state(
  self : LayerDrawable,
) -> Drawable_ConstantState? {
  let value = m_layer_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_layer_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] LayerDrawable::draw(
  self : LayerDrawable,
  canvas : T,
) -> Unit {
  m_layer_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_layer_drawable__end_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getEndPadding", b"()I", false,
)

///|
/// Returns the end padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getEndPadding()>
pub fn LayerDrawable::end_padding(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__end_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__find_drawable_by_layer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"findDrawableByLayerId", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Looks for a layer with the given ID and returns its `Drawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#findDrawableByLayerId(int)>
pub fn LayerDrawable::find_drawable_by_layer_id(
  self : LayerDrawable,
  id : Int32,
) -> Drawable? {
  let value = m_layer_drawable__find_drawable_by_layer_id.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_layer_drawable__find_index_by_layer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"findIndexByLayerId", b"(I)I", false,
)

///|
/// Returns the layer with the specified `id`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#findIndexByLayerId(int)>
pub fn LayerDrawable::find_index_by_layer_id(
  self : LayerDrawable,
  id : Int32,
) -> Int32 {
  let value = m_layer_drawable__find_index_by_layer_id.invoke_i32_i32(
    self.0,
    id,
  )
  value
}

///|
let m_layer_drawable__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the drawable for the layer at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getDrawable(int)>
pub fn LayerDrawable::get_drawable(
  self : LayerDrawable,
  index : Int32,
) -> Drawable? {
  let value = m_layer_drawable__get_drawable.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_layer_drawable__get_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getHotspotBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LayerDrawable::get_hotspot_bounds(
  self : LayerDrawable,
  out_rect : T,
) -> Unit {
  m_layer_drawable__get_hotspot_bounds.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_layer_drawable__get_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getId", b"(I)I", false,
)

///|
/// Returns the ID of the specified layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getId(int)>
pub fn LayerDrawable::get_id(self : LayerDrawable, index : Int32) -> Int32 {
  let value = m_layer_drawable__get_id.invoke_i32_i32(self.0, index)
  value
}

///|
let m_layer_drawable__get_layer_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerGravity", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerGravity(int)>
pub fn LayerDrawable::get_layer_gravity(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_gravity.invoke_i32_i32(self.0, index)
  value
}

///|
let m_layer_drawable__get_layer_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerHeight", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerHeight(int)>
pub fn LayerDrawable::get_layer_height(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_height.invoke_i32_i32(self.0, index)
  value
}

///|
let m_layer_drawable__get_layer_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerInsetBottom", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetBottom(int)>
pub fn LayerDrawable::get_layer_inset_bottom(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_inset_bottom.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_layer_drawable__get_layer_inset_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerInsetEnd", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetEnd(int)>
pub fn LayerDrawable::get_layer_inset_end(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_inset_end.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_layer_drawable__get_layer_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerInsetLeft", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetLeft(int)>
pub fn LayerDrawable::get_layer_inset_left(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_inset_left.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_layer_drawable__get_layer_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerInsetRight", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetRight(int)>
pub fn LayerDrawable::get_layer_inset_right(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_inset_right.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_layer_drawable__get_layer_inset_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerInsetStart", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetStart(int)>
pub fn LayerDrawable::get_layer_inset_start(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_inset_start.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_layer_drawable__get_layer_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerInsetTop", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerInsetTop(int)>
pub fn LayerDrawable::get_layer_inset_top(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_inset_top.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_layer_drawable__get_layer_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLayerWidth", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLayerWidth(int)>
pub fn LayerDrawable::get_layer_width(
  self : LayerDrawable,
  index : Int32,
) -> Int32 {
  let value = m_layer_drawable__get_layer_width.invoke_i32_i32(self.0, index)
  value
}

///|
let m_layer_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Populates outline with the first available (non-empty) layer outline.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] LayerDrawable::get_outline(
  self : LayerDrawable,
  outline : T,
) -> Unit {
  m_layer_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_layer_drawable__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LayerDrawable::get_padding(
  self : LayerDrawable,
  padding : T,
) -> Bool {
  let value = m_layer_drawable__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_layer_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#hasFocusStateSpecified()>
pub fn LayerDrawable::has_focus_state_specified(
  self : LayerDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_layer_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn LayerDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_layer_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] LayerDrawable::inflate_theme(
  self : LayerDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_layer_drawable__inflate_theme.borrow_args(4)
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
  m_layer_drawable__inflate_theme.invoke_void(self.0, args)
  m_layer_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_layer_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getIntrinsicHeight()>
pub fn LayerDrawable::intrinsic_height(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getIntrinsicWidth()>
pub fn LayerDrawable::intrinsic_width(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] LayerDrawable::invalidate_drawable(
  self : LayerDrawable,
  who : T,
) -> Unit {
  m_layer_drawable__invalidate_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
let m_layer_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"isAutoMirrored", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isAutoMirrored()>
pub fn LayerDrawable::is_auto_mirrored(self : LayerDrawable) -> Bool {
  let value = m_layer_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_layer_drawable__is_projected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"isProjected", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isProjected()>
pub fn LayerDrawable::is_projected(
  self : LayerDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_layer_drawable__is_projected.invoke_bool_0(self.0)
  value
}

///|
pub fn LayerDrawable::is_projected_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_layer_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#isStateful()>
pub fn LayerDrawable::is_stateful(self : LayerDrawable) -> Bool {
  let value = m_layer_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_layer_drawable__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"jumpToCurrentState", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#jumpToCurrentState()>
pub fn LayerDrawable::jump_to_current_state(self : LayerDrawable) -> Unit {
  m_layer_drawable__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_layer_drawable__left_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getLeftPadding", b"()I", false,
)

///|
/// Returns the left padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getLeftPadding()>
pub fn LayerDrawable::left_padding(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__left_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#mutate()>
pub fn LayerDrawable::mutate(self : LayerDrawable) -> Drawable? {
  let value = m_layer_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_layer_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"<init>", b"([Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Creates a new layer drawable with the list of specified layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#LayerDrawable(android.graphics.drawable.Drawable[])>
pub fn LayerDrawable::new(
  layers : @JniRuntime.JObjectArray[Drawable],
) -> LayerDrawable {
  let made = m_layer_drawable__new.invoke_new_obj(layers.as_jobject())
  match made {
    Some(obj) => LayerDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayerDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layer_drawable__number_of_layers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getNumberOfLayers", b"()I", false,
)

///|
/// Returns the number of layers contained within this layer drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getNumberOfLayers()>
pub fn LayerDrawable::number_of_layers(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__number_of_layers.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LayerDrawable::on_bounds_change(
  self : LayerDrawable,
  bounds : T,
) -> Unit {
  m_layer_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_layer_drawable__on_layout_direction_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"onLayoutDirectionChanged", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onLayoutDirectionChanged(int)>
pub fn LayerDrawable::on_layout_direction_changed(
  self : LayerDrawable,
  layout_direction : Int32,
) -> Bool {
  let value = m_layer_drawable__on_layout_direction_changed.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
let m_layer_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onLevelChange(int)>
pub fn LayerDrawable::on_level_change(
  self : LayerDrawable,
  level : Int32,
) -> Bool {
  let value = m_layer_drawable__on_level_change.invoke_bool_i32(self.0, level)
  value
}

///|
let m_layer_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#onStateChange(int[])>
pub fn LayerDrawable::on_state_change(
  self : LayerDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_layer_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
let m_layer_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getOpacity()>
pub fn LayerDrawable::opacity(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__padding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getPaddingMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getPaddingMode()>
pub fn LayerDrawable::padding_mode(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__padding_mode.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__right_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getRightPadding", b"()I", false,
)

///|
/// Returns the right padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getRightPadding()>
pub fn LayerDrawable::right_padding(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__right_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] LayerDrawable::schedule_drawable(
  self : LayerDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  let args = m_layer_drawable__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_layer_drawable__schedule_drawable.invoke_void(self.0, args)
  m_layer_drawable__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_layer_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setAlpha(int)>
pub fn LayerDrawable::set_alpha(self : LayerDrawable, alpha : Int32) -> Unit {
  m_layer_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_layer_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setAutoMirrored", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setAutoMirrored(boolean)>
pub fn LayerDrawable::set_auto_mirrored(
  self : LayerDrawable,
  mirrored : Bool,
) -> Unit {
  m_layer_drawable__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_layer_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] LayerDrawable::set_color_filter(
  self : LayerDrawable,
  color_filter : T,
) -> Unit {
  m_layer_drawable__set_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_layer_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDither(boolean)>
pub fn LayerDrawable::set_dither(self : LayerDrawable, dither : Bool) -> Unit {
  m_layer_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_layer_drawable__set_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setDrawable", b"(ILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the drawable for the layer at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] LayerDrawable::set_drawable(
  self : LayerDrawable,
  index : Int32,
  drawable : T,
) -> Unit {
  m_layer_drawable__set_drawable.invoke_void_i32_obj(
    self.0,
    index,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_layer_drawable__set_drawable_by_layer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setDrawableByLayerId", b"(ILandroid/graphics/drawable/Drawable;)Z",
  false,
)

///|
/// Replaces the `Drawable` for the layer with the given id.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setDrawableByLayerId(int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] LayerDrawable::set_drawable_by_layer_id(
  self : LayerDrawable,
  id : Int32,
  drawable : T,
) -> Bool {
  let args = m_layer_drawable__set_drawable_by_layer_id.borrow_args(2)
  args.set_i32(0, id)
  let held1 = drawable.as_drawable().as_jobject()
  args.set_obj(1, held1)
  let value = m_layer_drawable__set_drawable_by_layer_id.invoke_bool(
    self.0,
    args,
  )
  m_layer_drawable__set_drawable_by_layer_id.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_layer_drawable__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setHotspot", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setHotspot(float,%20float)>
pub fn LayerDrawable::set_hotspot(
  self : LayerDrawable,
  x : Float,
  y : Float,
) -> Unit {
  m_layer_drawable__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_layer_drawable__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setHotspotBounds", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn LayerDrawable::set_hotspot_bounds(
  self : LayerDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_layer_drawable__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_layer_drawable__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setId", b"(II)V", false,
)

///|
/// Sets the ID of a layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setId(int,%20int)>
pub fn LayerDrawable::set_id(
  self : LayerDrawable,
  index : Int32,
  id : Int32,
) -> Unit {
  m_layer_drawable__set_id.invoke_void_i32_i32(self.0, index, id)
}

///|
let m_layer_drawable__set_layer_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerGravity", b"(II)V", false,
)

///|
/// Sets the gravity used to position or stretch the specified layer within its container.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerGravity(int,%20int)>
pub fn LayerDrawable::set_layer_gravity(
  self : LayerDrawable,
  index : Int32,
  gravity : Int32,
) -> Unit {
  m_layer_drawable__set_layer_gravity.invoke_void_i32_i32(
    self.0,
    index,
    gravity,
  )
}

///|
let m_layer_drawable__set_layer_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerHeight", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerHeight(int,%20int)>
pub fn LayerDrawable::set_layer_height(
  self : LayerDrawable,
  index : Int32,
  h : Int32,
) -> Unit {
  m_layer_drawable__set_layer_height.invoke_void_i32_i32(self.0, index, h)
}

///|
let m_layer_drawable__set_layer_inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInset", b"(IIIII)V", false,
)

///|
/// Specifies the insets in pixels for the drawable at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInset(int,%20int,%20int,%20int,%20int)>
pub fn LayerDrawable::set_layer_inset(
  self : LayerDrawable,
  index : Int32,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  let args = m_layer_drawable__set_layer_inset.borrow_args(5)
  args.set_i32(0, index)
  args.set_i32(1, l)
  args.set_i32(2, t)
  args.set_i32(3, r)
  args.set_i32(4, b)
  m_layer_drawable__set_layer_inset.invoke_void(self.0, args)
  m_layer_drawable__set_layer_inset.release_args()
}

///|
let m_layer_drawable__set_layer_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetBottom", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetBottom(int,%20int)>
pub fn LayerDrawable::set_layer_inset_bottom(
  self : LayerDrawable,
  index : Int32,
  b : Int32,
) -> Unit {
  m_layer_drawable__set_layer_inset_bottom.invoke_void_i32_i32(self.0, index, b)
}

///|
let m_layer_drawable__set_layer_inset_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetEnd", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetEnd(int,%20int)>
pub fn LayerDrawable::set_layer_inset_end(
  self : LayerDrawable,
  index : Int32,
  e : Int32,
) -> Unit {
  m_layer_drawable__set_layer_inset_end.invoke_void_i32_i32(self.0, index, e)
}

///|
let m_layer_drawable__set_layer_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetLeft", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetLeft(int,%20int)>
pub fn LayerDrawable::set_layer_inset_left(
  self : LayerDrawable,
  index : Int32,
  l : Int32,
) -> Unit {
  m_layer_drawable__set_layer_inset_left.invoke_void_i32_i32(self.0, index, l)
}

///|
let m_layer_drawable__set_layer_inset_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetRelative", b"(IIIII)V",
  false,
)

///|
/// Specifies the relative insets in pixels for the drawable at the specified index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetRelative(int,%20int,%20int,%20int,%20int)>
pub fn LayerDrawable::set_layer_inset_relative(
  self : LayerDrawable,
  index : Int32,
  s : Int32,
  t : Int32,
  e : Int32,
  b : Int32,
) -> Unit {
  let args = m_layer_drawable__set_layer_inset_relative.borrow_args(5)
  args.set_i32(0, index)
  args.set_i32(1, s)
  args.set_i32(2, t)
  args.set_i32(3, e)
  args.set_i32(4, b)
  m_layer_drawable__set_layer_inset_relative.invoke_void(self.0, args)
  m_layer_drawable__set_layer_inset_relative.release_args()
}

///|
let m_layer_drawable__set_layer_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetRight", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetRight(int,%20int)>
pub fn LayerDrawable::set_layer_inset_right(
  self : LayerDrawable,
  index : Int32,
  r : Int32,
) -> Unit {
  m_layer_drawable__set_layer_inset_right.invoke_void_i32_i32(self.0, index, r)
}

///|
let m_layer_drawable__set_layer_inset_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetStart", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetStart(int,%20int)>
pub fn LayerDrawable::set_layer_inset_start(
  self : LayerDrawable,
  index : Int32,
  s : Int32,
) -> Unit {
  m_layer_drawable__set_layer_inset_start.invoke_void_i32_i32(self.0, index, s)
}

///|
let m_layer_drawable__set_layer_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerInsetTop", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerInsetTop(int,%20int)>
pub fn LayerDrawable::set_layer_inset_top(
  self : LayerDrawable,
  index : Int32,
  t : Int32,
) -> Unit {
  m_layer_drawable__set_layer_inset_top.invoke_void_i32_i32(self.0, index, t)
}

///|
let m_layer_drawable__set_layer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerSize", b"(III)V", false,
)

///|
/// Sets an explicit size for the specified layer.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerSize(int,%20int,%20int)>
pub fn LayerDrawable::set_layer_size(
  self : LayerDrawable,
  index : Int32,
  w : Int32,
  h : Int32,
) -> Unit {
  let args = m_layer_drawable__set_layer_size.borrow_args(3)
  args.set_i32(0, index)
  args.set_i32(1, w)
  args.set_i32(2, h)
  m_layer_drawable__set_layer_size.invoke_void(self.0, args)
  m_layer_drawable__set_layer_size.release_args()
}

///|
let m_layer_drawable__set_layer_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setLayerWidth", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setLayerWidth(int,%20int)>
pub fn LayerDrawable::set_layer_width(
  self : LayerDrawable,
  index : Int32,
  w : Int32,
) -> Unit {
  m_layer_drawable__set_layer_width.invoke_void_i32_i32(self.0, index, w)
}

///|
let m_layer_drawable__set_opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setOpacity", b"(I)V", false,
)

///|
/// Sets the opacity of this drawable directly instead of collecting the states from the layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setOpacity(int)>
pub fn LayerDrawable::set_opacity(
  self : LayerDrawable,
  opacity : Int32,
) -> Unit {
  m_layer_drawable__set_opacity.invoke_void_i32(self.0, opacity)
}

///|
let m_layer_drawable__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setPadding", b"(IIII)V", false,
)

///|
/// Sets the absolute padding.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPadding(int,%20int,%20int,%20int)>
pub fn LayerDrawable::set_padding(
  self : LayerDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_layer_drawable__set_padding.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_layer_drawable__set_padding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setPaddingMode", b"(I)V", false,
)

///|
/// Specifies how layer padding should affect the bounds of subsequent layers.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPaddingMode(int)>
pub fn LayerDrawable::set_padding_mode(
  self : LayerDrawable,
  mode : Int32,
) -> Unit {
  m_layer_drawable__set_padding_mode.invoke_void_i32(self.0, mode)
}

///|
let m_layer_drawable__set_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setPaddingRelative", b"(IIII)V",
  false,
)

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn LayerDrawable::set_padding_relative(
  self : LayerDrawable,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  m_layer_drawable__set_padding_relative.invoke_void_i32_i32_i32_i32(
    self.0,
    start,
    top,
    end,
    bottom,
  )
}

///|
let m_layer_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] LayerDrawable::set_tint_blend_mode(
  self : LayerDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_layer_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn LayerDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_layer_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] LayerDrawable::set_tint_list(
  self : LayerDrawable,
  tint : T,
) -> Unit {
  m_layer_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
let m_layer_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#setVisible(boolean,%20boolean)>
pub fn LayerDrawable::set_visible(
  self : LayerDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_layer_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_layer_drawable__set_visible.invoke_bool(self.0, args)
  m_layer_drawable__set_visible.release_args()
  value
}

///|
let m_layer_drawable__start_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getStartPadding", b"()I", false,
)

///|
/// Returns the start padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getStartPadding()>
pub fn LayerDrawable::start_padding(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__start_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__top_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"getTopPadding", b"()I", false,
)

///|
/// Returns the top padding in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#getTopPadding()>
pub fn LayerDrawable::top_padding(self : LayerDrawable) -> Int32 {
  let value = m_layer_drawable__top_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layer_drawable__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LayerDrawable", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LayerDrawable#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] LayerDrawable::unschedule_drawable(
  self : LayerDrawable,
  who : T0,
  what : T1,
) -> Unit {
  m_layer_drawable__unschedule_drawable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LayerDrawable::cast(
  obj : T,
) -> LayerDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn LayerDrawable::set_bounds_int_int_int_int(
  self : LayerDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] LayerDrawable::set_bounds(
  self : LayerDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LayerDrawable::copy_bounds_rect(
  self : LayerDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn LayerDrawable::copy_bounds(
  self : LayerDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn LayerDrawable::bounds(self : LayerDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn LayerDrawable::dirty_bounds(
  self : LayerDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn LayerDrawable::set_changing_configurations(
  self : LayerDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn LayerDrawable::set_filter_bitmap(
  self : LayerDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn LayerDrawable::is_filter_bitmap(self : LayerDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] LayerDrawable::set_callback(
  self : LayerDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn LayerDrawable::callback(self : LayerDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn LayerDrawable::invalidate_self(self : LayerDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] LayerDrawable::schedule_self(
  self : LayerDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] LayerDrawable::unschedule_self(
  self : LayerDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn LayerDrawable::layout_direction(self : LayerDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn LayerDrawable::set_layout_direction(
  self : LayerDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] LayerDrawable::set_color_filter_int_mode(
  self : LayerDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn LayerDrawable::set_tint(
  self : LayerDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] LayerDrawable::set_tint_mode(
  self : LayerDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn LayerDrawable::color_filter(
  self : LayerDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn LayerDrawable::clear_color_filter(self : LayerDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn LayerDrawable::set_state(
  self : LayerDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn LayerDrawable::state(self : LayerDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn LayerDrawable::current(self : LayerDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn LayerDrawable::set_level(self : LayerDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn LayerDrawable::level(self : LayerDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn LayerDrawable::is_visible(self : LayerDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn LayerDrawable::transparent_region(
  self : LayerDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn LayerDrawable::minimum_width(self : LayerDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn LayerDrawable::minimum_height(self : LayerDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn LayerDrawable::optical_insets(
  self : LayerDrawable,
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
] LayerDrawable::inflate(
  self : LayerDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
