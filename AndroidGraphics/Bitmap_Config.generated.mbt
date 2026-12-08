///|
/// Possible bitmap configurations.
/// signature: Ljava/lang/Enum<Landroid/graphics/Bitmap$Config;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config>
/// java: android.graphics.Bitmap$Config
pub struct Bitmap_Config(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Bitmap_Config with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Bitmap_Config with fn from_jobject(obj) {
  Bitmap_Config(obj)
}

///|
pub impl @JniRuntime.JavaObject for Bitmap_Config with fn static_class_name() {
  Some(b"android/graphics/Bitmap$Config")
}

///|
pub impl Eq for Bitmap_Config with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Bitmap_Config with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Bitmap_Config with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Bitmap_Config with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Bitmap_Config with Eq::{equal, not_equal}

///|
pub extend Bitmap_Config with Hash::{hash_combine, hash}

///|
pub extend Bitmap_Config with Show::{output, to_string}

///|
pub impl @debug.Debug for Bitmap_Config with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Bitmap_Config",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Bitmap_Config with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmap_Config {
  fn as_bitmap_config(Self) -> Bitmap_Config
}

///|
pub impl IsBitmap_Config for Bitmap_Config with fn as_bitmap_config(self) {
  self
}

///|
pub extend Bitmap_Config with IsBitmap_Config::{as_bitmap_config}

///|
pub impl @JavaIo.IsSerializable for Bitmap_Config with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Bitmap_Config with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Bitmap_Config with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Bitmap_Config with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Bitmap_Config with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Bitmap_Config with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Bitmap_Config with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Bitmap_Config with @JavaLang.IsObject::{as_object}

///|
let f_bitmap_config__alpha_8 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"ALPHA_8", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#ALPHA_8>
pub fn Bitmap_Config::get_alpha_8() -> Bitmap_Config {
  match f_bitmap_config__alpha_8.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
let f_bitmap_config__argb_4444 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"ARGB_4444", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#ARGB_4444>
pub fn Bitmap_Config::get_argb_4444() -> Bitmap_Config {
  match f_bitmap_config__argb_4444.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
let f_bitmap_config__argb_8888 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"ARGB_8888", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#ARGB_8888>
pub fn Bitmap_Config::get_argb_8888() -> Bitmap_Config {
  match f_bitmap_config__argb_8888.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
let f_bitmap_config__hardware : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"HARDWARE", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#HARDWARE>
pub fn Bitmap_Config::get_hardware() -> Bitmap_Config {
  match f_bitmap_config__hardware.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
let f_bitmap_config__rgba_1010102 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"RGBA_1010102", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#RGBA_1010102>
pub fn Bitmap_Config::get_rgba_1010102() -> Bitmap_Config raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_bitmap_config__rgba_1010102.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
pub fn Bitmap_Config::rgba_1010102_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_bitmap_config__rgba_f16 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"RGBA_F16", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#RGBA_F16>
pub fn Bitmap_Config::get_rgba_f16() -> Bitmap_Config {
  match f_bitmap_config__rgba_f16.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
let f_bitmap_config__rgb_565 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$Config", b"RGB_565", b"Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#RGB_565>
pub fn Bitmap_Config::get_rgb_565() -> Bitmap_Config {
  match f_bitmap_config__rgb_565.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_Config::from_jobject(obj)
  }
}

///|
let m_bitmap_config__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap$Config", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#valueOf(java.lang.String)>
pub fn Bitmap_Config::value_of(name : String) -> Bitmap_Config? {
  let args = m_bitmap_config__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_bitmap_config__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_bitmap_config__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Bitmap_Config::from_jobject(obj))
  }
}

///|
let m_bitmap_config__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap$Config", b"values", b"()[Landroid/graphics/Bitmap$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.Config#values()>
pub fn Bitmap_Config::values() -> @JniRuntime.JObjectArray[Bitmap_Config]? {
  let value = m_bitmap_config__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Bitmap_Config::cast(
  obj : T,
) -> Bitmap_Config? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Bitmap_Config::name(self : Bitmap_Config) -> String {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Bitmap_Config::ordinal(self : Bitmap_Config) -> Int32 {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Bitmap_Config::to_string_(self : Bitmap_Config) -> String {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Bitmap_Config::equals(
  self : Bitmap_Config,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Bitmap_Config::hash_code(self : Bitmap_Config) -> Int32 {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Bitmap_Config::clone(
  self : Bitmap_Config,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsBitmap_Config] Bitmap_Config::compare_to(
  self : Bitmap_Config,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_bitmap_config())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Bitmap_Config::declaring_class(
  self : Bitmap_Config,
) -> @JavaLang.Class[Bitmap_Config] {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Bitmap_Config::finalize(self : Bitmap_Config) -> Unit {
  let super_ : @JavaLang.Enum[Bitmap_Config] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
