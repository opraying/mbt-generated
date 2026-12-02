/// Container for an array of values that were retrieved with `Resources.Theme#obtainStyledAttributes(AttributeSet, int[], int, int)` or `Resources#obtainAttributes`.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray>
/// java: android.content.res.TypedArray
pub struct TypedArray(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TypedArray with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TypedArray with from_jobject(obj) {
  TypedArray(obj)
}

pub impl @JniRuntime.JavaObject for TypedArray with static_class_name() {
  Some(b"android/content/res/TypedArray")
}

pub impl Eq for TypedArray with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TypedArray with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TypedArray with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TypedArray with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TypedArray with Eq::{equal, not_equal}

pub extend TypedArray with Hash::{hash_combine, hash}

pub extend TypedArray with Show::{output, to_string}

pub impl @debug.Debug for TypedArray with to_repr(self) {
  @debug.Repr::opaque_("TypedArray", @debug.Repr::literal(self.0.to_string()))
}

pub extend TypedArray with @debug.Debug::{to_repr}

pub(open) trait IsTypedArray {
  as_typed_array(Self) -> TypedArray
}

pub impl IsTypedArray for TypedArray with as_typed_array(self) {
  self
}

pub extend TypedArray with IsTypedArray::{as_typed_array}

pub impl @JavaLang.IsAutoCloseable for TypedArray with as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

pub extend TypedArray with @JavaLang.IsAutoCloseable::{as_auto_closeable}

pub impl @JavaLang.IsObject for TypedArray with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TypedArray with @JavaLang.IsObject::{as_object}

let m_typed_array__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getChangingConfigurations", b"()I", false)
/// Return a mask of the configuration parameters for which the values in this typed array may change.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getChangingConfigurations()>
pub fn TypedArray::changing_configurations(self : TypedArray) -> Int {
  let value = m_typed_array__changing_configurations.invoke_i32_0(self.0)
  value
}

let m_typed_array__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"close", b"()V", false)
/// Recycles the TypedArray, to be re-used by a later caller.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#close()>
pub fn TypedArray::close(self : TypedArray) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_typed_array__close.invoke_void_0(self.0)
}
pub fn TypedArray::close_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_typed_array__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getBoolean", b"(IZ)Z", false)
/// Retrieve the boolean value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getBoolean(int,%20boolean)>
pub fn TypedArray::get_boolean(self : TypedArray, index : Int, def_value : Bool) -> Bool {
  let args = m_typed_array__get_boolean.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, def_value)
  let value = m_typed_array__get_boolean.invoke_bool(self.0, args)
  m_typed_array__get_boolean.release_args()
  value
}

let m_typed_array__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getColor", b"(II)I", false)
/// Retrieve the color value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getColor(int,%20int)>
pub fn TypedArray::get_color(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_color.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_color.invoke_i32(self.0, args)
  m_typed_array__get_color.release_args()
  value
}

let m_typed_array__get_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getColorStateList", b"(I)Landroid/content/res/ColorStateList;", false)
/// Retrieve the ColorStateList for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getColorStateList(int)>
pub fn TypedArray::get_color_state_list(self : TypedArray, index : Int) -> ColorStateList? {
  let value = m_typed_array__get_color_state_list.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(ColorStateList::from_jobject(obj))
  }
}

let m_typed_array__get_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getDimension", b"(IF)F", false)
/// Retrieve a dimensional unit attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getDimension(int,%20float)>
pub fn TypedArray::get_dimension(self : TypedArray, index : Int, def_value : Float) -> Float {
  let args = m_typed_array__get_dimension.borrow_args(2)
  args.set_i32(0, index)
  args.set_f32(1, def_value)
  let value = m_typed_array__get_dimension.invoke_f32(self.0, args)
  m_typed_array__get_dimension.release_args()
  value
}

let m_typed_array__get_dimension_pixel_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getDimensionPixelOffset", b"(II)I", false)
/// Retrieve a dimensional unit attribute at index for use as an offset in raw pixels.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getDimensionPixelOffset(int,%20int)>
pub fn TypedArray::get_dimension_pixel_offset(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_dimension_pixel_offset.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_dimension_pixel_offset.invoke_i32(self.0, args)
  m_typed_array__get_dimension_pixel_offset.release_args()
  value
}

let m_typed_array__get_dimension_pixel_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getDimensionPixelSize", b"(II)I", false)
/// Retrieve a dimensional unit attribute at index for use as a size in raw pixels.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getDimensionPixelSize(int,%20int)>
pub fn TypedArray::get_dimension_pixel_size(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_dimension_pixel_size.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_dimension_pixel_size.invoke_i32(self.0, args)
  m_typed_array__get_dimension_pixel_size.release_args()
  value
}

