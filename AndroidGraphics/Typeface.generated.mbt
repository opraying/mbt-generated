///|
/// The Typeface class specifies the typeface and intrinsic style of a font.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface>
/// java: android.graphics.Typeface
pub struct Typeface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Typeface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Typeface with fn from_jobject(obj) {
  Typeface(obj)
}

///|
pub impl @JniRuntime.JavaObject for Typeface with fn static_class_name() {
  Some(b"android/graphics/Typeface")
}

///|
pub impl Eq for Typeface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Typeface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Typeface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Typeface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Typeface with Eq::{equal, not_equal}

///|
pub extend Typeface with Hash::{hash_combine, hash}

///|
pub extend Typeface with Show::{output, to_string}

///|
pub impl @debug.Debug for Typeface with fn to_repr(self) {
  @debug.Repr::opaque_("Typeface", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Typeface with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeface {
  fn as_typeface(Self) -> Typeface
}

///|
pub impl IsTypeface for Typeface with fn as_typeface(self) {
  self
}

///|
pub extend Typeface with IsTypeface::{as_typeface}

///|
pub impl @JavaLang.IsObject for Typeface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Typeface with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#BOLD>
pub const Typeface_BOLD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#BOLD_ITALIC>
pub const Typeface_BOLD_ITALIC : Int32 = 3

///|
let f_typeface__default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Typeface", b"DEFAULT", b"Landroid/graphics/Typeface;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#DEFAULT>
pub fn Typeface::get_default() -> Typeface? {
  match f_typeface__default.get_static_obj() {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let f_typeface__default_bold : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Typeface", b"DEFAULT_BOLD", b"Landroid/graphics/Typeface;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#DEFAULT_BOLD>
pub fn Typeface::get_default_bold() -> Typeface? {
  match f_typeface__default_bold.get_static_obj() {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#ITALIC>
pub const Typeface_ITALIC : Int32 = 2

///|
let f_typeface__monospace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Typeface", b"MONOSPACE", b"Landroid/graphics/Typeface;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#MONOSPACE>
pub fn Typeface::get_monospace() -> Typeface? {
  match f_typeface__monospace.get_static_obj() {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#NORMAL>
pub const Typeface_NORMAL : Int32 = 0

///|
let f_typeface__sans_serif : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Typeface", b"SANS_SERIF", b"Landroid/graphics/Typeface;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#SANS_SERIF>
pub fn Typeface::get_sans_serif() -> Typeface? {
  match f_typeface__sans_serif.get_static_obj() {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let f_typeface__serif : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Typeface", b"SERIF", b"Landroid/graphics/Typeface;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#SERIF>
pub fn Typeface::get_serif() -> Typeface? {
  match f_typeface__serif.get_static_obj() {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"create", b"(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a typeface object that best matches the specified existing typeface and the specified Style.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#create(android.graphics.Typeface,%20int)>
pub fn[T : IsTypeface] Typeface::create(family : T, style : Int32) -> Typeface? {
  let args = m_typeface__create.borrow_args(2)
  let held0 = family.as_typeface().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, style)
  let value = m_typeface__create.invoke_static_obj(args)
  m_typeface__create.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__create_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"create", b"(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;",
  true,
)

///|
/// Creates a typeface object that best matches the specified existing typeface and the specified weight and italic style
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#create(android.graphics.Typeface,%20int,%20boolean)>
pub fn[T : IsTypeface] Typeface::create_bool(
  family : T?,
  weight : Int32,
  italic : Bool,
) -> Typeface raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_typeface__create_bool.borrow_args(3)
  let held0 = match family {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, weight)
  args.set_bool(2, italic)
  let value = m_typeface__create_bool.invoke_static_obj(args)
  m_typeface__create_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface::from_jobject(obj)
  }
}

///|
pub fn Typeface::create_bool_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_typeface__create_from_asset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"createFromAsset", b"(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a new typeface from the specified font data.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#createFromAsset(android.content.res.AssetManager,%20java.lang.String)>
pub fn[T : @AndroidContentRes.IsAssetManager] Typeface::create_from_asset(
  mgr : T,
  path : String,
) -> Typeface? {
  let args = m_typeface__create_from_asset.borrow_args(2)
  let held0 = mgr.as_asset_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, path)
  let value = m_typeface__create_from_asset.invoke_static_obj(args)
  args.drop_locals()
  m_typeface__create_from_asset.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__create_from_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"createFromFile", b"(Ljava/io/File;)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a new typeface from the specified font file.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#createFromFile(java.io.File)>
pub fn[T : @JavaIo.IsFile] Typeface::create_from_file(file : T?) -> Typeface? {
  let held0 = match file {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file().as_jobject()
  }
  let value = m_typeface__create_from_file.invoke_static_obj_obj(held0)
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__create_from_file_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"createFromFile", b"(Ljava/lang/String;)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a new typeface from the specified font file.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#createFromFile(java.lang.String)>
pub fn Typeface::create_from_file_string(path : String?) -> Typeface? {
  let args = m_typeface__create_from_file_string.borrow_args(1)
  args.set_string_opt(0, path)
  let value = m_typeface__create_from_file_string.invoke_static_obj(args)
  args.drop_locals()
  m_typeface__create_from_file_string.release_args()
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__create_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"create", b"(Ljava/lang/String;I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a typeface object given a family name, and option style information.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#create(java.lang.String,%20int)>
pub fn Typeface::create_string_int(
  family_name : String,
  style : Int32,
) -> Typeface? {
  let args = m_typeface__create_string_int.borrow_args(2)
  args.set_string(0, family_name)
  args.set_i32(1, style)
  let value = m_typeface__create_string_int.invoke_static_obj(args)
  args.drop_locals()
  m_typeface__create_string_int.release_args()
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__default_from_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"defaultFromStyle", b"(I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Returns one of the default typeface objects, based on the specified style
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#defaultFromStyle(int)>
pub fn Typeface::default_from_style(style : Int32) -> Typeface? {
  let value = m_typeface__default_from_style.invoke_static_obj_i32(style)
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Typeface::equals(self : Typeface, o : T) -> Bool {
  let value = m_typeface__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_typeface__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#hashCode()>
pub fn Typeface::hash_code(self : Typeface) -> Int32 {
  let value = m_typeface__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_typeface__is_bold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"isBold", b"()Z", false,
)

///|
/// Returns true if getStyle() has the BOLD bit set.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#isBold()>
pub fn Typeface::is_bold(self : Typeface) -> Bool {
  let value = m_typeface__is_bold.invoke_bool_0(self.0)
  value
}

///|
let m_typeface__is_italic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"isItalic", b"()Z", false,
)

///|
/// Returns true if getStyle() has the ITALIC bit set.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#isItalic()>
pub fn Typeface::is_italic(self : Typeface) -> Bool {
  let value = m_typeface__is_italic.invoke_bool_0(self.0)
  value
}

///|
let m_typeface__style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"getStyle", b"()I", false,
)

///|
/// Returns the typeface's intrinsic style attributes
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#getStyle()>
pub fn Typeface::style(self : Typeface) -> Int32 {
  let value = m_typeface__style.invoke_i32_0(self.0)
  value
}

///|
let m_typeface__system_font_family_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"getSystemFontFamilyName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the system font family name if the typeface was created from a system font family, otherwise returns null.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#getSystemFontFamilyName()>
pub fn Typeface::system_font_family_name(
  self : Typeface,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_typeface__system_font_family_name.invoke_string_0(self.0)
  value
}

///|
pub fn Typeface::system_font_family_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_typeface__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface", b"getWeight", b"()I", false,
)

///|
/// Returns the typeface's weight value
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface#getWeight()>
pub fn Typeface::weight(self : Typeface) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_typeface__weight.invoke_i32_0(self.0)
  value
}

///|
pub fn Typeface::weight_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Typeface::cast(obj : T) -> Typeface? {
  @JniRuntime.cast(obj.as_jobject())
}
