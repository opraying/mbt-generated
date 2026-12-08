///|
/// A resizeable bitmap, with stretchable areas that you define.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable>
/// java: android.graphics.drawable.NinePatchDrawable
pub struct NinePatchDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NinePatchDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NinePatchDrawable with fn from_jobject(obj) {
  NinePatchDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for NinePatchDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/NinePatchDrawable")
}

///|
pub impl Eq for NinePatchDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NinePatchDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NinePatchDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NinePatchDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NinePatchDrawable with Eq::{equal, not_equal}

///|
pub extend NinePatchDrawable with Hash::{hash_combine, hash}

///|
pub extend NinePatchDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for NinePatchDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NinePatchDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NinePatchDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsNinePatchDrawable {
  fn as_nine_patch_drawable(Self) -> NinePatchDrawable
}

///|
pub impl IsNinePatchDrawable for NinePatchDrawable with fn as_nine_patch_drawable(
  self,
) {
  self
}

///|
pub extend NinePatchDrawable with IsNinePatchDrawable::{as_nine_patch_drawable}

///|
pub impl IsDrawable for NinePatchDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend NinePatchDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for NinePatchDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NinePatchDrawable with @JavaLang.IsObject::{as_object}

///|
let m_nine_patch_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getAlpha()>
pub fn NinePatchDrawable::alpha(self : NinePatchDrawable) -> Int32 {
  let value = m_nine_patch_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_nine_patch_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] NinePatchDrawable::apply_theme(
  self : NinePatchDrawable,
  t : T,
) -> Unit {
  m_nine_patch_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_nine_patch_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#canApplyTheme()>
pub fn NinePatchDrawable::can_apply_theme(self : NinePatchDrawable) -> Bool {
  let value = m_nine_patch_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_nine_patch_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getChangingConfigurations()>
pub fn NinePatchDrawable::changing_configurations(
  self : NinePatchDrawable,
) -> Int32 {
  let value = m_nine_patch_drawable__changing_configurations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nine_patch_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getConstantState()>
pub fn NinePatchDrawable::constant_state(
  self : NinePatchDrawable,
) -> Drawable_ConstantState? {
  let value = m_nine_patch_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_nine_patch_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NinePatchDrawable::draw(
  self : NinePatchDrawable,
  canvas : T,
) -> Unit {
  m_nine_patch_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_nine_patch_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] NinePatchDrawable::get_outline(
  self : NinePatchDrawable,
  outline : T,
) -> Unit {
  m_nine_patch_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_nine_patch_drawable__get_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getPadding", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NinePatchDrawable::get_padding(
  self : NinePatchDrawable,
  padding : T,
) -> Bool {
  let value = m_nine_patch_drawable__get_padding.invoke_bool_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
  value
}

///|
let m_nine_patch_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#hasFocusStateSpecified()>
pub fn NinePatchDrawable::has_focus_state_specified(
  self : NinePatchDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_nine_patch_drawable__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NinePatchDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_nine_patch_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] NinePatchDrawable::inflate_theme(
  self : NinePatchDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_nine_patch_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_nine_patch_drawable__inflate_theme.invoke_void(self.0, args)
  m_nine_patch_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_nine_patch_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getIntrinsicHeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getIntrinsicHeight()>
pub fn NinePatchDrawable::intrinsic_height(self : NinePatchDrawable) -> Int32 {
  let value = m_nine_patch_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_nine_patch_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getIntrinsicWidth()>
pub fn NinePatchDrawable::intrinsic_width(self : NinePatchDrawable) -> Int32 {
  let value = m_nine_patch_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_nine_patch_drawable__is_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"isAutoMirrored", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#isAutoMirrored()>
pub fn NinePatchDrawable::is_auto_mirrored(self : NinePatchDrawable) -> Bool {
  let value = m_nine_patch_drawable__is_auto_mirrored.invoke_bool_0(self.0)
  value
}

///|
let m_nine_patch_drawable__is_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"isFilterBitmap", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#isFilterBitmap()>
pub fn NinePatchDrawable::is_filter_bitmap(self : NinePatchDrawable) -> Bool {
  let value = m_nine_patch_drawable__is_filter_bitmap.invoke_bool_0(self.0)
  value
}

///|
let m_nine_patch_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#isStateful()>
pub fn NinePatchDrawable::is_stateful(self : NinePatchDrawable) -> Bool {
  let value = m_nine_patch_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_nine_patch_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#mutate()>
pub fn NinePatchDrawable::mutate(self : NinePatchDrawable) -> Drawable? {
  let value = m_nine_patch_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_nine_patch_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"<init>", b"(Landroid/graphics/NinePatch;)V",
  false,
)

///|
/// Create drawable from existing nine-patch, not dealing with density.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#NinePatchDrawable(android.graphics.NinePatch)>
pub fn[T : @AndroidGraphics.IsNinePatch] NinePatchDrawable::new(
  patch : T,
) -> NinePatchDrawable {
  let made = m_nine_patch_drawable__new.invoke_new_obj(
    patch.as_nine_patch().as_jobject(),
  )
  match made {
    Some(obj) => NinePatchDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NinePatchDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nine_patch_drawable__new_bitmap_array_byte_rect_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"<init>", b"(Landroid/graphics/Bitmap;[BLandroid/graphics/Rect;Ljava/lang/String;)V",
  false,
)

///|
/// Create drawable from raw nine-patch data, not dealing with density.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#NinePatchDrawable(android.graphics.Bitmap,%20byte[],%20android.graphics.Rect,%20java.lang.String)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T2 : @AndroidGraphics.IsRect] NinePatchDrawable::new_bitmap_array_byte_rect_string(
  bitmap : T0,
  chunk : @JniRuntime.JByteArray,
  padding : T2,
  src_name : String,
) -> NinePatchDrawable {
  let args = m_nine_patch_drawable__new_bitmap_array_byte_rect_string.borrow_args(
    4,
  )
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = chunk.as_jobject()
  args.set_obj(1, held1)
  let held2 = padding.as_rect().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, src_name)
  let made = m_nine_patch_drawable__new_bitmap_array_byte_rect_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_nine_patch_drawable__new_bitmap_array_byte_rect_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NinePatchDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NinePatchDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nine_patch_drawable__new_resources_bitmap_array_byte_rect_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"<init>", b"(Landroid/content/res/Resources;Landroid/graphics/Bitmap;[BLandroid/graphics/Rect;Ljava/lang/String;)V",
  false,
)

///|
/// Create drawable from raw nine-patch data, setting initial target density based on the display metrics of the resources.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#NinePatchDrawable(android.content.res.Resources,%20android.graphics.Bitmap,%20byte[],%20android.graphics.Rect,%20java.lang.String)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidGraphics.IsBitmap,
  T3 : @AndroidGraphics.IsRect,
] NinePatchDrawable::new_resources_bitmap_array_byte_rect_string(
  res : T0,
  bitmap : T1,
  chunk : @JniRuntime.JByteArray,
  padding : T3,
  src_name : String,
) -> NinePatchDrawable {
  let args = m_nine_patch_drawable__new_resources_bitmap_array_byte_rect_string.borrow_args(
    5,
  )
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = bitmap.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let held2 = chunk.as_jobject()
  args.set_obj(2, held2)
  let held3 = padding.as_rect().as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, src_name)
  let made = m_nine_patch_drawable__new_resources_bitmap_array_byte_rect_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_nine_patch_drawable__new_resources_bitmap_array_byte_rect_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => NinePatchDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NinePatchDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nine_patch_drawable__new_resources_nine_patch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"<init>", b"(Landroid/content/res/Resources;Landroid/graphics/NinePatch;)V",
  false,
)

///|
/// Create drawable from existing nine-patch, setting initial target density based on the display metrics of the resources.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#NinePatchDrawable(android.content.res.Resources,%20android.graphics.NinePatch)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @AndroidGraphics.IsNinePatch] NinePatchDrawable::new_resources_nine_patch(
  res : T0?,
  patch : T1,
) -> NinePatchDrawable {
  let args = m_nine_patch_drawable__new_resources_nine_patch.borrow_args(2)
  let held0 = match res {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = patch.as_nine_patch().as_jobject()
  args.set_obj(1, held1)
  let made = m_nine_patch_drawable__new_resources_nine_patch.invoke_new(args)
  m_nine_patch_drawable__new_resources_nine_patch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NinePatchDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NinePatchDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nine_patch_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#onStateChange(int[])>
pub fn NinePatchDrawable::on_state_change(
  self : NinePatchDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_nine_patch_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_nine_patch_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getOpacity()>
pub fn NinePatchDrawable::opacity(self : NinePatchDrawable) -> Int32 {
  let value = m_nine_patch_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_nine_patch_drawable__optical_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getOpticalInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getOpticalInsets()>
pub fn NinePatchDrawable::optical_insets(
  self : NinePatchDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_nine_patch_drawable__optical_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
  }
}

///|
pub fn NinePatchDrawable::optical_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_nine_patch_drawable__paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getPaint", b"()Landroid/graphics/Paint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getPaint()>
pub fn NinePatchDrawable::paint(
  self : NinePatchDrawable,
) -> @AndroidGraphics.Paint {
  let value = m_nine_patch_drawable__paint.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Paint::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Paint::from_jobject(obj)
  }
}

///|
let m_nine_patch_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setAlpha(int)>
pub fn NinePatchDrawable::set_alpha(
  self : NinePatchDrawable,
  alpha : Int32,
) -> Unit {
  m_nine_patch_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_nine_patch_drawable__set_auto_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setAutoMirrored", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setAutoMirrored(boolean)>
pub fn NinePatchDrawable::set_auto_mirrored(
  self : NinePatchDrawable,
  mirrored : Bool,
) -> Unit {
  m_nine_patch_drawable__set_auto_mirrored.invoke_void_bool(self.0, mirrored)
}

///|
let m_nine_patch_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] NinePatchDrawable::set_color_filter(
  self : NinePatchDrawable,
  color_filter : T?,
) -> Unit {
  let held0 = match color_filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_nine_patch_drawable__set_color_filter.invoke_void_obj(self.0, held0)
}

///|
let m_nine_patch_drawable__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setDither", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setDither(boolean)>
pub fn NinePatchDrawable::set_dither(
  self : NinePatchDrawable,
  dither : Bool,
) -> Unit {
  m_nine_patch_drawable__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_nine_patch_drawable__set_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setFilterBitmap", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setFilterBitmap(boolean)>
pub fn NinePatchDrawable::set_filter_bitmap(
  self : NinePatchDrawable,
  filter : Bool,
) -> Unit {
  m_nine_patch_drawable__set_filter_bitmap.invoke_void_bool(self.0, filter)
}

///|
let m_nine_patch_drawable__set_target_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setTargetDensity", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Set the density scale at which this drawable will be rendered.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setTargetDensity(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NinePatchDrawable::set_target_density(
  self : NinePatchDrawable,
  canvas : T,
) -> Unit {
  m_nine_patch_drawable__set_target_density.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_nine_patch_drawable__set_target_density_display_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setTargetDensity", b"(Landroid/util/DisplayMetrics;)V",
  false,
)

///|
/// Set the density scale at which this drawable will be rendered.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setTargetDensity(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] NinePatchDrawable::set_target_density_display_metrics(
  self : NinePatchDrawable,
  metrics : T,
) -> Unit {
  m_nine_patch_drawable__set_target_density_display_metrics.invoke_void_obj(
    self.0,
    metrics.as_display_metrics().as_jobject(),
  )
}

///|
let m_nine_patch_drawable__set_target_density_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setTargetDensity", b"(I)V", false,
)

///|
/// Set the density at which this drawable will be rendered.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setTargetDensity(int)>
pub fn NinePatchDrawable::set_target_density_int(
  self : NinePatchDrawable,
  density : Int32,
) -> Unit {
  m_nine_patch_drawable__set_target_density_int.invoke_void_i32(self.0, density)
}

///|
let m_nine_patch_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] NinePatchDrawable::set_tint_blend_mode(
  self : NinePatchDrawable,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_nine_patch_drawable__set_tint_blend_mode.invoke_void_obj(self.0, held0)
}

///|
pub fn NinePatchDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_nine_patch_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] NinePatchDrawable::set_tint_list(
  self : NinePatchDrawable,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_nine_patch_drawable__set_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_nine_patch_drawable__transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/NinePatchDrawable", b"getTransparentRegion", b"()Landroid/graphics/Region;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/NinePatchDrawable#getTransparentRegion()>
pub fn NinePatchDrawable::transparent_region(
  self : NinePatchDrawable,
) -> @AndroidGraphics.Region? {
  let value = m_nine_patch_drawable__transparent_region.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Region::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NinePatchDrawable::cast(
  obj : T,
) -> NinePatchDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn NinePatchDrawable::set_bounds_int_int_int_int(
  self : NinePatchDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] NinePatchDrawable::set_bounds(
  self : NinePatchDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NinePatchDrawable::copy_bounds_rect(
  self : NinePatchDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn NinePatchDrawable::copy_bounds(
  self : NinePatchDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn NinePatchDrawable::bounds(
  self : NinePatchDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn NinePatchDrawable::dirty_bounds(
  self : NinePatchDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn NinePatchDrawable::set_changing_configurations(
  self : NinePatchDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] NinePatchDrawable::set_callback(
  self : NinePatchDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn NinePatchDrawable::callback(
  self : NinePatchDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn NinePatchDrawable::invalidate_self(self : NinePatchDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] NinePatchDrawable::schedule_self(
  self : NinePatchDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] NinePatchDrawable::unschedule_self(
  self : NinePatchDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn NinePatchDrawable::layout_direction(self : NinePatchDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn NinePatchDrawable::set_layout_direction(
  self : NinePatchDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn NinePatchDrawable::on_layout_direction_changed(
  self : NinePatchDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] NinePatchDrawable::set_color_filter_int_mode(
  self : NinePatchDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn NinePatchDrawable::set_tint(
  self : NinePatchDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] NinePatchDrawable::set_tint_mode(
  self : NinePatchDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn NinePatchDrawable::color_filter(
  self : NinePatchDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn NinePatchDrawable::clear_color_filter(self : NinePatchDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn NinePatchDrawable::set_hotspot(
  self : NinePatchDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn NinePatchDrawable::set_hotspot_bounds(
  self : NinePatchDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] NinePatchDrawable::get_hotspot_bounds(
  self : NinePatchDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn NinePatchDrawable::is_projected(
  self : NinePatchDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn NinePatchDrawable::set_state(
  self : NinePatchDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn NinePatchDrawable::state(
  self : NinePatchDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn NinePatchDrawable::jump_to_current_state(
  self : NinePatchDrawable,
) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn NinePatchDrawable::current(self : NinePatchDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn NinePatchDrawable::set_level(
  self : NinePatchDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn NinePatchDrawable::level(self : NinePatchDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn NinePatchDrawable::set_visible(
  self : NinePatchDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn NinePatchDrawable::is_visible(self : NinePatchDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn NinePatchDrawable::on_level_change(
  self : NinePatchDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Override this in your subclass to change appearance if you vary based on the bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NinePatchDrawable::on_bounds_change(
  self : NinePatchDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().on_bounds_change(bounds)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn NinePatchDrawable::minimum_width(self : NinePatchDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn NinePatchDrawable::minimum_height(self : NinePatchDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] NinePatchDrawable::inflate(
  self : NinePatchDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