let m_typed_array__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;", false)
/// Retrieve the Drawable for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getDrawable(int)>
pub fn TypedArray::get_drawable(self : TypedArray, index : Int) -> @JniRuntime.JObject? {
  let value = m_typed_array__get_drawable.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_typed_array__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getFloat", b"(IF)F", false)
/// Retrieve the float value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getFloat(int,%20float)>
pub fn TypedArray::get_float(self : TypedArray, index : Int, def_value : Float) -> Float {
  let args = m_typed_array__get_float.borrow_args(2)
  args.set_i32(0, index)
  args.set_f32(1, def_value)
  let value = m_typed_array__get_float.invoke_f32(self.0, args)
  m_typed_array__get_float.release_args()
  value
}

let m_typed_array__get_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getFont", b"(I)Landroid/graphics/Typeface;", false)
/// Retrieve the Typeface for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getFont(int)>
pub fn TypedArray::get_font(self : TypedArray, index : Int) -> @JniRuntime.JObject? {
  let value = m_typed_array__get_font.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_typed_array__get_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getFraction", b"(IIIF)F", false)
/// Retrieves a fractional unit attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getFraction(int,%20int,%20int,%20float)>
pub fn TypedArray::get_fraction(self : TypedArray, index : Int, base : Int, pbase : Int, def_value : Float) -> Float {
  let args = m_typed_array__get_fraction.borrow_args(4)
  args.set_i32(0, index)
  args.set_i32(1, base)
  args.set_i32(2, pbase)
  args.set_f32(3, def_value)
  let value = m_typed_array__get_fraction.invoke_f32(self.0, args)
  m_typed_array__get_fraction.release_args()
  value
}

let m_typed_array__get_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getIndex", b"(I)I", false)
/// Returns an index in the array that has data.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getIndex(int)>
pub fn TypedArray::get_index(self : TypedArray, at : Int) -> Int {
  let value = m_typed_array__get_index.invoke_i32_i32(self.0, at)
  value
}

let m_typed_array__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getInt", b"(II)I", false)
/// Retrieve the integer value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getInt(int,%20int)>
pub fn TypedArray::get_int(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_int.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_int.invoke_i32(self.0, args)
  m_typed_array__get_int.release_args()
  value
}

let m_typed_array__get_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getInteger", b"(II)I", false)
/// Retrieve the integer value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getInteger(int,%20int)>
pub fn TypedArray::get_integer(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_integer.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_integer.invoke_i32(self.0, args)
  m_typed_array__get_integer.release_args()
  value
}

let m_typed_array__get_layout_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getLayoutDimension", b"(ILjava/lang/String;)I", false)
/// Special version of `#getDimensionPixelSize` for retrieving `android.view.ViewGroup`'s layout_width and layout_height attributes.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getLayoutDimension(int,%20java.lang.String)>
pub fn TypedArray::get_layout_dimension(self : TypedArray, index : Int, name : String) -> Int {
  let args = m_typed_array__get_layout_dimension.borrow_args(2)
  args.set_i32(0, index)
  args.set_string(1, name)
  let value = m_typed_array__get_layout_dimension.invoke_i32(self.0, args)
  args.drop_locals()
  m_typed_array__get_layout_dimension.release_args()
  value
}

let m_typed_array__get_layout_dimension_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getLayoutDimension", b"(II)I", false)
/// Special version of `#getDimensionPixelSize` for retrieving `android.view.ViewGroup`'s layout_width and layout_height attributes.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getLayoutDimension(int,%20int)>
pub fn TypedArray::get_layout_dimension_int(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_layout_dimension_int.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_layout_dimension_int.invoke_i32(self.0, args)
  m_typed_array__get_layout_dimension_int.release_args()
  value
}

let m_typed_array__get_non_resource_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getNonResourceString", b"(I)Ljava/lang/String;", false)
/// Retrieves the string value for the attribute at index, but only if that string comes from an immediate value in an XML file.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getNonResourceString(int)>
pub fn TypedArray::get_non_resource_string(self : TypedArray, index : Int) -> String? {
  let value = m_typed_array__get_non_resource_string.invoke_string_i32(self.0, index)
  value
}

let m_typed_array__get_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getResourceId", b"(II)I", false)
/// Retrieves the resource identifier for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getResourceId(int,%20int)>
pub fn TypedArray::get_resource_id(self : TypedArray, index : Int, def_value : Int) -> Int {
  let args = m_typed_array__get_resource_id.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, def_value)
  let value = m_typed_array__get_resource_id.invoke_i32(self.0, args)
  m_typed_array__get_resource_id.release_args()
  value
}

let m_typed_array__get_source_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getSourceResourceId", b"(II)I", false)
/// Returns the resource ID of the style or layout against which the specified attribute was resolved, otherwise returns defValue.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getSourceResourceId(int,%20int)>
pub fn TypedArray::get_source_resource_id(self : TypedArray, index : Int, default_value : Int) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_typed_array__get_source_resource_id.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, default_value)
  let value = m_typed_array__get_source_resource_id.invoke_i32(self.0, args)
  m_typed_array__get_source_resource_id.release_args()
  value
}
pub fn TypedArray::get_source_resource_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_typed_array__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getString", b"(I)Ljava/lang/String;", false)
/// Retrieves the string value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getString(int)>
pub fn TypedArray::get_string(self : TypedArray, index : Int) -> String? {
  let value = m_typed_array__get_string.invoke_string_i32(self.0, index)
  value
}

