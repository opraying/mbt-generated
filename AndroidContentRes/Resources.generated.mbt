/// Class for accessing an application's resources.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources>
/// java: android.content.res.Resources
pub struct Resources(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Resources with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Resources with from_jobject(obj) {
  Resources(obj)
}

pub impl @JniRuntime.JavaObject for Resources with static_class_name() {
  Some(b"android/content/res/Resources")
}

pub impl Eq for Resources with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Resources with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Resources with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Resources with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Resources with Eq::{equal, not_equal}

pub extend Resources with Hash::{hash_combine, hash}

pub extend Resources with Show::{output, to_string}

pub impl @debug.Debug for Resources with to_repr(self) {
  @debug.Repr::opaque_("Resources", @debug.Repr::literal(self.0.to_string()))
}

pub extend Resources with @debug.Debug::{to_repr}

pub(open) trait IsResources {
  as_resources(Self) -> Resources
}

pub impl IsResources for Resources with as_resources(self) {
  self
}

pub extend Resources with IsResources::{as_resources}

pub impl @JavaLang.IsObject for Resources with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Resources with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/content/res/Resources#ID_NULL>
pub const Resources_ID_NULL : Int = 0

let m_resources__add_loaders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"addLoaders", b"([Landroid/content/res/loader/ResourcesLoader;)V", false)
/// Adds a loader to the list of loaders.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#addLoaders(android.content.res.loader.ResourcesLoader[])>
pub fn Resources::add_loaders(self : Resources, loaders : @JniRuntime.JObjectArray[@AndroidContentResLoader.ResourcesLoader]) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_resources__add_loaders.invoke_void_obj(self.0, loaders.as_jobject())
}
pub fn Resources::add_loaders_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_resources__assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getAssets", b"()Landroid/content/res/AssetManager;", false)
/// Retrieve underlying AssetManager storage for these resources.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getAssets()>
pub fn Resources::assets(self : Resources) -> AssetManager? {
  let value = m_resources__assets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AssetManager::from_jobject(obj))
  }
}

let m_resources__configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getConfiguration", b"()Landroid/content/res/Configuration;", false)
/// Return the current configuration that is in effect for this resource object.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getConfiguration()>
pub fn Resources::configuration(self : Resources) -> Configuration? {
  let value = m_resources__configuration.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Configuration::from_jobject(obj))
  }
}

let m_resources__display_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDisplayMetrics", b"()Landroid/util/DisplayMetrics;", false)
/// Returns the current display metrics that are in effect for this resource object.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDisplayMetrics()>
pub fn Resources::display_metrics(self : Resources) -> @AndroidUtil.DisplayMetrics? {
  let value = m_resources__display_metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.DisplayMetrics::from_jobject(obj))
  }
}

let m_resources__finish_preloading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"finishPreloading", b"()V", false)
/// Called by zygote when it is done preloading resources, to change back to normal Resources operation.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#finishPreloading()>
pub fn Resources::finish_preloading(self : Resources) -> Unit {
  m_resources__finish_preloading.invoke_void_0(self.0)
}

let m_resources__flush_layout_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"flushLayoutCache", b"()V", false)
/// Call this to remove all cached loaded layout resources from the Resources object.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#flushLayoutCache()>
pub fn Resources::flush_layout_cache(self : Resources) -> Unit {
  m_resources__flush_layout_cache.invoke_void_0(self.0)
}

let m_resources__get_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getAnimation", b"(I)Landroid/content/res/XmlResourceParser;", false)
/// Return an XmlResourceParser through which you can read an animation description for the given resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getAnimation(int)>
pub fn Resources::get_animation(self : Resources, id : Int) -> XmlResourceParser {
  let value = m_resources__get_animation.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlResourceParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => XmlResourceParser::from_jobject(obj)
  }
}

