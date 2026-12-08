///|
/// A Drawable object that draws primitive shapes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable>
/// java: android.graphics.drawable.ShapeDrawable
pub struct ShapeDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShapeDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShapeDrawable with fn from_jobject(obj) {
  ShapeDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShapeDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/ShapeDrawable")
}

///|
pub impl Eq for ShapeDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShapeDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShapeDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShapeDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShapeDrawable with Eq::{equal, not_equal}

///|
pub extend ShapeDrawable with Hash::{hash_combine, hash}

///|
pub extend ShapeDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for ShapeDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShapeDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShapeDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsShapeDrawable {
  fn as_shape_drawable(Self) -> ShapeDrawable
}

///|
pub impl IsShapeDrawable for ShapeDrawable with fn as_shape_drawable(self) {
  self
}

///|
pub extend ShapeDrawable with IsShapeDrawable::{as_shape_drawable}

///|
pub impl IsDrawable for ShapeDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend ShapeDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for ShapeDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShapeDrawable with @JavaLang.IsObject::{as_object}

///|
let m_shape_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getAlpha()>
pub fn ShapeDrawable::alpha(self : ShapeDrawable) -> Int32 {
  let value = m_shape_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_shape_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ShapeDrawable::apply_theme(
  self : ShapeDrawable,
  t : T,
) -> Unit {
  m_shape_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_shape_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getChangingConfigurations()>
pub fn ShapeDrawable::changing_configurations(self : ShapeDrawable) -> Int32 {
  let value = m_shape_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_shape_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getConstantState()>
pub fn ShapeDrawable::constant_state(
  self : ShapeDrawable,
) -> Drawable_ConstantState? {
  let value = m_shape_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_shape_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ShapeDrawable::draw(
  self : ShapeDrawable,
  canvas : T,
) -> Unit {
  m_shape_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_shape_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] ShapeDrawable::get_outline(
  self : ShapeDrawable,
  outline : T,
) -> Unit {
  m_shape_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_shape_drawable__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ShapeDrawable::get_padding(
  self : ShapeDrawable,
  padding : T,
) -> Bool {
  let value = m_shape_drawable__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_shape_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#hasFocusStateSpecified()>
pub fn ShapeDrawable::has_focus_state_specified(
  self : ShapeDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_shape_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn ShapeDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_shape_drawable__inflate_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"inflateTag", b"(Ljava/lang/String;Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)Z",
  false,
)

///|
/// Subclasses override this to parse custom subelements.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#inflateTag(java.lang.String,%20android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T1 : @AndroidContentRes.IsResources,
  T2 : @OrgXmlpullV1.IsXmlPullParser,
  T3 : @AndroidUtil.IsAttributeSet,
] ShapeDrawable::inflate_tag(
  self : ShapeDrawable,
  name : String,
  r : T1,
  parser : T2,
  attrs : T3,
) -> Bool {
  let args = m_shape_drawable__inflate_tag.borrow_args(4)
  args.set_string(0, name)
  let held1 = r.as_resources().as_jobject()
  args.set_obj(1, held1)
  let held2 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_shape_drawable__inflate_tag.invoke_bool(self.0, args)
  args.drop_locals()
  m_shape_drawable__inflate_tag.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_shape_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] ShapeDrawable::inflate_theme(
  self : ShapeDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_shape_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_shape_drawable__inflate_theme.invoke_void(self.0, args)
  m_shape_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_shape_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getIntrinsicHeight()>
pub fn ShapeDrawable::intrinsic_height(self : ShapeDrawable) -> Int32 {
  let value = m_shape_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_shape_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getIntrinsicWidth()>
pub fn ShapeDrawable::intrinsic_width(self : ShapeDrawable) -> Int32 {
  let value = m_shape_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_shape_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#isStateful()>
pub fn ShapeDrawable::is_stateful(self : ShapeDrawable) -> Bool {
  let value = m_shape_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_shape_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#mutate()>
pub fn ShapeDrawable::mutate(self : ShapeDrawable) -> Drawable? {
  let value = m_shape_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_shape_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"<init>", b"()V", false,
)

///|
/// ShapeDrawable constructor.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#ShapeDrawable()>
pub fn ShapeDrawable::new() -> ShapeDrawable {
  let made = m_shape_drawable__new.invoke_new_0()
  match made {
    Some(obj) => ShapeDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShapeDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_shape_drawable__new_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"<init>", b"(Landroid/graphics/drawable/shapes/Shape;)V",
  false,
)

///|
/// Creates a ShapeDrawable with a specified Shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#ShapeDrawable(android.graphics.drawable.shapes.Shape)>
pub fn[T : @AndroidGraphicsDrawableShapes.IsShape] ShapeDrawable::new_shape(
  s : T,
) -> ShapeDrawable {
  let made = m_shape_drawable__new_shape.invoke_new_obj(
    s.as_shape().as_jobject(),
  )
  match made {
    Some(obj) => ShapeDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShapeDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_shape_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ShapeDrawable::on_bounds_change(
  self : ShapeDrawable,
  bounds : T,
) -> Unit {
  m_shape_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_shape_drawable__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"onDraw", b"(Landroid/graphics/drawable/shapes/Shape;Landroid/graphics/Canvas;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Called from the drawable's draw() method after the canvas has been set to draw the shape at (0,0).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#onDraw(android.graphics.drawable.shapes.Shape,%20android.graphics.Canvas,%20android.graphics.Paint)>
pub fn[
  T0 : @AndroidGraphicsDrawableShapes.IsShape,
  T1 : @AndroidGraphics.IsCanvas,
  T2 : @AndroidGraphics.IsPaint,
] ShapeDrawable::on_draw(
  self : ShapeDrawable,
  shape : T0,
  canvas : T1,
  paint : T2,
) -> Unit {
  let args = m_shape_drawable__on_draw.borrow_args(3)
  let held0 = shape.as_shape().as_jobject()
  args.set_obj(0, held0)
  let held1 = canvas.as_canvas().as_jobject()
  args.set_obj(1, held1)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_shape_drawable__on_draw.invoke_void(self.0, args)
  m_shape_drawable__on_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_shape_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#onStateChange(int[])>
pub fn ShapeDrawable::on_state_change(
  self : ShapeDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_shape_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_shape_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getOpacity()>
pub fn ShapeDrawable::opacity(self : ShapeDrawable) -> Int32 {
  let value = m_shape_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_shape_drawable__paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getPaint", b"()Landroid/graphics/Paint;",
  false,
)

///|
/// Returns the Paint used to draw the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getPaint()>
pub fn ShapeDrawable::paint(self : ShapeDrawable) -> @AndroidGraphics.Paint? {
  let value = m_shape_drawable__paint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Paint::from_jobject(obj))
  }
}

///|
let m_shape_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Set the alpha level for this drawable [0..255].
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setAlpha(int)>
pub fn ShapeDrawable::set_alpha(self : ShapeDrawable, alpha : Int32) -> Unit {
  m_shape_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_shape_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] ShapeDrawable::set_color_filter(
  self : ShapeDrawable,
  color_filter : T,
) -> Unit {
  m_shape_drawable__set_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_shape_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setDither(boolean)>
pub fn ShapeDrawable::set_dither(self : ShapeDrawable, dither : Bool) -> Unit {
  m_shape_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_shape_drawable__set_intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setIntrinsicHeight", b"(I)V", false,
)

///|
/// Sets the intrinsic (default) height for this shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setIntrinsicHeight(int)>
pub fn ShapeDrawable::set_intrinsic_height(
  self : ShapeDrawable,
  height : Int32,
) -> Unit {
  m_shape_drawable__set_intrinsic_height.invoke_void_i32(self.0, height)
}

///|
let m_shape_drawable__set_intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setIntrinsicWidth", b"(I)V", false,
)

///|
/// Sets the intrinsic (default) width for this shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setIntrinsicWidth(int)>
pub fn ShapeDrawable::set_intrinsic_width(
  self : ShapeDrawable,
  width : Int32,
) -> Unit {
  m_shape_drawable__set_intrinsic_width.invoke_void_i32(self.0, width)
}

///|
let m_shape_drawable__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setPadding", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Sets padding for this shape, defined by a Rect object.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ShapeDrawable::set_padding(
  self : ShapeDrawable,
  padding : T,
) -> Unit {
  m_shape_drawable__set_padding.invoke_void_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
}

///|
let m_shape_drawable__set_padding_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setPadding", b"(IIII)V", false,
)

///|
/// Sets padding for the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setPadding(int,%20int,%20int,%20int)>
pub fn ShapeDrawable::set_padding_int_int_int_int(
  self : ShapeDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_shape_drawable__set_padding_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_shape_drawable__set_shader_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setShaderFactory", b"(Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;)V",
  false,
)

///|
/// Sets a ShaderFactory to which requests for a `android.graphics.Shader` object will be made.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setShaderFactory(android.graphics.drawable.ShapeDrawable.ShaderFactory)>
pub fn[T : IsShapeDrawable_ShaderFactory] ShapeDrawable::set_shader_factory(
  self : ShapeDrawable,
  fact : T,
) -> Unit {
  m_shape_drawable__set_shader_factory.invoke_void_obj(
    self.0,
    fact.as_shape_drawable_shader_factory().as_jobject(),
  )
}

///|
let m_shape_drawable__set_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setShape", b"(Landroid/graphics/drawable/shapes/Shape;)V",
  false,
)

///|
/// Sets the Shape of this ShapeDrawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setShape(android.graphics.drawable.shapes.Shape)>
pub fn[T : @AndroidGraphicsDrawableShapes.IsShape] ShapeDrawable::set_shape(
  self : ShapeDrawable,
  s : T,
) -> Unit {
  m_shape_drawable__set_shape.invoke_void_obj(self.0, s.as_shape().as_jobject())
}

///|
let m_shape_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ShapeDrawable::set_tint_blend_mode(
  self : ShapeDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_shape_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn ShapeDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_shape_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ShapeDrawable::set_tint_list(
  self : ShapeDrawable,
  tint : T,
) -> Unit {
  m_shape_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
let m_shape_drawable__shader_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getShaderFactory", b"()Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;",
  false,
)

///|
/// Returns the ShaderFactory used by this ShapeDrawable for requesting a `android.graphics.Shader`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getShaderFactory()>
pub fn ShapeDrawable::shader_factory(
  self : ShapeDrawable,
) -> ShapeDrawable_ShaderFactory? {
  let value = m_shape_drawable__shader_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ShapeDrawable_ShaderFactory::from_jobject(obj))
  }
}

///|
let m_shape_drawable__shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable", b"getShape", b"()Landroid/graphics/drawable/shapes/Shape;",
  false,
)

///|
/// Returns the Shape of this ShapeDrawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getShape()>
pub fn ShapeDrawable::shape(
  self : ShapeDrawable,
) -> @AndroidGraphicsDrawableShapes.Shape? {
  let value = m_shape_drawable__shape.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawableShapes.Shape::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ShapeDrawable::cast(
  obj : T,
) -> ShapeDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn ShapeDrawable::set_bounds_int_int_int_int(
  self : ShapeDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] ShapeDrawable::set_bounds(
  self : ShapeDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ShapeDrawable::copy_bounds_rect(
  self : ShapeDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn ShapeDrawable::copy_bounds(
  self : ShapeDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn ShapeDrawable::bounds(self : ShapeDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn ShapeDrawable::dirty_bounds(
  self : ShapeDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn ShapeDrawable::set_changing_configurations(
  self : ShapeDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn ShapeDrawable::set_filter_bitmap(
  self : ShapeDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn ShapeDrawable::is_filter_bitmap(self : ShapeDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] ShapeDrawable::set_callback(
  self : ShapeDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn ShapeDrawable::callback(self : ShapeDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn ShapeDrawable::invalidate_self(self : ShapeDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ShapeDrawable::schedule_self(
  self : ShapeDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ShapeDrawable::unschedule_self(
  self : ShapeDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn ShapeDrawable::layout_direction(self : ShapeDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn ShapeDrawable::set_layout_direction(
  self : ShapeDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn ShapeDrawable::on_layout_direction_changed(
  self : ShapeDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ShapeDrawable::set_color_filter_int_mode(
  self : ShapeDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn ShapeDrawable::set_tint(
  self : ShapeDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ShapeDrawable::set_tint_mode(
  self : ShapeDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn ShapeDrawable::color_filter(
  self : ShapeDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn ShapeDrawable::clear_color_filter(self : ShapeDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn ShapeDrawable::set_hotspot(
  self : ShapeDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn ShapeDrawable::set_hotspot_bounds(
  self : ShapeDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] ShapeDrawable::get_hotspot_bounds(
  self : ShapeDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn ShapeDrawable::is_projected(
  self : ShapeDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn ShapeDrawable::set_state(
  self : ShapeDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn ShapeDrawable::state(self : ShapeDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn ShapeDrawable::jump_to_current_state(self : ShapeDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn ShapeDrawable::current(self : ShapeDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn ShapeDrawable::set_level(self : ShapeDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn ShapeDrawable::level(self : ShapeDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn ShapeDrawable::set_visible(
  self : ShapeDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn ShapeDrawable::is_visible(self : ShapeDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn ShapeDrawable::set_auto_mirrored(
  self : ShapeDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn ShapeDrawable::is_auto_mirrored(self : ShapeDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn ShapeDrawable::can_apply_theme(self : ShapeDrawable) -> Bool {
  self.as_drawable().can_apply_theme()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn ShapeDrawable::transparent_region(
  self : ShapeDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn ShapeDrawable::on_level_change(
  self : ShapeDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn ShapeDrawable::minimum_width(self : ShapeDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn ShapeDrawable::minimum_height(self : ShapeDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn ShapeDrawable::optical_insets(
  self : ShapeDrawable,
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
] ShapeDrawable::inflate(
  self : ShapeDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
