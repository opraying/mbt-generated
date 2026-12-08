///|
/// A Drawable is a general abstraction for "something that can be drawn." Most often you will deal with Drawable as the type of resource retrieved for drawing things to the screen; the
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable>
/// java: android.graphics.drawable.Drawable
pub struct Drawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Drawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Drawable with fn from_jobject(obj) {
  Drawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Drawable with fn static_class_name() {
  Some(b"android/graphics/drawable/Drawable")
}

///|
pub impl Eq for Drawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Drawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Drawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Drawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Drawable with Eq::{equal, not_equal}

///|
pub extend Drawable with Hash::{hash_combine, hash}

///|
pub extend Drawable with Show::{output, to_string}

///|
pub impl @debug.Debug for Drawable with fn to_repr(self) {
  @debug.Repr::opaque_("Drawable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Drawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawable {
  fn as_drawable(Self) -> Drawable
}

///|
pub impl IsDrawable for Drawable with fn as_drawable(self) {
  self
}

///|
pub extend Drawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for Drawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Drawable with @JavaLang.IsObject::{as_object}

///|
let m_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getAlpha", b"()I", false,
)

///|
/// Gets the current alpha value for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getAlpha()>
pub fn Drawable::alpha(self : Drawable) -> Int32 {
  let value = m_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Applies the specified theme to this Drawable and its children.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] Drawable::apply_theme(
  self : Drawable,
  t : T,
) -> Unit {
  m_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_drawable__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn Drawable::bounds(self : Drawable) -> @AndroidGraphics.Rect {
  let value = m_drawable__bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_drawable__callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getCallback", b"()Landroid/graphics/drawable/Drawable$Callback;",
  false,
)

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn Drawable::callback(self : Drawable) -> Drawable_Callback? {
  let value = m_drawable__callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_Callback::from_jobject(obj))
  }
}

///|
let m_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn Drawable::can_apply_theme(self : Drawable) -> Bool {
  let value = m_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getChangingConfigurations", b"()I", false,
)

///|
/// Return a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getChangingConfigurations()>
pub fn Drawable::changing_configurations(self : Drawable) -> Int32 {
  let value = m_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__clear_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"clearColorFilter", b"()V", false,
)

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn Drawable::clear_color_filter(self : Drawable) -> Unit {
  m_drawable__clear_color_filter.invoke_void_0(self.0)
}

