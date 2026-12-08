///|
/// This class holds the current attribute values for a particular theme.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme>
/// java: android.content.res.Resources$Theme
pub struct Resources_Theme(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Resources_Theme with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Resources_Theme with fn from_jobject(obj) {
  Resources_Theme(obj)
}

///|
pub impl @JniRuntime.JavaObject for Resources_Theme with fn static_class_name() {
  Some(b"android/content/res/Resources$Theme")
}

///|
pub impl Eq for Resources_Theme with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Resources_Theme with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Resources_Theme with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Resources_Theme with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Resources_Theme with Eq::{equal, not_equal}

///|
pub extend Resources_Theme with Hash::{hash_combine, hash}

///|
pub extend Resources_Theme with Show::{output, to_string}

///|
pub impl @debug.Debug for Resources_Theme with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Resources_Theme",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Resources_Theme with @debug.Debug::{to_repr}

///|
pub(open) trait IsResources_Theme {
  fn as_resources_theme(Self) -> Resources_Theme
}

///|
pub impl IsResources_Theme for Resources_Theme with fn as_resources_theme(self) {
  self
}

///|
pub extend Resources_Theme with IsResources_Theme::{as_resources_theme}

///|
pub impl @JavaLang.IsObject for Resources_Theme with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Resources_Theme with @JavaLang.IsObject::{as_object}

///|
let m_resources_theme__apply_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"applyStyle", b"(IZ)V", false,
)

///|
/// Place new attribute values into the theme.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#applyStyle(int,%20boolean)>
pub fn Resources_Theme::apply_style(
  self : Resources_Theme,
  res_id : Int32,
  force : Bool,
) -> Unit {
  let args = m_resources_theme__apply_style.borrow_args(2)
  args.set_i32(0, res_id)
  args.set_bool(1, force)
  m_resources_theme__apply_style.invoke_void(self.0, args)
  m_resources_theme__apply_style.release_args()
}

///|
let m_resources_theme__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"getChangingConfigurations", b"()I", false,
)