let m_resources__get_attribute_set_source_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getAttributeSetSourceResId", b"(Landroid/util/AttributeSet;)I", true)
/// Returns the resource ID of the resource that was used to create this AttributeSet.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getAttributeSetSourceResId(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] Resources::get_attribute_set_source_res_id(set : T?) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match set {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  let value = m_resources__get_attribute_set_source_res_id.invoke_static_i32_obj(held0)
  value
}
pub fn Resources::get_attribute_set_source_res_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_resources__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getBoolean", b"(I)Z", false)
/// Return a boolean associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getBoolean(int)>
pub fn Resources::get_boolean(self : Resources, id : Int) -> Bool {
  let value = m_resources__get_boolean.invoke_bool_i32(self.0, id)
  value
}

let m_resources__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getColor", b"(I)I", false)
/// Returns a color integer associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getColor(int)>
pub fn Resources::get_color(self : Resources, id : Int) -> Int {
  let value = m_resources__get_color.invoke_i32_i32(self.0, id)
  value
}

let m_resources__get_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getColorStateList", b"(I)Landroid/content/res/ColorStateList;", false)
/// Returns a color state list associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getColorStateList(int)>
pub fn Resources::get_color_state_list(self : Resources, id : Int) -> ColorStateList {
  let value = m_resources__get_color_state_list.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

let m_resources__get_color_state_list_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getColorStateList", b"(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;", false)
/// Returns a themed color state list associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getColorStateList(int,%20android.content.res.Resources.Theme)>
pub fn[T : IsResources_Theme] Resources::get_color_state_list_theme(self : Resources, id : Int, theme : T?) -> ColorStateList {
  let args = m_resources__get_color_state_list_theme.borrow_args(2)
  args.set_i32(0, id)
  let held1 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_resources__get_color_state_list_theme.invoke_obj(self.0, args)
  m_resources__get_color_state_list_theme.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

let m_resources__get_color_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getColor", b"(ILandroid/content/res/Resources$Theme;)I", false)
/// Returns a themed color integer associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getColor(int,%20android.content.res.Resources.Theme)>
pub fn[T : IsResources_Theme] Resources::get_color_theme(self : Resources, id : Int, theme : T?) -> Int {
  let args = m_resources__get_color_theme.borrow_args(2)
  args.set_i32(0, id)
  let held1 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_resources__get_color_theme.invoke_i32(self.0, args)
  m_resources__get_color_theme.release_args()
  @JniRuntime.keepalive(held1)
  value
}

let m_resources__get_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDimension", b"(I)F", false)
/// Retrieve a dimensional for a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDimension(int)>
pub fn Resources::get_dimension(self : Resources, id : Int) -> Float {
  let value = m_resources__get_dimension.invoke_f32_i32(self.0, id)
  value
}

let m_resources__get_dimension_pixel_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDimensionPixelOffset", b"(I)I", false)
/// Retrieve a dimensional for a particular resource ID for use as an offset in raw pixels.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDimensionPixelOffset(int)>
pub fn Resources::get_dimension_pixel_offset(self : Resources, id : Int) -> Int {
  let value = m_resources__get_dimension_pixel_offset.invoke_i32_i32(self.0, id)
  value
}

let m_resources__get_dimension_pixel_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDimensionPixelSize", b"(I)I", false)
/// Retrieve a dimensional for a particular resource ID for use as a size in raw pixels.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDimensionPixelSize(int)>
pub fn Resources::get_dimension_pixel_size(self : Resources, id : Int) -> Int {
  let value = m_resources__get_dimension_pixel_size.invoke_i32_i32(self.0, id)
  value
}

let m_resources__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;", false)
/// Return a drawable object associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDrawable(int)>
pub fn Resources::get_drawable(self : Resources, id : Int) -> @JniRuntime.JObject? {
  let value = m_resources__get_drawable.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_resources__get_drawable_for_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDrawableForDensity", b"(II)Landroid/graphics/drawable/Drawable;", false)
/// Return a drawable object associated with a particular resource ID for the given screen density in DPI.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDrawableForDensity(int,%20int)>
pub fn Resources::get_drawable_for_density(self : Resources, id : Int, density : Int) -> @JniRuntime.JObject? {
  let args = m_resources__get_drawable_for_density.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, density)
  let value = m_resources__get_drawable_for_density.invoke_obj(self.0, args)
  m_resources__get_drawable_for_density.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_resources__get_drawable_for_density_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDrawableForDensity", b"(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;", false)
/// Return a drawable object associated with a particular resource ID for the given screen density in DPI and styled for the specified theme.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDrawableForDensity(int,%20int,%20android.content.res.Resources.Theme)>
pub fn[T : IsResources_Theme] Resources::get_drawable_for_density_theme(self : Resources, id : Int, density : Int, theme : T?) -> @JniRuntime.JObject? {
  let args = m_resources__get_drawable_for_density_theme.borrow_args(3)
  args.set_i32(0, id)
  args.set_i32(1, density)
  let held2 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_resources__get_drawable_for_density_theme.invoke_obj(self.0, args)
  m_resources__get_drawable_for_density_theme.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_resources__get_drawable_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getDrawable", b"(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;", false)
/// Return a drawable object associated with a particular resource ID and styled for the specified theme.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getDrawable(int,%20android.content.res.Resources.Theme)>
pub fn[T : IsResources_Theme] Resources::get_drawable_theme(self : Resources, id : Int, theme : T?) -> @JniRuntime.JObject? {
  let args = m_resources__get_drawable_theme.borrow_args(2)
  args.set_i32(0, id)
  let held1 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_resources__get_drawable_theme.invoke_obj(self.0, args)
  m_resources__get_drawable_theme.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_resources__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getFloat", b"(I)F", false)
/// Retrieve a floating-point value for a particular resource ID.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getFloat(int)>
pub fn Resources::get_float(self : Resources, id : Int) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_resources__get_float.invoke_f32_i32(self.0, id)
  value
}
pub fn Resources::get_float_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_resources__get_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getFont", b"(I)Landroid/graphics/Typeface;", false)
/// Return the Typeface value associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getFont(int)>
pub fn Resources::get_font(self : Resources, id : Int) -> @JniRuntime.JObject {
  let value = m_resources__get_font.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

let m_resources__get_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getFraction", b"(III)F", false)
/// Retrieve a fractional unit for a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getFraction(int,%20int,%20int)>
pub fn Resources::get_fraction(self : Resources, id : Int, base : Int, pbase : Int) -> Float {
  let args = m_resources__get_fraction.borrow_args(3)
  args.set_i32(0, id)
  args.set_i32(1, base)
  args.set_i32(2, pbase)
  let value = m_resources__get_fraction.invoke_f32(self.0, args)
  m_resources__get_fraction.release_args()
  value
}

let m_resources__get_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getIdentifier", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I", false)
/// Return a resource identifier for the given resource name.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getIdentifier(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn Resources::get_identifier(self : Resources, name : String, def_type : String, def_package : String) -> Int {
  let args = m_resources__get_identifier.borrow_args(3)
  args.set_string(0, name)
  args.set_string(1, def_type)
  args.set_string(2, def_package)
  let value = m_resources__get_identifier.invoke_i32(self.0, args)
  args.drop_locals()
  m_resources__get_identifier.release_args()
  value
}

let m_resources__get_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getIntArray", b"(I)[I", false)
/// Return the int array associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getIntArray(int)>
pub fn Resources::get_int_array(self : Resources, id : Int) -> @JniRuntime.JIntArray {
  let value = m_resources__get_int_array.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

let m_resources__get_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getInteger", b"(I)I", false)
/// Return an integer associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getInteger(int)>
pub fn Resources::get_integer(self : Resources, id : Int) -> Int {
  let value = m_resources__get_integer.invoke_i32_i32(self.0, id)
  value
}

let m_resources__get_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getLayout", b"(I)Landroid/content/res/XmlResourceParser;", false)
/// Return an XmlResourceParser through which you can read a view layout description for the given resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getLayout(int)>
pub fn Resources::get_layout(self : Resources, id : Int) -> XmlResourceParser {
  let value = m_resources__get_layout.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlResourceParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => XmlResourceParser::from_jobject(obj)
  }
}

let m_resources__get_movie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getMovie", b"(I)Landroid/graphics/Movie;", false)
/// Return a movie object associated with the particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getMovie(int)>
pub fn Resources::get_movie(self : Resources, id : Int) -> @JniRuntime.JObject? {
  let value = m_resources__get_movie.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_resources__get_quantity_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getQuantityString", b"(II)Ljava/lang/String;", false)
/// Returns the string necessary for grammatically correct pluralization of the given resource ID for the given quantity.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getQuantityString(int,%20int)>
pub fn Resources::get_quantity_string(self : Resources, id : Int, quantity : Int) -> String {
  let args = m_resources__get_quantity_string.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, quantity)
  let value = m_resources__get_quantity_string.invoke_string(self.0, args)
  m_resources__get_quantity_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

let m_resources__get_quantity_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getQuantityString", b"(II[Ljava/lang/Object;)Ljava/lang/String;", false)
/// Formats the string necessary for grammatically correct pluralization of the given resource ID for the given quantity, using the given arguments.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getQuantityString(int,%20int,%20java.lang.Object[])>
pub fn Resources::get_quantity_string_array_object(self : Resources, id : Int, quantity : Int, format_args : @JniRuntime.JObjectArray[@JavaLang.Object]) -> String {
  let args = m_resources__get_quantity_string_array_object.borrow_args(3)
  args.set_i32(0, id)
  args.set_i32(1, quantity)
  let held2 = format_args.as_jobject()
  args.set_obj(2, held2)
  let value = m_resources__get_quantity_string_array_object.invoke_string(self.0, args)
  m_resources__get_quantity_string_array_object.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

let m_resources__get_quantity_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getQuantityText", b"(II)Ljava/lang/CharSequence;", false)
/// Returns the character sequence necessary for grammatically correct pluralization of the given resource ID for the given quantity.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getQuantityText(int,%20int)>
pub fn Resources::get_quantity_text(self : Resources, id : Int, quantity : Int) -> @JavaLang.CharSequence {
  let args = m_resources__get_quantity_text.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, quantity)
  let value = m_resources__get_quantity_text.invoke_obj(self.0, args)
  m_resources__get_quantity_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

let m_resources__get_resource_entry_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getResourceEntryName", b"(I)Ljava/lang/String;", false)
/// Return the entry name for a given resource identifier.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getResourceEntryName(int)>
pub fn Resources::get_resource_entry_name(self : Resources, resid : Int) -> String? {
  let value = m_resources__get_resource_entry_name.invoke_string_i32(self.0, resid)
  value
}

let m_resources__get_resource_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getResourceName", b"(I)Ljava/lang/String;", false)
/// Return the full name for a given resource identifier.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getResourceName(int)>
pub fn Resources::get_resource_name(self : Resources, resid : Int) -> String? {
  let value = m_resources__get_resource_name.invoke_string_i32(self.0, resid)
  value
}

let m_resources__get_resource_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getResourcePackageName", b"(I)Ljava/lang/String;", false)
/// Return the package name for a given resource identifier.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getResourcePackageName(int)>
pub fn Resources::get_resource_package_name(self : Resources, resid : Int) -> String? {
  let value = m_resources__get_resource_package_name.invoke_string_i32(self.0, resid)
  value
}

let m_resources__get_resource_type_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getResourceTypeName", b"(I)Ljava/lang/String;", false)
/// Return the type name for a given resource identifier.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getResourceTypeName(int)>
pub fn Resources::get_resource_type_name(self : Resources, resid : Int) -> String? {
  let value = m_resources__get_resource_type_name.invoke_string_i32(self.0, resid)
  value
}

let m_resources__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getString", b"(I)Ljava/lang/String;", false)
/// Return the string value associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getString(int)>
pub fn Resources::get_string(self : Resources, id : Int) -> String {
  let value = m_resources__get_string.invoke_string_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

let m_resources__get_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getStringArray", b"(I)[Ljava/lang/String;", false)
/// Return the string array associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getStringArray(int)>
pub fn Resources::get_string_array(self : Resources, id : Int) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_resources__get_string_array.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

let m_resources__get_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getString", b"(I[Ljava/lang/Object;)Ljava/lang/String;", false)
/// Return the string value associated with a particular resource ID, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getString(int,%20java.lang.Object[])>
pub fn Resources::get_string_array_object(self : Resources, id : Int, format_args : @JniRuntime.JObjectArray[@JavaLang.Object]) -> String {
  let args = m_resources__get_string_array_object.borrow_args(2)
  args.set_i32(0, id)
  let held1 = format_args.as_jobject()
  args.set_obj(1, held1)
  let value = m_resources__get_string_array_object.invoke_string(self.0, args)
  m_resources__get_string_array_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

let m_resources__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getText", b"(I)Ljava/lang/CharSequence;", false)
/// Return the string value associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getText(int)>
pub fn Resources::get_text(self : Resources, id : Int) -> @JavaLang.CharSequence {
  let value = m_resources__get_text.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

let m_resources__get_text_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getTextArray", b"(I)[Ljava/lang/CharSequence;", false)
/// Return the styled text array associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getTextArray(int)>
pub fn Resources::get_text_array(self : Resources, id : Int) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence] {
  let value = m_resources__get_text_array.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

let m_resources__get_text_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getText", b"(ILjava/lang/CharSequence;)Ljava/lang/CharSequence;", false)
/// Return the string value associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getText(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Resources::get_text_char_sequence(self : Resources, id : Int, def : T) -> @JavaLang.CharSequence? {
  let args = m_resources__get_text_char_sequence.borrow_args(2)
  args.set_i32(0, id)
  let held1 = def.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_resources__get_text_char_sequence.invoke_obj(self.0, args)
  m_resources__get_text_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_resources__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getValue", b"(Ljava/lang/String;Landroid/util/TypedValue;Z)V", false)
/// Return the raw data associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getValue(java.lang.String,%20android.util.TypedValue,%20boolean)>
pub fn[T : @AndroidUtil.IsTypedValue] Resources::get_value(self : Resources, name : String, out_value : T, resolve_refs : Bool) -> Unit {
  let args = m_resources__get_value.borrow_args(3)
  args.set_string(0, name)
  let held1 = out_value.as_typed_value().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, resolve_refs)
  m_resources__get_value.invoke_void(self.0, args)
  args.drop_locals()
  m_resources__get_value.release_args()
  @JniRuntime.keepalive(held1)
}

let m_resources__get_value_for_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getValueForDensity", b"(IILandroid/util/TypedValue;Z)V", false)
/// Get the raw value associated with a resource with associated density.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getValueForDensity(int,%20int,%20android.util.TypedValue,%20boolean)>
pub fn[T : @AndroidUtil.IsTypedValue] Resources::get_value_for_density(self : Resources, id : Int, density : Int, out_value : T, resolve_refs : Bool) -> Unit {
  let args = m_resources__get_value_for_density.borrow_args(4)
  args.set_i32(0, id)
  args.set_i32(1, density)
  let held2 = out_value.as_typed_value().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, resolve_refs)
  m_resources__get_value_for_density.invoke_void(self.0, args)
  m_resources__get_value_for_density.release_args()
  @JniRuntime.keepalive(held2)
}

let m_resources__get_value_int_typed_value_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getValue", b"(ILandroid/util/TypedValue;Z)V", false)
/// Return the raw data associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getValue(int,%20android.util.TypedValue,%20boolean)>
pub fn[T : @AndroidUtil.IsTypedValue] Resources::get_value_int_typed_value_bool(self : Resources, id : Int, out_value : T, resolve_refs : Bool) -> Unit {
  let args = m_resources__get_value_int_typed_value_bool.borrow_args(3)
  args.set_i32(0, id)
  let held1 = out_value.as_typed_value().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, resolve_refs)
  m_resources__get_value_int_typed_value_bool.invoke_void(self.0, args)
  m_resources__get_value_int_typed_value_bool.release_args()
  @JniRuntime.keepalive(held1)
}

let m_resources__get_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getXml", b"(I)Landroid/content/res/XmlResourceParser;", false)
/// Return an XmlResourceParser through which you can read a generic XML resource for the given resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getXml(int)>
pub fn Resources::get_xml(self : Resources, id : Int) -> XmlResourceParser {
  let value = m_resources__get_xml.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlResourceParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => XmlResourceParser::from_jobject(obj)
  }
}

let m_resources__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"<init>", b"(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V", false)
/// Create a new Resources object on top of an existing set of assets in an AssetManager.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#Resources(android.content.res.AssetManager,%20android.util.DisplayMetrics,%20android.content.res.Configuration)>
pub fn[T0 : IsAssetManager, T1 : @AndroidUtil.IsDisplayMetrics, T2 : IsConfiguration] Resources::new(assets : T0, metrics : T1, config : T2) -> Resources {
  let args = m_resources__new.borrow_args(3)
  let held0 = assets.as_asset_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = metrics.as_display_metrics().as_jobject()
  args.set_obj(1, held1)
  let held2 = config.as_configuration().as_jobject()
  args.set_obj(2, held2)
  let made = m_resources__new.invoke_new(args)
  m_resources__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Resources::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Resources::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_resources__new_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"newTheme", b"()Landroid/content/res/Resources$Theme;", false)
/// Generate a new Theme object for this set of Resources.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#newTheme()>
pub fn Resources::new_theme(self : Resources) -> Resources_Theme? {
  let value = m_resources__new_theme.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Resources_Theme::from_jobject(obj))
  }
}

let m_resources__obtain_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"obtainAttributes", b"(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;", false)
/// Retrieve a set of basic attribute values from an AttributeSet, not performing styling of them using a theme and/or style resources.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#obtainAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] Resources::obtain_attributes(self : Resources, set : T, attrs : @JniRuntime.JIntArray) -> TypedArray? {
  let args = m_resources__obtain_attributes.borrow_args(2)
  let held0 = set.as_attribute_set().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  let value = m_resources__obtain_attributes.invoke_obj(self.0, args)
  m_resources__obtain_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(TypedArray::from_jobject(obj))
  }
}

let m_resources__obtain_typed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"obtainTypedArray", b"(I)Landroid/content/res/TypedArray;", false)
/// Return an array of heterogeneous values.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#obtainTypedArray(int)>
pub fn Resources::obtain_typed_array(self : Resources, id : Int) -> TypedArray {
  let value = m_resources__obtain_typed_array.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypedArray::from_jobject(obj)
  }
}

let m_resources__open_raw_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"openRawResource", b"(I)Ljava/io/InputStream;", false)
/// Open a data stream for reading a raw resource.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#openRawResource(int)>
pub fn Resources::open_raw_resource(self : Resources, id : Int) -> @JavaIo.InputStream {
  let value = m_resources__open_raw_resource.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

let m_resources__open_raw_resource_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"openRawResourceFd", b"(I)Landroid/content/res/AssetFileDescriptor;", false)
/// Open a file descriptor for reading a raw resource.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#openRawResourceFd(int)>
pub fn Resources::open_raw_resource_fd(self : Resources, id : Int) -> AssetFileDescriptor? {
  let value = m_resources__open_raw_resource_fd.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(AssetFileDescriptor::from_jobject(obj))
  }
}

let m_resources__open_raw_resource_typed_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"openRawResource", b"(ILandroid/util/TypedValue;)Ljava/io/InputStream;", false)
/// Open a data stream for reading a raw resource.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#openRawResource(int,%20android.util.TypedValue)>
pub fn[T : @AndroidUtil.IsTypedValue] Resources::open_raw_resource_typed_value(self : Resources, id : Int, value : T) -> @JavaIo.InputStream {
  let args = m_resources__open_raw_resource_typed_value.borrow_args(2)
  args.set_i32(0, id)
  let held1 = value.as_typed_value().as_jobject()
  args.set_obj(1, held1)
  let value = m_resources__open_raw_resource_typed_value.invoke_obj(self.0, args)
  m_resources__open_raw_resource_typed_value.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

let m_resources__parse_bundle_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"parseBundleExtra", b"(Ljava/lang/String;Landroid/util/AttributeSet;Landroid/os/Bundle;)V", false)
/// Parse a name/value pair out of an XML tag holding that data.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#parseBundleExtra(java.lang.String,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[T1 : @AndroidUtil.IsAttributeSet, T2 : @AndroidOs.IsBundle] Resources::parse_bundle_extra(self : Resources, tag_name : String, attrs : T1, out_bundle : T2) -> Unit raise @JniRuntime.JniError {
  let args = m_resources__parse_bundle_extra.borrow_args(3)
  args.set_string(0, tag_name)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_bundle.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_resources__parse_bundle_extra.invoke_void(self.0, args)
  args.drop_locals()
  m_resources__parse_bundle_extra.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

let m_resources__parse_bundle_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"parseBundleExtras", b"(Landroid/content/res/XmlResourceParser;Landroid/os/Bundle;)V", false)
/// Parse a series of `android.R.styleable#Extra &lt;extra&gt;` tags from an XML file.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#parseBundleExtras(android.content.res.XmlResourceParser,%20android.os.Bundle)>
pub fn[T0 : IsXmlResourceParser, T1 : @AndroidOs.IsBundle] Resources::parse_bundle_extras(self : Resources, parser : T0, out_bundle : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_resources__parse_bundle_extras.borrow_args(2)
  let held0 = parser.as_xml_resource_parser().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_bundle.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_resources__parse_bundle_extras.invoke_void(self.0, args)
  m_resources__parse_bundle_extras.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_resources__register_resource_paths : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"registerResourcePaths", b"(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)V", true)