let m_typed_array__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getText", b"(I)Ljava/lang/CharSequence;", false)
/// Retrieves the styled string value for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getText(int)>
pub fn TypedArray::get_text(self : TypedArray, index : Int) -> @JavaLang.CharSequence? {
  let value = m_typed_array__get_text.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_typed_array__get_text_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getTextArray", b"(I)[Ljava/lang/CharSequence;", false)
/// Retrieve the CharSequence[] for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getTextArray(int)>
pub fn TypedArray::get_text_array(self : TypedArray, index : Int) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let value = m_typed_array__get_text_array.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_typed_array__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getType", b"(I)I", false)
/// Returns the type of attribute at the specified index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getType(int)>
pub fn TypedArray::get_type(self : TypedArray, index : Int) -> Int {
  let value = m_typed_array__get_type.invoke_i32_i32(self.0, index)
  value
}

let m_typed_array__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getValue", b"(ILandroid/util/TypedValue;)Z", false)
/// Retrieve the raw TypedValue for the attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getValue(int,%20android.util.TypedValue)>
pub fn[T : @AndroidUtil.IsTypedValue] TypedArray::get_value(self : TypedArray, index : Int, out_value : T) -> Bool {
  let args = m_typed_array__get_value.borrow_args(2)
  args.set_i32(0, index)
  let held1 = out_value.as_typed_value().as_jobject()
  args.set_obj(1, held1)
  let value = m_typed_array__get_value.invoke_bool(self.0, args)
  m_typed_array__get_value.release_args()
  @JniRuntime.keepalive(held1)
  value
}

let m_typed_array__has_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"hasValue", b"(I)Z", false)
/// Determines whether there is an attribute at index.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#hasValue(int)>
pub fn TypedArray::has_value(self : TypedArray, index : Int) -> Bool {
  let value = m_typed_array__has_value.invoke_bool_i32(self.0, index)
  value
}

let m_typed_array__has_value_or_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"hasValueOrEmpty", b"(I)Z", false)
/// Determines whether there is an attribute at index, returning `true` if the attribute was explicitly set to `@empty` and `false` only if the attribute was undefined.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#hasValueOrEmpty(int)>
pub fn TypedArray::has_value_or_empty(self : TypedArray, index : Int) -> Bool {
  let value = m_typed_array__has_value_or_empty.invoke_bool_i32(self.0, index)
  value
}

let m_typed_array__index_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getIndexCount", b"()I", false)
/// Returns the number of indices in the array that actually have data.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getIndexCount()>
pub fn TypedArray::index_count(self : TypedArray) -> Int {
  let value = m_typed_array__index_count.invoke_i32_0(self.0)
  value
}

let m_typed_array__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"length", b"()I", false)
/// Returns the number of values in this array.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#length()>
pub fn TypedArray::length(self : TypedArray) -> Int {
  let value = m_typed_array__length.invoke_i32_0(self.0)
  value
}

let m_typed_array__peek_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"peekValue", b"(I)Landroid/util/TypedValue;", false)
/// Retrieve the raw TypedValue for the attribute at index and return a temporary object holding its data.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#peekValue(int)>
pub fn TypedArray::peek_value(self : TypedArray, index : Int) -> @AndroidUtil.TypedValue? {
  let value = m_typed_array__peek_value.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.TypedValue::from_jobject(obj))
  }
}

let m_typed_array__position_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getPositionDescription", b"()Ljava/lang/String;", false)
/// Returns a message about the parser state suitable for printing error messages.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getPositionDescription()>
pub fn TypedArray::position_description(self : TypedArray) -> String? {
  let value = m_typed_array__position_description.invoke_string_0(self.0)
  value
}

let m_typed_array__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"recycle", b"()V", false)
/// Recycles the TypedArray, to be re-used by a later caller.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#recycle()>
pub fn TypedArray::recycle(self : TypedArray) -> Unit {
  m_typed_array__recycle.invoke_void_0(self.0)
}

let m_typed_array__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"getResources", b"()Landroid/content/res/Resources;", false)
/// Returns the Resources object this array was loaded from.
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#getResources()>
pub fn TypedArray::resources(self : TypedArray) -> Resources? {
  let value = m_typed_array__resources.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Resources::from_jobject(obj))
  }
}

let m_typed_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/TypedArray", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/content/res/TypedArray#toString()>
pub fn TypedArray::to_string_(self : TypedArray) -> String? {
  let value = m_typed_array__to_string_.invoke_string_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] TypedArray::cast(obj : T) -> TypedArray? {
  @JniRuntime.cast(obj.as_jobject())
}