///|
/// Returns a bit mask of configuration changes that will impact this theme (and thus require completely reloading it).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#getChangingConfigurations()>
pub fn Resources_Theme::changing_configurations(
  self : Resources_Theme,
) -> Int32 {
  let value = m_resources_theme__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_resources_theme__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"dump", b"(ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Print contents of this theme out to the log.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#dump(int,%20java.lang.String,%20java.lang.String)>
pub fn Resources_Theme::dump(
  self : Resources_Theme,
  priority : Int32,
  tag : String,
  prefix : String,
) -> Unit {
  let args = m_resources_theme__dump.borrow_args(3)
  args.set_i32(0, priority)
  args.set_string(1, tag)
  args.set_string(2, prefix)
  m_resources_theme__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_resources_theme__dump.release_args()
}

///|
let m_resources_theme__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Resources_Theme::equals(
  self : Resources_Theme,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_resources_theme__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_resources_theme__get_attribute_resolution_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"getAttributeResolutionStack", b"(III)[I",
  false,
)

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values when making an equivalent call to `#obtainStyledAttributes(AttributeSet, int[], int, int)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#getAttributeResolutionStack(int,%20int,%20int)>
pub fn Resources_Theme::get_attribute_resolution_stack(
  self : Resources_Theme,
  def_style_attr : Int32,
  def_style_res : Int32,
  explicit_style_res : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_resources_theme__get_attribute_resolution_stack.borrow_args(3)
  args.set_i32(0, def_style_attr)
  args.set_i32(1, def_style_res)
  args.set_i32(2, explicit_style_res)
  let value = m_resources_theme__get_attribute_resolution_stack.invoke_obj(
    self.0,
    args,
  )
  m_resources_theme__get_attribute_resolution_stack.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Resources_Theme::get_attribute_resolution_stack_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_resources_theme__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Return a drawable object associated with a particular resource ID and styled for the Theme.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#getDrawable(int)>
pub fn Resources_Theme::get_drawable(
  self : Resources_Theme,
  id : Int32,
) -> @JniRuntime.JObject? {
  let value = m_resources_theme__get_drawable.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_resources_theme__get_explicit_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"getExplicitStyle", b"(Landroid/util/AttributeSet;)I",
  false,
)

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#getExplicitStyle(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] Resources_Theme::get_explicit_style(
  self : Resources_Theme,
  set : T?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match set {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  let value = m_resources_theme__get_explicit_style.invoke_i32_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn Resources_Theme::get_explicit_style_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_resources_theme__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#hashCode()>
pub fn Resources_Theme::hash_code(self : Resources_Theme) -> Int32 {
  let value = m_resources_theme__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_resources_theme__obtain_styled_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"obtainStyledAttributes", b"([I)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Return a TypedArray holding the values defined by Theme which are listed in attrs.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#obtainStyledAttributes(int[])>
pub fn Resources_Theme::obtain_styled_attributes(
  self : Resources_Theme,
  attrs : @JniRuntime.JIntArray,
) -> TypedArray {
  let value = m_resources_theme__obtain_styled_attributes.invoke_obj_obj(
    self.0,
    attrs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypedArray::from_jobject(obj)
  }
}

///|
let m_resources_theme__obtain_styled_attributes_attribute_set_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"obtainStyledAttributes", b"(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Return a TypedArray holding the attribute values in set that are listed in attrs.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] Resources_Theme::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : Resources_Theme,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> TypedArray {
  let args = m_resources_theme__obtain_styled_attributes_attribute_set_array_int_int_int.borrow_args(
    4,
  )
  let held0 = match set {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let value = m_resources_theme__obtain_styled_attributes_attribute_set_array_int_int_int.invoke_obj(
    self.0,
    args,
  )
  m_resources_theme__obtain_styled_attributes_attribute_set_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypedArray::from_jobject(obj)
  }
}

///|
let m_resources_theme__obtain_styled_attributes_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"obtainStyledAttributes", b"(I[I)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Return a TypedArray holding the values defined by the style resource resid which are listed in attrs.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#obtainStyledAttributes(int,%20int[])>
pub fn Resources_Theme::obtain_styled_attributes_int_array_int(
  self : Resources_Theme,
  res_id : Int32,
  attrs : @JniRuntime.JIntArray,
) -> TypedArray {
  let value = m_resources_theme__obtain_styled_attributes_int_array_int.invoke_obj_i32_obj(
    self.0,
    res_id,
    attrs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypedArray::from_jobject(obj)
  }
}

///|
let m_resources_theme__rebase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"rebase", b"()V", false,
)

///|
/// Rebases the theme against the parent Resource object's current configuration by re-applying the styles passed to `#applyStyle(int, boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#rebase()>
pub fn Resources_Theme::rebase(
  self : Resources_Theme,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_resources_theme__rebase.invoke_void_0(self.0)
}

///|
pub fn Resources_Theme::rebase_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_resources_theme__resolve_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"resolveAttribute", b"(ILandroid/util/TypedValue;Z)Z",
  false,
)

///|
/// Retrieve the value of an attribute in the Theme.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#resolveAttribute(int,%20android.util.TypedValue,%20boolean)>
pub fn[T : @AndroidUtil.IsTypedValue] Resources_Theme::resolve_attribute(
  self : Resources_Theme,
  resid : Int32,
  out_value : T,
  resolve_refs : Bool,
) -> Bool {
  let args = m_resources_theme__resolve_attribute.borrow_args(3)
  args.set_i32(0, resid)
  let held1 = out_value.as_typed_value().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, resolve_refs)
  let value = m_resources_theme__resolve_attribute.invoke_bool(self.0, args)
  m_resources_theme__resolve_attribute.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_resources_theme__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Returns the resources to which this theme belongs.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#getResources()>
pub fn Resources_Theme::resources(self : Resources_Theme) -> Resources? {
  let value = m_resources_theme__resources.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Resources::from_jobject(obj))
  }
}

///|
let m_resources_theme__set_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"setTo", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Set this theme to hold the same contents as the theme other.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#setTo(android.content.res.Resources.Theme)>
pub fn[T : IsResources_Theme] Resources_Theme::set_to(
  self : Resources_Theme,
  other : T,
) -> Unit {
  m_resources_theme__set_to.invoke_void_obj(
    self.0,
    other.as_resources_theme().as_jobject(),
  )
}

///|
let m_resources_theme__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$Theme", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.Theme#toString()>
pub fn Resources_Theme::to_string_(self : Resources_Theme) -> String? {
  let value = m_resources_theme__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Resources_Theme::cast(
  obj : T,
) -> Resources_Theme? {
  @JniRuntime.cast(obj.as_jobject())
}
