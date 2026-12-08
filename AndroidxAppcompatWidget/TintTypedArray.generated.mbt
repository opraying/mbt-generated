///|
/// A class that wraps a `TypedArray` and provides the same public API surface.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray>
/// java: androidx.appcompat.widget.TintTypedArray
pub struct TintTypedArray(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintTypedArray with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintTypedArray with fn from_jobject(obj) {
  TintTypedArray(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintTypedArray with fn static_class_name() {
  Some(b"androidx/appcompat/widget/TintTypedArray")
}

///|
pub impl Eq for TintTypedArray with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintTypedArray with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintTypedArray with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintTypedArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintTypedArray with Eq::{equal, not_equal}

///|
pub extend TintTypedArray with Hash::{hash_combine, hash}

///|
pub extend TintTypedArray with Show::{output, to_string}

///|
pub impl @debug.Debug for TintTypedArray with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TintTypedArray",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TintTypedArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintTypedArray {
  fn as_tint_typed_array(Self) -> TintTypedArray
}

///|
pub impl IsTintTypedArray for TintTypedArray with fn as_tint_typed_array(self) {
  self
}

///|
pub extend TintTypedArray with IsTintTypedArray::{as_tint_typed_array}

///|
pub impl @JavaLang.IsObject for TintTypedArray with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintTypedArray with @JavaLang.IsObject::{as_object}

///|
let m_tint_typed_array__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getChangingConfigurations()>
pub fn TintTypedArray::changing_configurations(self : TintTypedArray) -> Int32 {
  let value = m_tint_typed_array__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_tint_typed_array__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getBoolean", b"(IZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getBoolean(int,%20boolean)>
pub fn TintTypedArray::get_boolean(
  self : TintTypedArray,
  index : Int32,
  def_value : Bool,
) -> Bool {
  let args = m_tint_typed_array__get_boolean.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, def_value)
  let value = m_tint_typed_array__get_boolean.invoke_bool(self.0, args)
  m_tint_typed_array__get_boolean.release_args()
  value
}

///|
let m_tint_typed_array__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getColor", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getColor(int,%20int)>
pub fn TintTypedArray::get_color(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_color.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getColorStateList", b"(I)Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getColorStateList(int)>
pub fn TintTypedArray::get_color_state_list(
  self : TintTypedArray,
  index : Int32,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_tint_typed_array__get_color_state_list.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__get_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getDimension", b"(IF)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getDimension(int,%20float)>
pub fn TintTypedArray::get_dimension(
  self : TintTypedArray,
  index : Int32,
  def_value : Float,
) -> Float {
  let args = m_tint_typed_array__get_dimension.borrow_args(2)
  args.set_i32(0, index)
  args.set_f32(1, def_value)
  let value = m_tint_typed_array__get_dimension.invoke_f32(self.0, args)
  m_tint_typed_array__get_dimension.release_args()
  value
}

///|
let m_tint_typed_array__get_dimension_pixel_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getDimensionPixelOffset", b"(II)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getDimensionPixelOffset(int,%20int)>
pub fn TintTypedArray::get_dimension_pixel_offset(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_dimension_pixel_offset.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_dimension_pixel_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getDimensionPixelSize", b"(II)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getDimensionPixelSize(int,%20int)>
pub fn TintTypedArray::get_dimension_pixel_size(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_dimension_pixel_size.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getDrawable(int)>
pub fn TintTypedArray::get_drawable(
  self : TintTypedArray,
  index : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_tint_typed_array__get_drawable.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__get_drawable_if_known : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getDrawableIfKnown", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getDrawableIfKnown(int)>
pub fn TintTypedArray::get_drawable_if_known(
  self : TintTypedArray,
  index : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_tint_typed_array__get_drawable_if_known.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getFloat", b"(IF)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getFloat(int,%20float)>
pub fn TintTypedArray::get_float(
  self : TintTypedArray,
  index : Int32,
  def_value : Float,
) -> Float {
  let args = m_tint_typed_array__get_float.borrow_args(2)
  args.set_i32(0, index)
  args.set_f32(1, def_value)
  let value = m_tint_typed_array__get_float.invoke_f32(self.0, args)
  m_tint_typed_array__get_float.release_args()
  value
}

///|
let m_tint_typed_array__get_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getFont", b"(IILandroidx/core/content/res/ResourcesCompat$FontCallback;)Landroid/graphics/Typeface;",
  false,
)

///|
/// Retrieve the Typeface for the attribute at index.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getFont(int,%20int,%20androidx.core.content.res.ResourcesCompat.FontCallback)>
pub fn[T : @AndroidxCoreContentRes.IsResourcesCompat_FontCallback] TintTypedArray::get_font(
  self : TintTypedArray,
  index : Int32,
  style : Int32,
  font_callback : T?,
) -> @AndroidGraphics.Typeface? {
  let args = m_tint_typed_array__get_font.borrow_args(3)
  args.set_i32(0, index)
  args.set_i32(1, style)
  let held2 = match font_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_compat_font_callback().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_tint_typed_array__get_font.invoke_obj(self.0, args)
  m_tint_typed_array__get_font.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__get_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getFraction", b"(IIIF)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getFraction(int,%20int,%20int,%20float)>
pub fn TintTypedArray::get_fraction(
  self : TintTypedArray,
  index : Int32,
  base : Int32,
  pbase : Int32,
  def_value : Float,
) -> Float {
  let args = m_tint_typed_array__get_fraction.borrow_args(4)
  args.set_i32(0, index)
  args.set_i32(1, base)
  args.set_i32(2, pbase)
  args.set_f32(3, def_value)
  let value = m_tint_typed_array__get_fraction.invoke_f32(self.0, args)
  m_tint_typed_array__get_fraction.release_args()
  value
}

///|
let m_tint_typed_array__get_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getIndex", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getIndex(int)>
pub fn TintTypedArray::get_index(self : TintTypedArray, at : Int32) -> Int32 {
  let value = m_tint_typed_array__get_index.invoke_i32_i32(self.0, at)
  value
}

///|
let m_tint_typed_array__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getInt", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getInt(int,%20int)>
pub fn TintTypedArray::get_int(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_int.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getInteger", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getInteger(int,%20int)>
pub fn TintTypedArray::get_integer(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_integer.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_layout_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getLayoutDimension", b"(ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getLayoutDimension(int,%20java.lang.String)>
pub fn TintTypedArray::get_layout_dimension(
  self : TintTypedArray,
  index : Int32,
  name : String,
) -> Int32 {
  let args = m_tint_typed_array__get_layout_dimension.borrow_args(2)
  args.set_i32(0, index)
  args.set_string(1, name)
  let value = m_tint_typed_array__get_layout_dimension.invoke_i32(self.0, args)
  args.drop_locals()
  m_tint_typed_array__get_layout_dimension.release_args()
  value
}

///|
let m_tint_typed_array__get_layout_dimension_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getLayoutDimension", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getLayoutDimension(int,%20int)>
pub fn TintTypedArray::get_layout_dimension_int(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_layout_dimension_int.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_non_resource_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getNonResourceString", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getNonResourceString(int)>
pub fn TintTypedArray::get_non_resource_string(
  self : TintTypedArray,
  index : Int32,
) -> String? {
  let value = m_tint_typed_array__get_non_resource_string.invoke_string_i32(
    self.0,
    index,
  )
  value
}

///|
let m_tint_typed_array__get_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getResourceId", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getResourceId(int,%20int)>
pub fn TintTypedArray::get_resource_id(
  self : TintTypedArray,
  index : Int32,
  def_value : Int32,
) -> Int32 {
  let value = m_tint_typed_array__get_resource_id.invoke_i32_i32_i32(
    self.0,
    index,
    def_value,
  )
  value
}

///|
let m_tint_typed_array__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getString", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getString(int)>
pub fn TintTypedArray::get_string(
  self : TintTypedArray,
  index : Int32,
) -> String? {
  let value = m_tint_typed_array__get_string.invoke_string_i32(self.0, index)
  value
}

///|
let m_tint_typed_array__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getText", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getText(int)>
pub fn TintTypedArray::get_text(
  self : TintTypedArray,
  index : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_tint_typed_array__get_text.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__get_text_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getTextArray", b"(I)[Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getTextArray(int)>
pub fn TintTypedArray::get_text_array(
  self : TintTypedArray,
  index : Int32,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let value = m_tint_typed_array__get_text_array.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getType(int)>
pub fn TintTypedArray::get_type(self : TintTypedArray, index : Int32) -> Int32 {
  let value = m_tint_typed_array__get_type.invoke_i32_i32(self.0, index)
  value
}

///|
let m_tint_typed_array__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getValue", b"(ILandroid/util/TypedValue;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getValue(int,%20android.util.TypedValue)>
pub fn[T : @AndroidUtil.IsTypedValue] TintTypedArray::get_value(
  self : TintTypedArray,
  index : Int32,
  out_value : T,
) -> Bool {
  let args = m_tint_typed_array__get_value.borrow_args(2)
  args.set_i32(0, index)
  let held1 = out_value.as_typed_value().as_jobject()
  args.set_obj(1, held1)
  let value = m_tint_typed_array__get_value.invoke_bool(self.0, args)
  m_tint_typed_array__get_value.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_tint_typed_array__has_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"hasValue", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#hasValue(int)>
pub fn TintTypedArray::has_value(self : TintTypedArray, index : Int32) -> Bool {
  let value = m_tint_typed_array__has_value.invoke_bool_i32(self.0, index)
  value
}

///|
let m_tint_typed_array__index_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getIndexCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getIndexCount()>
pub fn TintTypedArray::index_count(self : TintTypedArray) -> Int32 {
  let value = m_tint_typed_array__index_count.invoke_i32_0(self.0)
  value
}

///|
let m_tint_typed_array__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#length()>
pub fn TintTypedArray::length(self : TintTypedArray) -> Int32 {
  let value = m_tint_typed_array__length.invoke_i32_0(self.0)
  value
}

///|
let m_tint_typed_array__obtain_styled_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"obtainStyledAttributes", b"(Landroid/content/Context;Landroid/util/AttributeSet;[I)Landroidx/appcompat/widget/TintTypedArray;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#obtainStyledAttributes(android.content.Context,%20android.util.AttributeSet,%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TintTypedArray::obtain_styled_attributes(
  context : T0,
  set : T1,
  attrs : @JniRuntime.JIntArray,
) -> TintTypedArray? {
  let args = m_tint_typed_array__obtain_styled_attributes.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = set.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let value = m_tint_typed_array__obtain_styled_attributes.invoke_static_obj(
    args,
  )
  m_tint_typed_array__obtain_styled_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(TintTypedArray::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__obtain_styled_attributes_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"obtainStyledAttributes", b"(Landroid/content/Context;I[I)Landroidx/appcompat/widget/TintTypedArray;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#obtainStyledAttributes(android.content.Context,%20int,%20int[])>
pub fn[T : @AndroidContent.IsContext] TintTypedArray::obtain_styled_attributes_int_array_int(
  context : T,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> TintTypedArray? {
  let args = m_tint_typed_array__obtain_styled_attributes_int_array_int.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resid)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let value = m_tint_typed_array__obtain_styled_attributes_int_array_int.invoke_static_obj(
    args,
  )
  m_tint_typed_array__obtain_styled_attributes_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(TintTypedArray::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__obtain_styled_attributes_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"obtainStyledAttributes", b"(Landroid/content/Context;Landroid/util/AttributeSet;[III)Landroidx/appcompat/widget/TintTypedArray;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#obtainStyledAttributes(android.content.Context,%20android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TintTypedArray::obtain_styled_attributes_int_int(
  context : T0,
  set : T1,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> TintTypedArray? {
  let args = m_tint_typed_array__obtain_styled_attributes_int_int.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = set.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, def_style_attr)
  args.set_i32(4, def_style_res)
  let value = m_tint_typed_array__obtain_styled_attributes_int_int.invoke_static_obj(
    args,
  )
  m_tint_typed_array__obtain_styled_attributes_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(TintTypedArray::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__peek_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"peekValue", b"(I)Landroid/util/TypedValue;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#peekValue(int)>
pub fn TintTypedArray::peek_value(
  self : TintTypedArray,
  index : Int32,
) -> @AndroidUtil.TypedValue? {
  let value = m_tint_typed_array__peek_value.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.TypedValue::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__position_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getPositionDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getPositionDescription()>
pub fn TintTypedArray::position_description(self : TintTypedArray) -> String? {
  let value = m_tint_typed_array__position_description.invoke_string_0(self.0)
  value
}

///|
let m_tint_typed_array__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"recycle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#recycle()>
pub fn TintTypedArray::recycle(self : TintTypedArray) -> Unit {
  m_tint_typed_array__recycle.invoke_void_0(self.0)
}

///|
let m_tint_typed_array__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getResources()>
pub fn TintTypedArray::resources(
  self : TintTypedArray,
) -> @AndroidContentRes.Resources? {
  let value = m_tint_typed_array__resources.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources::from_jobject(obj))
  }
}

///|
let m_tint_typed_array__wrapped_type_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintTypedArray", b"getWrappedTypeArray", b"()Landroid/content/res/TypedArray;",
  false,
)

///|
/// Beware, you very likely do not intend to this method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintTypedArray#getWrappedTypeArray()>
pub fn TintTypedArray::wrapped_type_array(
  self : TintTypedArray,
) -> @AndroidContentRes.TypedArray? {
  let value = m_tint_typed_array__wrapped_type_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.TypedArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintTypedArray::cast(
  obj : T,
) -> TintTypedArray? {
  @JniRuntime.cast(obj.as_jobject())
}
