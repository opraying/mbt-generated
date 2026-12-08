///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteOrder>
/// java: java.nio.ByteOrder
pub struct ByteOrder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ByteOrder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ByteOrder with fn from_jobject(obj) {
  ByteOrder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ByteOrder with fn static_class_name() {
  Some(b"java/nio/ByteOrder")
}

///|
pub impl Eq for ByteOrder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ByteOrder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ByteOrder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ByteOrder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ByteOrder with Eq::{equal, not_equal}

///|
pub extend ByteOrder with Hash::{hash_combine, hash}

///|
pub extend ByteOrder with Show::{output, to_string}

///|
pub impl @debug.Debug for ByteOrder with fn to_repr(self) {
  @debug.Repr::opaque_("ByteOrder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ByteOrder with @debug.Debug::{to_repr}

///|
pub(open) trait IsByteOrder {
  fn as_byte_order(Self) -> ByteOrder
}

///|
pub impl IsByteOrder for ByteOrder with fn as_byte_order(self) {
  self
}

///|
pub extend ByteOrder with IsByteOrder::{as_byte_order}

///|
pub impl @JavaLang.IsObject for ByteOrder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ByteOrder with @JavaLang.IsObject::{as_object}

///|
let f_byte_order__big_endian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/ByteOrder", b"BIG_ENDIAN", b"Ljava/nio/ByteOrder;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteOrder#BIG_ENDIAN>
pub fn ByteOrder::get_big_endian() -> ByteOrder? {
  match f_byte_order__big_endian.get_static_obj() {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let f_byte_order__little_endian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/ByteOrder", b"LITTLE_ENDIAN", b"Ljava/nio/ByteOrder;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteOrder#LITTLE_ENDIAN>
pub fn ByteOrder::get_little_endian() -> ByteOrder? {
  match f_byte_order__little_endian.get_static_obj() {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_byte_order__native_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteOrder", b"nativeOrder", b"()Ljava/nio/ByteOrder;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteOrder#nativeOrder()>
pub fn ByteOrder::native_order() -> ByteOrder? {
  let value = m_byte_order__native_order.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_byte_order__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteOrder", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteOrder#toString()>
pub fn ByteOrder::to_string_(self : ByteOrder) -> String? {
  let value = m_byte_order__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ByteOrder::cast(obj : T) -> ByteOrder? {
  @JniRuntime.cast(obj.as_jobject())
}
