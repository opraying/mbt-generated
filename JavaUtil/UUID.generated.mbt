///|
/// A class that represents an immutable universally unique identifier (UUID).
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/util/UUID;>;
/// Docs: <https://developer.android.com/reference/java/util/UUID>
/// java: java.util.UUID
pub struct UUID(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UUID with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UUID with fn from_jobject(obj) {
  UUID(obj)
}

///|
pub impl @JniRuntime.JavaObject for UUID with fn static_class_name() {
  Some(b"java/util/UUID")
}

///|
pub impl Eq for UUID with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UUID with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UUID with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UUID with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UUID with Eq::{equal, not_equal}

///|
pub extend UUID with Hash::{hash_combine, hash}

///|
pub extend UUID with Show::{output, to_string}

///|
pub impl @debug.Debug for UUID with fn to_repr(self) {
  @debug.Repr::opaque_("UUID", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UUID with @debug.Debug::{to_repr}

///|
pub(open) trait IsUUID {
  fn as_uuid(Self) -> UUID
}

///|
pub impl IsUUID for UUID with fn as_uuid(self) {
  self
}

///|
pub extend UUID with IsUUID::{as_uuid}

///|
pub impl @JavaIo.IsSerializable for UUID with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UUID with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for UUID with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend UUID with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for UUID with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UUID with @JavaLang.IsObject::{as_object}

///|
let m_uuid__clock_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"clockSequence", b"()I", false,
)

///|
/// The clock sequence value associated with this UUID.
/// Docs: <https://developer.android.com/reference/java/util/UUID#clockSequence()>
pub fn UUID::clock_sequence(self : UUID) -> Int32 {
  let value = m_uuid__clock_sequence.invoke_i32_0(self.0)
  value
}

///|
let m_uuid__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"compareTo", b"(Ljava/util/UUID;)I", false,
)

///|
/// Compares this UUID with the specified UUID.
/// Docs: <https://developer.android.com/reference/java/util/UUID#compareTo(java.util.UUID)>
pub fn[T : IsUUID] UUID::compare_to(self : UUID, val : T) -> Int32 {
  let value = m_uuid__compare_to.invoke_i32_obj(
    self.0,
    val.as_uuid().as_jobject(),
  )
  value
}

///|
let m_uuid__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object to the specified object.
/// Docs: <https://developer.android.com/reference/java/util/UUID#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UUID::equals(self : UUID, obj : T) -> Bool {
  let value = m_uuid__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_uuid__from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"fromString", b"(Ljava/lang/String;)Ljava/util/UUID;", true,
)

///|
/// Creates a `UUID` from the string standard representation as described in the `#toString` method.
/// Docs: <https://developer.android.com/reference/java/util/UUID#fromString(java.lang.String)>
pub fn UUID::from_string(name : String) -> UUID? {
  let args = m_uuid__from_string.borrow_args(1)
  args.set_string(0, name)
  let value = m_uuid__from_string.invoke_static_obj(args)
  args.drop_locals()
  m_uuid__from_string.release_args()
  match value {
    None => None
    Some(obj) => Some(UUID::from_jobject(obj))
  }
}

///|
let m_uuid__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `UUID`.
/// Docs: <https://developer.android.com/reference/java/util/UUID#hashCode()>
pub fn UUID::hash_code(self : UUID) -> Int32 {
  let value = m_uuid__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_uuid__least_significant_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"getLeastSignificantBits", b"()J", false,
)

///|
/// Returns the least significant 64 bits of this UUID's 128 bit value.
/// Docs: <https://developer.android.com/reference/java/util/UUID#getLeastSignificantBits()>
pub fn UUID::least_significant_bits(self : UUID) -> Int64 {
  let value = m_uuid__least_significant_bits.invoke_i64_0(self.0)
  value
}

///|
let m_uuid__most_significant_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"getMostSignificantBits", b"()J", false,
)

///|
/// Returns the most significant 64 bits of this UUID's 128 bit value.
/// Docs: <https://developer.android.com/reference/java/util/UUID#getMostSignificantBits()>
pub fn UUID::most_significant_bits(self : UUID) -> Int64 {
  let value = m_uuid__most_significant_bits.invoke_i64_0(self.0)
  value
}

///|
let m_uuid__name_uuid_from_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"nameUUIDFromBytes", b"([B)Ljava/util/UUID;", true,
)

///|
/// Static factory to retrieve a type 3 (name based) `UUID` based on the specified byte array.
/// Docs: <https://developer.android.com/reference/java/util/UUID#nameUUIDFromBytes(byte[])>
pub fn UUID::name_uuid_from_bytes(name : @JniRuntime.JByteArray) -> UUID? {
  let value = m_uuid__name_uuid_from_bytes.invoke_static_obj_obj(
    name.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UUID::from_jobject(obj))
  }
}

///|
let m_uuid__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"<init>", b"(JJ)V", false,
)

///|
/// Constructs a new `UUID` using the specified data.
/// Docs: <https://developer.android.com/reference/java/util/UUID#UUID(long,%20long)>
pub fn UUID::new(most_sig_bits : Int64, least_sig_bits : Int64) -> UUID {
  let args = m_uuid__new.borrow_args(2)
  args.set_i64(0, most_sig_bits)
  args.set_i64(1, least_sig_bits)
  let made = m_uuid__new.invoke_new(args)
  m_uuid__new.release_args()
  match made {
    Some(obj) => UUID::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UUID::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_uuid__node : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"node", b"()J", false,
)

///|
/// The node value associated with this UUID.
/// Docs: <https://developer.android.com/reference/java/util/UUID#node()>
pub fn UUID::node(self : UUID) -> Int64 {
  let value = m_uuid__node.invoke_i64_0(self.0)
  value
}

///|
let m_uuid__random_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"randomUUID", b"()Ljava/util/UUID;", true,
)

///|
/// Static factory to retrieve a type 4 (pseudo randomly generated) UUID.
/// Docs: <https://developer.android.com/reference/java/util/UUID#randomUUID()>
pub fn UUID::random_uuid() -> UUID? {
  let value = m_uuid__random_uuid.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UUID::from_jobject(obj))
  }
}

///|
let m_uuid__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"timestamp", b"()J", false,
)

///|
/// The timestamp value associated with this UUID.
/// Docs: <https://developer.android.com/reference/java/util/UUID#timestamp()>
pub fn UUID::timestamp(self : UUID) -> Int64 {
  let value = m_uuid__timestamp.invoke_i64_0(self.0)
  value
}

///|
let m_uuid__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this `UUID`.
/// Docs: <https://developer.android.com/reference/java/util/UUID#toString()>
pub fn UUID::to_string_(self : UUID) -> String? {
  let value = m_uuid__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_uuid__variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"variant", b"()I", false,
)

///|
/// The variant number associated with this `UUID`.
/// Docs: <https://developer.android.com/reference/java/util/UUID#variant()>
pub fn UUID::variant(self : UUID) -> Int32 {
  let value = m_uuid__variant.invoke_i32_0(self.0)
  value
}

///|
let m_uuid__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UUID", b"version", b"()I", false,
)

///|
/// The version number associated with this `UUID`.
/// Docs: <https://developer.android.com/reference/java/util/UUID#version()>
pub fn UUID::version(self : UUID) -> Int32 {
  let value = m_uuid__version.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UUID::cast(obj : T) -> UUID? {
  @JniRuntime.cast(obj.as_jobject())
}
