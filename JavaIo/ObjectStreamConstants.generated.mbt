///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants>
/// java: java.io.ObjectStreamConstants
pub struct ObjectStreamConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectStreamConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamConstants with fn from_jobject(
  obj,
) {
  ObjectStreamConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamConstants with fn static_class_name() {
  Some(b"java/io/ObjectStreamConstants")
}

///|
pub impl Eq for ObjectStreamConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectStreamConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectStreamConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectStreamConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectStreamConstants with Eq::{equal, not_equal}

///|
pub extend ObjectStreamConstants with Hash::{hash_combine, hash}

///|
pub extend ObjectStreamConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectStreamConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectStreamConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectStreamConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectStreamConstants {
  fn as_object_stream_constants(Self) -> ObjectStreamConstants
}

///|
pub impl IsObjectStreamConstants for ObjectStreamConstants with fn as_object_stream_constants(
  self,
) {
  self
}

///|
pub extend ObjectStreamConstants with IsObjectStreamConstants::{
  as_object_stream_constants,
}

///|
pub impl @JavaLang.IsObject for ObjectStreamConstants with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectStreamConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#PROTOCOL_VERSION_1>
pub const ObjectStreamConstants_PROTOCOL_VERSION_1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#PROTOCOL_VERSION_2>
pub const ObjectStreamConstants_PROTOCOL_VERSION_2 : Int32 = 2

///|
let f_object_stream_constants__sc_block_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SC_BLOCK_DATA", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SC_BLOCK_DATA>
pub fn ObjectStreamConstants::get_sc_block_data() -> Byte {
  f_object_stream_constants__sc_block_data.get_static_byte()
}

///|
let f_object_stream_constants__sc_enum : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SC_ENUM", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SC_ENUM>
pub fn ObjectStreamConstants::get_sc_enum() -> Byte {
  f_object_stream_constants__sc_enum.get_static_byte()
}

///|
let f_object_stream_constants__sc_externalizable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SC_EXTERNALIZABLE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SC_EXTERNALIZABLE>
pub fn ObjectStreamConstants::get_sc_externalizable() -> Byte {
  f_object_stream_constants__sc_externalizable.get_static_byte()
}

///|
let f_object_stream_constants__sc_serializable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SC_SERIALIZABLE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SC_SERIALIZABLE>
pub fn ObjectStreamConstants::get_sc_serializable() -> Byte {
  f_object_stream_constants__sc_serializable.get_static_byte()
}

///|
let f_object_stream_constants__sc_write_method : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SC_WRITE_METHOD", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SC_WRITE_METHOD>
pub fn ObjectStreamConstants::get_sc_write_method() -> Byte {
  f_object_stream_constants__sc_write_method.get_static_byte()
}

///|
let f_object_stream_constants__stream_magic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"STREAM_MAGIC", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#STREAM_MAGIC>
pub fn ObjectStreamConstants::get_stream_magic() -> Int16 {
  f_object_stream_constants__stream_magic.get_static_i16()
}

///|
let f_object_stream_constants__stream_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"STREAM_VERSION", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#STREAM_VERSION>
pub fn ObjectStreamConstants::get_stream_version() -> Int16 {
  f_object_stream_constants__stream_version.get_static_i16()
}

///|
let f_object_stream_constants__subclass_implementation_permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SUBCLASS_IMPLEMENTATION_PERMISSION", b"Ljava/io/SerializablePermission;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SUBCLASS_IMPLEMENTATION_PERMISSION>
pub fn ObjectStreamConstants::get_subclass_implementation_permission() -> SerializablePermission? {
  match
    f_object_stream_constants__subclass_implementation_permission.get_static_obj() {
    None => None
    Some(obj) => Some(SerializablePermission::from_jobject(obj))
  }
}

///|
let f_object_stream_constants__substitution_permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"SUBSTITUTION_PERMISSION", b"Ljava/io/SerializablePermission;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#SUBSTITUTION_PERMISSION>
pub fn ObjectStreamConstants::get_substitution_permission() -> SerializablePermission? {
  match f_object_stream_constants__substitution_permission.get_static_obj() {
    None => None
    Some(obj) => Some(SerializablePermission::from_jobject(obj))
  }
}

///|
let f_object_stream_constants__tc_array : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_ARRAY", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_ARRAY>
pub fn ObjectStreamConstants::get_tc_array() -> Byte {
  f_object_stream_constants__tc_array.get_static_byte()
}

///|
let f_object_stream_constants__tc_base : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_BASE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_BASE>
pub fn ObjectStreamConstants::get_tc_base() -> Byte {
  f_object_stream_constants__tc_base.get_static_byte()
}

///|
let f_object_stream_constants__tc_blockdata : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_BLOCKDATA", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_BLOCKDATA>
pub fn ObjectStreamConstants::get_tc_blockdata() -> Byte {
  f_object_stream_constants__tc_blockdata.get_static_byte()
}

///|
let f_object_stream_constants__tc_blockdatalong : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_BLOCKDATALONG", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_BLOCKDATALONG>
pub fn ObjectStreamConstants::get_tc_blockdatalong() -> Byte {
  f_object_stream_constants__tc_blockdatalong.get_static_byte()
}

///|
let f_object_stream_constants__tc_class : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_CLASS", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_CLASS>
pub fn ObjectStreamConstants::get_tc_class() -> Byte {
  f_object_stream_constants__tc_class.get_static_byte()
}

///|
let f_object_stream_constants__tc_classdesc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_CLASSDESC", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_CLASSDESC>
pub fn ObjectStreamConstants::get_tc_classdesc() -> Byte {
  f_object_stream_constants__tc_classdesc.get_static_byte()
}

///|
let f_object_stream_constants__tc_endblockdata : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_ENDBLOCKDATA", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_ENDBLOCKDATA>
pub fn ObjectStreamConstants::get_tc_endblockdata() -> Byte {
  f_object_stream_constants__tc_endblockdata.get_static_byte()
}

///|
let f_object_stream_constants__tc_enum : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_ENUM", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_ENUM>
pub fn ObjectStreamConstants::get_tc_enum() -> Byte {
  f_object_stream_constants__tc_enum.get_static_byte()
}

///|
let f_object_stream_constants__tc_exception : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_EXCEPTION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_EXCEPTION>
pub fn ObjectStreamConstants::get_tc_exception() -> Byte {
  f_object_stream_constants__tc_exception.get_static_byte()
}

///|
let f_object_stream_constants__tc_longstring : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_LONGSTRING", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_LONGSTRING>
pub fn ObjectStreamConstants::get_tc_longstring() -> Byte {
  f_object_stream_constants__tc_longstring.get_static_byte()
}

///|
let f_object_stream_constants__tc_max : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_MAX", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_MAX>
pub fn ObjectStreamConstants::get_tc_max() -> Byte {
  f_object_stream_constants__tc_max.get_static_byte()
}

///|
let f_object_stream_constants__tc_null : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_NULL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_NULL>
pub fn ObjectStreamConstants::get_tc_null() -> Byte {
  f_object_stream_constants__tc_null.get_static_byte()
}

///|
let f_object_stream_constants__tc_object : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_OBJECT", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_OBJECT>
pub fn ObjectStreamConstants::get_tc_object() -> Byte {
  f_object_stream_constants__tc_object.get_static_byte()
}

///|
let f_object_stream_constants__tc_proxyclassdesc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_PROXYCLASSDESC", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_PROXYCLASSDESC>
pub fn ObjectStreamConstants::get_tc_proxyclassdesc() -> Byte {
  f_object_stream_constants__tc_proxyclassdesc.get_static_byte()
}

///|
let f_object_stream_constants__tc_reference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_REFERENCE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_REFERENCE>
pub fn ObjectStreamConstants::get_tc_reference() -> Byte {
  f_object_stream_constants__tc_reference.get_static_byte()
}

///|
let f_object_stream_constants__tc_reset : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_RESET", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_RESET>
pub fn ObjectStreamConstants::get_tc_reset() -> Byte {
  f_object_stream_constants__tc_reset.get_static_byte()
}

///|
let f_object_stream_constants__tc_string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamConstants", b"TC_STRING", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#TC_STRING>
pub fn ObjectStreamConstants::get_tc_string() -> Byte {
  f_object_stream_constants__tc_string.get_static_byte()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamConstants#baseWireHandle>
pub const ObjectStreamConstants_baseWireHandle : Int32 = 8257536

///|
pub fn[T : @JniRuntime.JavaObject] ObjectStreamConstants::cast(
  obj : T,
) -> ObjectStreamConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
