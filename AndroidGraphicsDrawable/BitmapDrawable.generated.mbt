///|
/// A Drawable that wraps a bitmap and can be tiled, stretched, or aligned.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable>
/// java: android.graphics.drawable.BitmapDrawable
pub struct BitmapDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapDrawable with fn from_jobject(obj) {
  BitmapDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/BitmapDrawable")
}

///|
pub impl Eq for BitmapDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapDrawable with Eq::{equal, not_equal}

///|
pub extend BitmapDrawable with Hash::{hash_combine, hash}

///|
pub extend BitmapDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BitmapDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BitmapDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapDrawable {
  fn as_bitmap_drawable(Self) -> BitmapDrawable
}

///|
pub impl IsBitmapDrawable for BitmapDrawable with fn as_bitmap_drawable(self) {
  self
}

///|
pub extend BitmapDrawable with IsBitmapDrawable::{as_bitmap_drawable}

///|
pub impl IsDrawable for BitmapDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend BitmapDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for BitmapDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapDrawable with @JavaLang.IsObject::{as_object}

///|
let m_bitmap_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getAlpha()>
pub fn BitmapDrawable::alpha(self : BitmapDrawable) -> Int32 {
  let value = m_bitmap_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] BitmapDrawable::apply_theme(
  self : BitmapDrawable,
  t : T,
) -> Unit {
  m_bitmap_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_bitmap_drawable__bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Returns the bitmap used by this drawable to render.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getBitmap()>
pub fn BitmapDrawable::bitmap(
  self : BitmapDrawable,
) -> @AndroidGraphics.Bitmap? {
  let value = m_bitmap_drawable__bitmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#canApplyTheme()>
pub fn BitmapDrawable::can_apply_theme(self : BitmapDrawable) -> Bool {
  let value = m_bitmap_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getChangingConfigurations()>
pub fn BitmapDrawable::changing_configurations(self : BitmapDrawable) -> Int32 {
  let value = m_bitmap_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getColorFilter()>
pub fn BitmapDrawable::color_filter(
  self : BitmapDrawable,
) -> @AndroidGraphics.ColorFilter? {
  let value = m_bitmap_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_bitmap_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getConstantState()>
pub fn BitmapDrawable::constant_state(
  self : BitmapDrawable,
) -> Drawable_ConstantState? {
  let value = m_bitmap_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_bitmap_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BitmapDrawable::draw(
  self : BitmapDrawable,
  canvas : T,
) -> Unit {
  m_bitmap_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_bitmap_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] BitmapDrawable::get_outline(
  self : BitmapDrawable,
  outline : T,
) -> Unit {
  m_bitmap_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_bitmap_drawable__gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getGravity", b"()I", false,
)

///|
/// Get the gravity used to position/stretch the bitmap within its bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getGravity()>
pub fn BitmapDrawable::gravity(self : BitmapDrawable) -> Int32 {
  let value = m_bitmap_drawable__gravity.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_drawable__has_anti_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"hasAntiAlias", b"()Z", false,
)

///|
/// Indicates whether anti-aliasing is enabled for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#hasAntiAlias()>
pub fn BitmapDrawable::has_anti_alias(self : BitmapDrawable) -> Bool {
  let value = m_bitmap_drawable__has_anti_alias.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#hasFocusStateSpecified()>
pub fn BitmapDrawable::has_focus_state_specified(
  self : BitmapDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bitmap_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn BitmapDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap_drawable__has_mip_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"hasMipMap", b"()Z", false,
)

///|
/// Indicates whether the mipmap hint is enabled on this drawable's bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#hasMipMap()>
pub fn BitmapDrawable::has_mip_map(self : BitmapDrawable) -> Bool {
  let value = m_bitmap_drawable__has_mip_map.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] BitmapDrawable::inflate_theme(
  self : BitmapDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_bitmap_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_bitmap_drawable__inflate_theme.invoke_void(self.0, args)
  m_bitmap_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_bitmap_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getIntrinsicHeight()>
pub fn BitmapDrawable::intrinsic_height(self : BitmapDrawable) -> Int32 {
  let value = m_bitmap_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getIntrinsicWidth()>
pub fn BitmapDrawable::intrinsic_width(self : BitmapDrawable) -> Int32 {
  let value = m_bitmap_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"isAutoMirrored", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#isAutoMirrored()>
pub fn BitmapDrawable::is_auto_mirrored(self : BitmapDrawable) -> Bool {
  let value = m_bitmap_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_drawable__is_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"isFilterBitmap", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#isFilterBitmap()>
pub fn BitmapDrawable::is_filter_bitmap(self : BitmapDrawable) -> Bool {
  let value = m_bitmap_drawable__is_filter_bitmap.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#isStateful()>
pub fn BitmapDrawable::is_stateful(self : BitmapDrawable) -> Bool {
  let value = m_bitmap_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// A mutable BitmapDrawable still shares its Bitmap with any other Drawable that comes from the same resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#mutate()>
pub fn BitmapDrawable::mutate(self : BitmapDrawable) -> Drawable? {
  let value = m_bitmap_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_bitmap_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"()V", false,
)

///|
/// Create an empty drawable, not dealing with density.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable()>
pub fn BitmapDrawable::new() -> BitmapDrawable {
  let made = m_bitmap_drawable__new.invoke_new_0()
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Create drawable from a bitmap, not dealing with density.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapDrawable::new_bitmap(
  bitmap : T,
) -> BitmapDrawable {
  let made = m_bitmap_drawable__new_bitmap.invoke_new_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Ljava/io/InputStream;)V",
  false,
)

///|
/// Create a drawable by decoding a bitmap from the given input stream.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] BitmapDrawable::new_input_stream(
  is_ : T,
) -> BitmapDrawable {
  let made = m_bitmap_drawable__new_input_stream.invoke_new_obj(
    is_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Landroid/content/res/Resources;)V",
  false,
)

///|
/// Create an empty drawable, setting initial target density based on the display metrics of the resources.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(android.content.res.Resources)>
pub fn[T : @AndroidContentRes.IsResources] BitmapDrawable::new_resources(
  res : T,
) -> BitmapDrawable {
  let made = m_bitmap_drawable__new_resources.invoke_new_obj(
    res.as_resources().as_jobject(),
  )
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_resources_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Create drawable from a bitmap, setting initial target density based on the display metrics of the resources.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(android.content.res.Resources,%20android.graphics.Bitmap)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @AndroidGraphics.IsBitmap] BitmapDrawable::new_resources_bitmap(
  res : T0,
  bitmap : T1,
) -> BitmapDrawable {
  let args = m_bitmap_drawable__new_resources_bitmap.borrow_args(2)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = bitmap.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let made = m_bitmap_drawable__new_resources_bitmap.invoke_new(args)
  m_bitmap_drawable__new_resources_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_resources_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Landroid/content/res/Resources;Ljava/io/InputStream;)V",
  false,
)

///|
/// Create a drawable by decoding a bitmap from the given input stream.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(android.content.res.Resources,%20java.io.InputStream)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @JavaIo.IsInputStream] BitmapDrawable::new_resources_input_stream(
  res : T0,
  is_ : T1,
) -> BitmapDrawable {
  let args = m_bitmap_drawable__new_resources_input_stream.borrow_args(2)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = is_.as_input_stream().as_jobject()
  args.set_obj(1, held1)
  let made = m_bitmap_drawable__new_resources_input_stream.invoke_new(args)
  m_bitmap_drawable__new_resources_input_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_resources_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Landroid/content/res/Resources;Ljava/lang/String;)V",
  false,
)

///|
/// Create a drawable by opening a given file path and decoding the bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(android.content.res.Resources,%20java.lang.String)>
pub fn[T : @AndroidContentRes.IsResources] BitmapDrawable::new_resources_string(
  res : T,
  filepath : String,
) -> BitmapDrawable {
  let args = m_bitmap_drawable__new_resources_string.borrow_args(2)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, filepath)
  let made = m_bitmap_drawable__new_resources_string.invoke_new(args)
  args.drop_locals()
  m_bitmap_drawable__new_resources_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Create a drawable by opening a given file path and decoding the bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#BitmapDrawable(java.lang.String)>
pub fn BitmapDrawable::new_string(filepath : String) -> BitmapDrawable {
  let args = m_bitmap_drawable__new_string.borrow_args(1)
  args.set_string(0, filepath)
  let made = m_bitmap_drawable__new_string.invoke_new(args)
  args.drop_locals()
  m_bitmap_drawable__new_string.release_args()
  match made {
    Some(obj) => BitmapDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BitmapDrawable::on_bounds_change(
  self : BitmapDrawable,
  bounds : T,
) -> Unit {
  m_bitmap_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_bitmap_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#onStateChange(int[])>
pub fn BitmapDrawable::on_state_change(
  self : BitmapDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_bitmap_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_bitmap_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getOpacity()>
pub fn BitmapDrawable::opacity(self : BitmapDrawable) -> Int32 {
  let value = m_bitmap_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getOpticalInsets()>
pub fn BitmapDrawable::optical_insets(
  self : BitmapDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bitmap_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn BitmapDrawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bitmap_drawable__paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getPaint", b"()Landroid/graphics/Paint;",
  false,
)

///|
/// Returns the paint used to render this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getPaint()>
pub fn BitmapDrawable::paint(self : BitmapDrawable) -> @AndroidGraphics.Paint? {
  let value = m_bitmap_drawable__paint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Paint::from_jobject(obj))
  }
}

///|
let m_bitmap_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setAlpha(int)>
pub fn BitmapDrawable::set_alpha(self : BitmapDrawable, alpha : Int32) -> Unit {
  m_bitmap_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_bitmap_drawable__set_anti_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setAntiAlias", b"(Z)V", false,
)

///|
/// Enables or disables anti-aliasing for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setAntiAlias(boolean)>
pub fn BitmapDrawable::set_anti_alias(self : BitmapDrawable, aa : Bool) -> Unit {
  m_bitmap_drawable__set_anti_alias.invoke_void_bool(self.0, aa)
}

///|
let m_bitmap_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setAutoMirrored", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setAutoMirrored(boolean)>
pub fn BitmapDrawable::set_auto_mirrored(
  self : BitmapDrawable,
  mirrored : Bool,
) -> Unit {
  m_bitmap_drawable__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_bitmap_drawable__set_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setBitmap", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Switch to a new Bitmap object.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapDrawable::set_bitmap(
  self : BitmapDrawable,
  bitmap : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match bitmap {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  m_bitmap_drawable__set_bitmap.invoke_void_obj(self.0, held0)
}

///|
pub fn BitmapDrawable::set_bitmap_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] BitmapDrawable::set_color_filter(
  self : BitmapDrawable,
  color_filter : T,
) -> Unit {
  m_bitmap_drawable__set_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_bitmap_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setDither(boolean)>
pub fn BitmapDrawable::set_dither(self : BitmapDrawable, dither : Bool) -> Unit {
  m_bitmap_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_bitmap_drawable__set_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setFilterBitmap", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setFilterBitmap(boolean)>
pub fn BitmapDrawable::set_filter_bitmap(
  self : BitmapDrawable,
  filter : Bool,
) -> Unit {
  m_bitmap_drawable__set_filter_bitmap.invoke_void_bool(self.0, filter)
}

///|
let m_bitmap_drawable__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setGravity", b"(I)V", false,
)

///|
/// Set the gravity used to position/stretch the bitmap within its bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setGravity(int)>
pub fn BitmapDrawable::set_gravity(
  self : BitmapDrawable,
  gravity : Int32,
) -> Unit {
  m_bitmap_drawable__set_gravity.invoke_void_i32(self.0, gravity)
}

///|
let m_bitmap_drawable__set_mip_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setMipMap", b"(Z)V", false,
)

///|
/// Enables or disables the mipmap hint for this drawable's bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setMipMap(boolean)>
pub fn BitmapDrawable::set_mip_map(
  self : BitmapDrawable,
  mip_map : Bool,
) -> Unit {
  m_bitmap_drawable__set_mip_map.invoke_void_bool(self.0, mip_map)
}

///|
let m_bitmap_drawable__set_target_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTargetDensity", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Set the density scale at which this drawable will be rendered.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTargetDensity(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BitmapDrawable::set_target_density(
  self : BitmapDrawable,
  canvas : T,
) -> Unit {
  m_bitmap_drawable__set_target_density.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_bitmap_drawable__set_target_density_display_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTargetDensity", b"(Landroid/util/DisplayMetrics;)V",
  false,
)

///|
/// Set the density scale at which this drawable will be rendered.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTargetDensity(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] BitmapDrawable::set_target_density_display_metrics(
  self : BitmapDrawable,
  metrics : T,
) -> Unit {
  m_bitmap_drawable__set_target_density_display_metrics.invoke_void_obj(
    self.0,
    metrics.as_display_metrics().as_jobject(),
  )
}

///|
let m_bitmap_drawable__set_target_density_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTargetDensity", b"(I)V", false,
)

///|
/// Set the density at which this drawable will be rendered.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTargetDensity(int)>
pub fn BitmapDrawable::set_target_density_int(
  self : BitmapDrawable,
  density : Int32,
) -> Unit {
  m_bitmap_drawable__set_target_density_int.invoke_void_i32(self.0, density)
}

///|
let m_bitmap_drawable__set_tile_mode_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTileModeX", b"(Landroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Sets the repeat behavior of this drawable on the X axis.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTileModeX(android.graphics.Shader.TileMode)>
pub fn[T : @AndroidGraphics.IsShader_TileMode] BitmapDrawable::set_tile_mode_x(
  self : BitmapDrawable,
  mode : T,
) -> Unit {
  m_bitmap_drawable__set_tile_mode_x.invoke_void_obj(
    self.0,
    mode.as_shader_tile_mode().as_jobject(),
  )
}

///|
let m_bitmap_drawable__set_tile_mode_xy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTileModeXY", b"(Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Sets the repeat behavior of this drawable on both axis.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTileModeXY(android.graphics.Shader.TileMode,%20android.graphics.Shader.TileMode)>
pub fn[
  T0 : @AndroidGraphics.IsShader_TileMode,
  T1 : @AndroidGraphics.IsShader_TileMode,
] BitmapDrawable::set_tile_mode_xy(
  self : BitmapDrawable,
  xmode : T0,
  ymode : T1,
) -> Unit {
  m_bitmap_drawable__set_tile_mode_xy.invoke_void_obj_obj(
    self.0,
    xmode.as_shader_tile_mode().as_jobject(),
    ymode.as_shader_tile_mode().as_jobject(),
  )
}

///|
let m_bitmap_drawable__set_tile_mode_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTileModeY", b"(Landroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Sets the repeat behavior of this drawable on the Y axis.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTileModeY(android.graphics.Shader.TileMode)>
pub fn[T : @AndroidGraphics.IsShader_TileMode] BitmapDrawable::set_tile_mode_y(
  self : BitmapDrawable,
  mode : T,
) -> Unit {
  m_bitmap_drawable__set_tile_mode_y.invoke_void_obj(
    self.0,
    mode.as_shader_tile_mode().as_jobject(),
  )
}

///|
let m_bitmap_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] BitmapDrawable::set_tint_blend_mode(
  self : BitmapDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bitmap_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn BitmapDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bitmap_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BitmapDrawable::set_tint_list(
  self : BitmapDrawable,
  tint : T,
) -> Unit {
  m_bitmap_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
let m_bitmap_drawable__tile_mode_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getTileModeX", b"()Landroid/graphics/Shader$TileMode;",
  false,
)

///|
/// Indicates the repeat behavior of this drawable on the X axis.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getTileModeX()>
pub fn BitmapDrawable::tile_mode_x(
  self : BitmapDrawable,
) -> @AndroidGraphics.Shader_TileMode? {
  let value = m_bitmap_drawable__tile_mode_x.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Shader_TileMode::from_jobject(obj))
  }
}

///|
let m_bitmap_drawable__tile_mode_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/BitmapDrawable", b"getTileModeY", b"()Landroid/graphics/Shader$TileMode;",
  false,
)

///|
/// Indicates the repeat behavior of this drawable on the Y axis.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/BitmapDrawable#getTileModeY()>
pub fn BitmapDrawable::tile_mode_y(
  self : BitmapDrawable,
) -> @AndroidGraphics.Shader_TileMode? {
  let value = m_bitmap_drawable__tile_mode_y.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Shader_TileMode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapDrawable::cast(
  obj : T,
) -> BitmapDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn BitmapDrawable::set_bounds_int_int_int_int(
  self : BitmapDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] BitmapDrawable::set_bounds(
  self : BitmapDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BitmapDrawable::copy_bounds_rect(
  self : BitmapDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn BitmapDrawable::copy_bounds(
  self : BitmapDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn BitmapDrawable::bounds(self : BitmapDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn BitmapDrawable::dirty_bounds(
  self : BitmapDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn BitmapDrawable::set_changing_configurations(
  self : BitmapDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] BitmapDrawable::set_callback(
  self : BitmapDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn BitmapDrawable::callback(self : BitmapDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn BitmapDrawable::invalidate_self(self : BitmapDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] BitmapDrawable::schedule_self(
  self : BitmapDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] BitmapDrawable::unschedule_self(
  self : BitmapDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn BitmapDrawable::layout_direction(self : BitmapDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn BitmapDrawable::set_layout_direction(
  self : BitmapDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn BitmapDrawable::on_layout_direction_changed(
  self : BitmapDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] BitmapDrawable::set_color_filter_int_mode(
  self : BitmapDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn BitmapDrawable::set_tint(
  self : BitmapDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] BitmapDrawable::set_tint_mode(
  self : BitmapDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn BitmapDrawable::clear_color_filter(self : BitmapDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn BitmapDrawable::set_hotspot(
  self : BitmapDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn BitmapDrawable::set_hotspot_bounds(
  self : BitmapDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] BitmapDrawable::get_hotspot_bounds(
  self : BitmapDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn BitmapDrawable::is_projected(
  self : BitmapDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn BitmapDrawable::set_state(
  self : BitmapDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn BitmapDrawable::state(self : BitmapDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn BitmapDrawable::jump_to_current_state(self : BitmapDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn BitmapDrawable::current(self : BitmapDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn BitmapDrawable::set_level(self : BitmapDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn BitmapDrawable::level(self : BitmapDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn BitmapDrawable::set_visible(
  self : BitmapDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn BitmapDrawable::is_visible(self : BitmapDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn BitmapDrawable::transparent_region(
  self : BitmapDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn BitmapDrawable::on_level_change(
  self : BitmapDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn BitmapDrawable::minimum_width(self : BitmapDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn BitmapDrawable::minimum_height(self : BitmapDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BitmapDrawable::get_padding(
  self : BitmapDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] BitmapDrawable::inflate(
  self : BitmapDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