///|
let m_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn Drawable::color_filter(self : Drawable) -> @AndroidGraphics.ColorFilter? {
  let value = m_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Return a `ConstantState` instance that holds the shared state of this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getConstantState()>
pub fn Drawable::constant_state(self : Drawable) -> Drawable_ConstantState? {
  let value = m_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_drawable__copy_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"copyBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn Drawable::copy_bounds(self : Drawable) -> @AndroidGraphics.Rect {
  let value = m_drawable__copy_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_drawable__copy_bounds_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"copyBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Drawable::copy_bounds_rect(
  self : Drawable,
  bounds : T,
) -> Unit {
  m_drawable__copy_bounds_rect.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_drawable__create_from_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromPath", b"(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from file path name.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromPath(java.lang.String)>
pub fn Drawable::create_from_path(path_name : String) -> Drawable? {
  let args = m_drawable__create_from_path.borrow_args(1)
  args.set_string(0, path_name)
  let value = m_drawable__create_from_path.invoke_static_obj(args)
  args.drop_locals()
  m_drawable__create_from_path.release_args()
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable__create_from_resource_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromResourceStream", b"(Landroid/content/res/Resources;Landroid/util/TypedValue;Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from an inputstream, using the given resources and value to determine density information.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromResourceStream(android.content.res.Resources,%20android.util.TypedValue,%20java.io.InputStream,%20java.lang.String)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidUtil.IsTypedValue,
  T2 : @JavaIo.IsInputStream,
] Drawable::create_from_resource_stream(
  res : T0?,
  value : T1?,
  is_ : T2?,
  src_name : String?,
) -> Drawable? {
  let args = m_drawable__create_from_resource_stream.borrow_args(4)
  let held0 = match res {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typed_value().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match is_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string_opt(3, src_name)
  let value = m_drawable__create_from_resource_stream.invoke_static_obj(args)
  args.drop_locals()
  m_drawable__create_from_resource_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable__create_from_resource_stream_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromResourceStream", b"(Landroid/content/res/Resources;Landroid/util/TypedValue;Ljava/io/InputStream;Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from an inputstream, using the given resources and value to determine density information.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromResourceStream(android.content.res.Resources,%20android.util.TypedValue,%20java.io.InputStream,%20java.lang.String,%20android.graphics.BitmapFactory.Options)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidUtil.IsTypedValue,
  T2 : @JavaIo.IsInputStream,
  T4 : @AndroidGraphics.IsBitmapFactory_Options,
] Drawable::create_from_resource_stream_options(
  res : T0?,
  value : T1?,
  is_ : T2?,
  src_name : String?,
  opts : T4?,
) -> Drawable? {
  let args = m_drawable__create_from_resource_stream_options.borrow_args(5)
  let held0 = match res {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typed_value().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match is_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string_opt(3, src_name)
  let held4 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap_factory_options().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_drawable__create_from_resource_stream_options.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_drawable__create_from_resource_stream_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable__create_from_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromStream", b"(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from an inputstream
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromStream(java.io.InputStream,%20java.lang.String)>
pub fn[T : @JavaIo.IsInputStream] Drawable::create_from_stream(
  is_ : T?,
  src_name : String?,
) -> Drawable? {
  let args = m_drawable__create_from_stream.borrow_args(2)
  let held0 = match is_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, src_name)
  let value = m_drawable__create_from_stream.invoke_static_obj(args)
  args.drop_locals()
  m_drawable__create_from_stream.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable__create_from_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromXml", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from an XML document.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromXml(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @OrgXmlpullV1.IsXmlPullParser] Drawable::create_from_xml(
  r : T0,
  parser : T1,
) -> Drawable raise @JniRuntime.JniError {
  let args = m_drawable__create_from_xml.borrow_args(2)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let value = m_drawable__create_from_xml.invoke_static_obj(args)
  m_drawable__create_from_xml.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable__create_from_xml_inner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromXmlInner", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create from inside an XML document.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromXmlInner(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] Drawable::create_from_xml_inner(
  r : T0,
  parser : T1,
  attrs : T2,
) -> Drawable raise @JniRuntime.JniError {
  let args = m_drawable__create_from_xml_inner.borrow_args(3)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_drawable__create_from_xml_inner.invoke_static_obj(args)
  m_drawable__create_from_xml_inner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable__create_from_xml_inner_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromXmlInner", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from inside an XML document using an optional `Theme`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromXmlInner(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] Drawable::create_from_xml_inner_theme(
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Drawable raise @JniRuntime.JniError {
  let args = m_drawable__create_from_xml_inner_theme.borrow_args(4)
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
  let value = m_drawable__create_from_xml_inner_theme.invoke_static_obj(args)
  m_drawable__create_from_xml_inner_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable__create_from_xml_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"createFromXml", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a drawable from an XML document using an optional `Theme`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#createFromXml(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidContentRes.IsResources_Theme,
] Drawable::create_from_xml_theme(
  r : T0,
  parser : T1,
  theme : T2?,
) -> Drawable raise @JniRuntime.JniError {
  let args = m_drawable__create_from_xml_theme.borrow_args(3)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_drawable__create_from_xml_theme.invoke_static_obj(args)
  m_drawable__create_from_xml_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable__current : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getCurrent", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn Drawable::current(self : Drawable) -> Drawable {
  let value = m_drawable__current.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable__dirty_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getDirtyBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn Drawable::dirty_bounds(self : Drawable) -> @AndroidGraphics.Rect {
  let value = m_drawable__dirty_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Draw in its bounds (set via setBounds) respecting optional effects such as alpha (set via setAlpha) and color filter (set via setColorFilter).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] Drawable::draw(
  self : Drawable,
  canvas : T,
) -> Unit {
  m_drawable__draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_drawable__get_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getHotspotBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Populates `outRect` with the hotspot bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Drawable::get_hotspot_bounds(
  self : Drawable,
  out_rect : T,
) -> Unit {
  m_drawable__get_hotspot_bounds.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] Drawable::get_outline(
  self : Drawable,
  outline : T,
) -> Unit {
  m_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_drawable__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Drawable::get_padding(
  self : Drawable,
  padding : T,
) -> Bool {
  let value = m_drawable__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"hasFocusStateSpecified", b"()Z", false,
)

///|
/// Indicates whether this drawable has at least one state spec explicitly specifying `android.R.attr#state_focused`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#hasFocusStateSpecified()>
pub fn Drawable::has_focus_state_specified(
  self : Drawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn Drawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_drawable__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] Drawable::inflate(
  self : Drawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_drawable__inflate.borrow_args(3)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  m_drawable__inflate.invoke_void(self.0, args)
  m_drawable__inflate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Inflate this Drawable from an XML resource optionally styled by a theme.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] Drawable::inflate_theme(
  self : Drawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_drawable__inflate_theme.borrow_args(4)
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
  m_drawable__inflate_theme.invoke_void(self.0, args)
  m_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Returns the drawable's intrinsic height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicHeight()>
pub fn Drawable::intrinsic_height(self : Drawable) -> Int32 {
  let value = m_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Returns the drawable's intrinsic width.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicWidth()>
pub fn Drawable::intrinsic_width(self : Drawable) -> Int32 {
  let value = m_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__invalidate_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"invalidateSelf", b"()V", false,
)

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn Drawable::invalidate_self(self : Drawable) -> Unit {
  m_drawable__invalidate_self.invoke_void_0(self.0)
}

///|
let m_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"isAutoMirrored", b"()Z", false,
)

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn Drawable::is_auto_mirrored(self : Drawable) -> Bool {
  let value = m_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_drawable__is_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"isFilterBitmap", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn Drawable::is_filter_bitmap(self : Drawable) -> Bool {
  let value = m_drawable__is_filter_bitmap.invoke_bool_0(self.0)
  value
}

///|
let m_drawable__is_projected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"isProjected", b"()Z", false,
)

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn Drawable::is_projected(
  self : Drawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_drawable__is_projected.invoke_bool_0(self.0)
  value
}

///|
pub fn Drawable::is_projected_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"isStateful", b"()Z", false,
)

///|
/// Indicates whether this drawable will change its appearance based on state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isStateful()>
pub fn Drawable::is_stateful(self : Drawable) -> Bool {
  let value = m_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_drawable__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"isVisible", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn Drawable::is_visible(self : Drawable) -> Bool {
  let value = m_drawable__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_drawable__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"jumpToCurrentState", b"()V", false,
)

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn Drawable::jump_to_current_state(self : Drawable) -> Unit {
  m_drawable__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_drawable__layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getLayoutDirection", b"()I", false,
)

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn Drawable::layout_direction(self : Drawable) -> Int32 {
  let value = m_drawable__layout_direction.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getLevel", b"()I", false,
)

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn Drawable::level(self : Drawable) -> Int32 {
  let value = m_drawable__level.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getMinimumHeight", b"()I", false,
)

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn Drawable::minimum_height(self : Drawable) -> Int32 {
  let value = m_drawable__minimum_height.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getMinimumWidth", b"()I", false,
)

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn Drawable::minimum_width(self : Drawable) -> Int32 {
  let value = m_drawable__minimum_width.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Make this drawable mutable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#mutate()>
pub fn Drawable::mutate(self : Drawable) -> Drawable {
  let value = m_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#Drawable()>
pub fn Drawable::new() -> Drawable {
  let made = m_drawable__new.invoke_new_0()
  match made {
    Some(obj) => Drawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Override this in your subclass to change appearance if you vary based on the bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Drawable::on_bounds_change(
  self : Drawable,
  bounds : T,
) -> Unit {
  m_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_drawable__on_layout_direction_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"onLayoutDirectionChanged", b"(I)Z", false,
)

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn Drawable::on_layout_direction_changed(
  self : Drawable,
  layout_direction : Int32,
) -> Bool {
  let value = m_drawable__on_layout_direction_changed.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
let m_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn Drawable::on_level_change(self : Drawable, level : Int32) -> Bool {
  let value = m_drawable__on_level_change.invoke_bool_i32(self.0, level)
  value
}

///|
let m_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Override this in your subclass to change appearance if you recognize the specified state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onStateChange(int[])>
pub fn Drawable::on_state_change(
  self : Drawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state.as_jobject(),
  )
  value
}

///|
let m_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getOpacity", b"()I", false,
)

///|
/// Return the opacity/transparency of this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpacity()>
pub fn Drawable::opacity(self : Drawable) -> Int32 {
  let value = m_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn Drawable::optical_insets(
  self : Drawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn Drawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable__resolve_opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"resolveOpacity", b"(II)I", true,
)

///|
/// Return the appropriate opacity value for two source opacities.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#resolveOpacity(int,%20int)>
pub fn Drawable::resolve_opacity(op1 : Int32, op2 : Int32) -> Int32 {
  let args = m_drawable__resolve_opacity.borrow_args(2)
  args.set_i32(0, op1)
  args.set_i32(1, op2)
  let value = m_drawable__resolve_opacity.invoke_static_i32(args)
  m_drawable__resolve_opacity.release_args()
  value
}

///|
let m_drawable__schedule_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"scheduleSelf", b"(Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] Drawable::schedule_self(
  self : Drawable,
  what : T,
  when : Int64,
) -> Unit {
  let args = m_drawable__schedule_self.borrow_args(2)
  let held0 = what.as_runnable().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, when)
  m_drawable__schedule_self.invoke_void(self.0, args)
  m_drawable__schedule_self.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setAlpha", b"(I)V", false,
)

///|
/// Specify an alpha value for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAlpha(int)>
pub fn Drawable::set_alpha(self : Drawable, alpha : Int32) -> Unit {
  m_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setAutoMirrored", b"(Z)V", false,
)

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn Drawable::set_auto_mirrored(self : Drawable, mirrored : Bool) -> Unit {
  m_drawable__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_drawable__set_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Drawable::set_bounds(
  self : Drawable,
  bounds : T,
) -> Unit {
  m_drawable__set_bounds.invoke_void_obj(self.0, bounds.as_rect().as_jobject())
}

///|
let m_drawable__set_bounds_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setBounds", b"(IIII)V", false,
)

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn Drawable::set_bounds_int_int_int_int(
  self : Drawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_drawable__set_bounds_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_drawable__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setCallback", b"(Landroid/graphics/drawable/Drawable$Callback;)V",
  false,
)

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] Drawable::set_callback(
  self : Drawable,
  cb : T?,
) -> Unit {
  let held0 = match cb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable_callback().as_jobject()
  }
  m_drawable__set_callback.invoke_void_obj(self.0, held0)
}

///|
let m_drawable__set_changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setChangingConfigurations", b"(I)V", false,
)

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn Drawable::set_changing_configurations(
  self : Drawable,
  configs : Int32,
) -> Unit {
  m_drawable__set_changing_configurations.invoke_void_i32(self.0, configs)
}

///|
let m_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Specify an optional color filter for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] Drawable::set_color_filter(
  self : Drawable,
  color_filter : T?,
) -> Unit {
  let held0 = match color_filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_drawable__set_color_filter.invoke_void_obj(self.0, held0)
}

///|
let m_drawable__set_color_filter_int_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setColorFilter", b"(ILandroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] Drawable::set_color_filter_int_mode(
  self : Drawable,
  color : Int32,
  mode : T,
) -> Unit {
  m_drawable__set_color_filter_int_mode.invoke_void_i32_obj(
    self.0,
    color,
    mode.as_porter_duff_mode().as_jobject(),
  )
}

///|
let m_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setDither", b"(Z)V", false,
)

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn Drawable::set_dither(self : Drawable, dither : Bool) -> Unit {
  m_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_drawable__set_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setFilterBitmap", b"(Z)V", false,
)

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn Drawable::set_filter_bitmap(self : Drawable, filter : Bool) -> Unit {
  m_drawable__set_filter_bitmap.invoke_void_bool(self.0, filter)
}

///|
let m_drawable__set_hotspot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setHotspot", b"(FF)V", false,
)

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn Drawable::set_hotspot(self : Drawable, x : Float, y : Float) -> Unit {
  m_drawable__set_hotspot.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_drawable__set_hotspot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setHotspotBounds", b"(IIII)V", false,
)

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn Drawable::set_hotspot_bounds(
  self : Drawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_drawable__set_hotspot_bounds.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_drawable__set_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setLayoutDirection", b"(I)Z", false,
)

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn Drawable::set_layout_direction(
  self : Drawable,
  layout_direction : Int32,
) -> Bool {
  let value = m_drawable__set_layout_direction.invoke_bool_i32(
    self.0,
    layout_direction,
  )
  value
}

///|
let m_drawable__set_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setLevel", b"(I)Z", false,
)

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn Drawable::set_level(self : Drawable, level : Int32) -> Bool {
  let value = m_drawable__set_level.invoke_bool_i32(self.0, level)
  value
}

///|
let m_drawable__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setState", b"([I)Z", false,
)

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn Drawable::set_state(
  self : Drawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_drawable__set_state.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_drawable__set_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setTint", b"(I)V", false,
)

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn Drawable::set_tint(self : Drawable, tint_color : Int32) -> Unit {
  m_drawable__set_tint.invoke_void_i32(self.0, tint_color)
}

///|
let m_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Specifies a tint blending mode for this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] Drawable::set_tint_blend_mode(
  self : Drawable,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_drawable__set_tint_blend_mode.invoke_void_obj(self.0, held0)
}

///|
pub fn Drawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Specifies tint color for this drawable as a color state list.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] Drawable::set_tint_list(
  self : Drawable,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_drawable__set_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_drawable__set_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] Drawable::set_tint_mode(
  self : Drawable,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_drawable__set_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn Drawable::set_visible(
  self : Drawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_drawable__set_visible.invoke_bool(self.0, args)
  m_drawable__set_visible.release_args()
  value
}

///|
let m_drawable__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getState", b"()[I", false,
)

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn Drawable::state(self : Drawable) -> @JniRuntime.JIntArray {
  let value = m_drawable__state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_drawable__transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"getTransparentRegion", b"()Landroid/graphics/Region;",
  false,
)

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn Drawable::transparent_region(
  self : Drawable,
) -> @AndroidGraphics.Region? {
  let value = m_drawable__transparent_region.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Region::from_jobject(obj))
  }
}

///|
let m_drawable__unschedule_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable", b"unscheduleSelf", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Drawable::unschedule_self(
  self : Drawable,
  what : T,
) -> Unit {
  m_drawable__unschedule_self.invoke_void_obj(
    self.0,
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Drawable::cast(obj : T) -> Drawable? {
  @JniRuntime.cast(obj.as_jobject())
}