/// Register the resources paths of a package (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#registerResourcePaths(java.lang.String,%20android.content.pm.ApplicationInfo)>
pub fn Resources::register_resource_paths(unique_id : String, app_info : @JniRuntime.JObject) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_resources__register_resource_paths.borrow_args(2)
  args.set_string(0, unique_id)
  let held1 = app_info.as_jobject()
  args.set_obj(1, held1)
  m_resources__register_resource_paths.invoke_static_void(args)
  args.drop_locals()
  m_resources__register_resource_paths.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn Resources::register_resource_paths_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_resources__remove_loaders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"removeLoaders", b"([Landroid/content/res/loader/ResourcesLoader;)V", false)
/// Removes loaders from the list of loaders.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#removeLoaders(android.content.res.loader.ResourcesLoader[])>
pub fn Resources::remove_loaders(self : Resources, loaders : @JniRuntime.JObjectArray[@AndroidContentResLoader.ResourcesLoader]) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_resources__remove_loaders.invoke_void_obj(self.0, loaders.as_jobject())
}
pub fn Resources::remove_loaders_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_resources__system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"getSystem", b"()Landroid/content/res/Resources;", true)
/// Return a global shared Resources object that provides access to only system resources (no application resources), is not configured for the current screen (can not use dimension units,
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getSystem()>
pub fn Resources::system() -> Resources? {
  let value = m_resources__system.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Resources::from_jobject(obj))
  }
}

let m_resources__update_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/res/Resources", b"updateConfiguration", b"(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V", false)
/// Store the newly updated configuration.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#updateConfiguration(android.content.res.Configuration,%20android.util.DisplayMetrics)>
pub fn[T0 : IsConfiguration, T1 : @AndroidUtil.IsDisplayMetrics] Resources::update_configuration(self : Resources, config : T0, metrics : T1) -> Unit {
  let args = m_resources__update_configuration.borrow_args(2)
  let held0 = config.as_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = metrics.as_display_metrics().as_jobject()
  args.set_obj(1, held1)
  m_resources__update_configuration.invoke_void(self.0, args)
  m_resources__update_configuration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Resources::cast(obj : T) -> Resources? {
  @JniRuntime.cast(obj.as_jobject())
}

