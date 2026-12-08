///|
/// Specifies the known formats a bitmap can be compressed into
/// signature: Ljava/lang/Enum<Landroid/graphics/Bitmap$CompressFormat;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat>
/// java: android.graphics.Bitmap$CompressFormat
pub struct Bitmap_CompressFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Bitmap_CompressFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Bitmap_CompressFormat with fn from_jobject(
  obj,
) {
  Bitmap_CompressFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for Bitmap_CompressFormat with fn static_class_name() {
  Some(b"android/graphics/Bitmap$CompressFormat")
}

///|
pub impl Eq for Bitmap_CompressFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Bitmap_CompressFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Bitmap_CompressFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Bitmap_CompressFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Bitmap_CompressFormat with Eq::{equal, not_equal}

///|
pub extend Bitmap_CompressFormat with Hash::{hash_combine, hash}

///|
pub extend Bitmap_CompressFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for Bitmap_CompressFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Bitmap_CompressFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Bitmap_CompressFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmap_CompressFormat {
  fn as_bitmap_compress_format(Self) -> Bitmap_CompressFormat
}

///|
pub impl IsBitmap_CompressFormat for Bitmap_CompressFormat with fn as_bitmap_compress_format(
  self,
) {
  self
}

///|
pub extend Bitmap_CompressFormat with IsBitmap_CompressFormat::{
  as_bitmap_compress_format,
}

///|
pub impl @JavaIo.IsSerializable for Bitmap_CompressFormat with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Bitmap_CompressFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Bitmap_CompressFormat with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Bitmap_CompressFormat with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Bitmap_CompressFormat with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Bitmap_CompressFormat with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Bitmap_CompressFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Bitmap_CompressFormat with @JavaLang.IsObject::{as_object}

///|
let f_bitmap_compress_format__jpeg : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"JPEG", b"Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#JPEG>
pub fn Bitmap_CompressFormat::get_jpeg() -> Bitmap_CompressFormat {
  match f_bitmap_compress_format__jpeg.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_CompressFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_CompressFormat::from_jobject(obj)
  }
}

///|
let f_bitmap_compress_format__png : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"PNG", b"Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#PNG>
pub fn Bitmap_CompressFormat::get_png() -> Bitmap_CompressFormat {
  match f_bitmap_compress_format__png.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_CompressFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_CompressFormat::from_jobject(obj)
  }
}

///|
let f_bitmap_compress_format__webp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"WEBP", b"Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#WEBP>
pub fn Bitmap_CompressFormat::get_webp() -> Bitmap_CompressFormat {
  match f_bitmap_compress_format__webp.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_CompressFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_CompressFormat::from_jobject(obj)
  }
}

///|
let f_bitmap_compress_format__webp_lossless : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"WEBP_LOSSLESS", b"Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#WEBP_LOSSLESS>
pub fn Bitmap_CompressFormat::get_webp_lossless() -> Bitmap_CompressFormat raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_bitmap_compress_format__webp_lossless.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_CompressFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_CompressFormat::from_jobject(obj)
  }
}

///|
pub fn Bitmap_CompressFormat::webp_lossless_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_bitmap_compress_format__webp_lossy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"WEBP_LOSSY", b"Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#WEBP_LOSSY>
pub fn Bitmap_CompressFormat::get_webp_lossy() -> Bitmap_CompressFormat raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_bitmap_compress_format__webp_lossy.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Bitmap_CompressFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap_CompressFormat::from_jobject(obj)
  }
}

///|
pub fn Bitmap_CompressFormat::webp_lossy_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_bitmap_compress_format__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#valueOf(java.lang.String)>
pub fn Bitmap_CompressFormat::value_of(name : String) -> Bitmap_CompressFormat? {
  let args = m_bitmap_compress_format__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_bitmap_compress_format__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_bitmap_compress_format__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Bitmap_CompressFormat::from_jobject(obj))
  }
}

///|
let m_bitmap_compress_format__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap$CompressFormat", b"values", b"()[Landroid/graphics/Bitmap$CompressFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#values()>
pub fn Bitmap_CompressFormat::values() -> @JniRuntime.JObjectArray[
  Bitmap_CompressFormat,
]? {
  let value = m_bitmap_compress_format__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Bitmap_CompressFormat::cast(
  obj : T,
) -> Bitmap_CompressFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Bitmap_CompressFormat::name(self : Bitmap_CompressFormat) -> String {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Bitmap_CompressFormat::ordinal(self : Bitmap_CompressFormat) -> Int32 {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Bitmap_CompressFormat::to_string_(
  self : Bitmap_CompressFormat,
) -> String {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Bitmap_CompressFormat::equals(
  self : Bitmap_CompressFormat,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Bitmap_CompressFormat::hash_code(self : Bitmap_CompressFormat) -> Int32 {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Bitmap_CompressFormat::clone(
  self : Bitmap_CompressFormat,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsBitmap_CompressFormat] Bitmap_CompressFormat::compare_to(
  self : Bitmap_CompressFormat,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_bitmap_compress_format())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Bitmap_CompressFormat::declaring_class(
  self : Bitmap_CompressFormat,
) -> @JavaLang.Class[Bitmap_CompressFormat] {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Bitmap_CompressFormat::finalize(self : Bitmap_CompressFormat) -> Unit {
  let super_ : @JavaLang.Enum[Bitmap_CompressFormat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
