///|
/// This class implements a vector of bits that grows as needed.
/// Docs: <https://developer.android.com/reference/java/util/BitSet>
/// java: java.util.BitSet
pub struct BitSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitSet with fn from_jobject(obj) {
  BitSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitSet with fn static_class_name() {
  Some(b"java/util/BitSet")
}

///|
pub impl Eq for BitSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitSet with Eq::{equal, not_equal}

///|
pub extend BitSet with Hash::{hash_combine, hash}

///|
pub extend BitSet with Show::{output, to_string}

///|
pub impl @debug.Debug for BitSet with fn to_repr(self) {
  @debug.Repr::opaque_("BitSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BitSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitSet {
  fn as_bit_set(Self) -> BitSet
}

///|
pub impl IsBitSet for BitSet with fn as_bit_set(self) {
  self
}

///|
pub extend BitSet with IsBitSet::{as_bit_set}

///|
pub impl @JavaIo.IsSerializable for BitSet with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BitSet with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for BitSet with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend BitSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for BitSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitSet with @JavaLang.IsObject::{as_object}

///|
let m_bit_set__and_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"and", b"(Ljava/util/BitSet;)V", false,
)

///|
/// Performs a logical AND of this target bit set with the argument bit set.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#and(java.util.BitSet)>
pub fn[T : IsBitSet] BitSet::and_(self : BitSet, set : T) -> Unit {
  m_bit_set__and_.invoke_void_obj(self.0, set.as_bit_set().as_jobject())
}

///|
let m_bit_set__and_not : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"andNot", b"(Ljava/util/BitSet;)V", false,
)

///|
/// Clears all of the bits in this `BitSet` whose corresponding bit is set in the specified `BitSet`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#andNot(java.util.BitSet)>
pub fn[T : IsBitSet] BitSet::and_not(self : BitSet, set : T) -> Unit {
  m_bit_set__and_not.invoke_void_obj(self.0, set.as_bit_set().as_jobject())
}

///|
let m_bit_set__cardinality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"cardinality", b"()I", false,
)

///|
/// Returns the number of bits set to `true` in this `BitSet`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#cardinality()>
pub fn BitSet::cardinality(self : BitSet) -> Int32 {
  let value = m_bit_set__cardinality.invoke_i32_0(self.0)
  value
}

///|
let m_bit_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"clear", b"()V", false,
)

///|
/// Sets all of the bits in this BitSet to `false`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#clear()>
pub fn BitSet::clear(self : BitSet) -> Unit {
  m_bit_set__clear.invoke_void_0(self.0)
}

///|
let m_bit_set__clear_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"clear", b"(I)V", false,
)

///|
/// Sets the bit specified by the index to `false`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#clear(int)>
pub fn BitSet::clear_int(self : BitSet, bit_index : Int32) -> Unit {
  m_bit_set__clear_int.invoke_void_i32(self.0, bit_index)
}

///|
let m_bit_set__clear_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"clear", b"(II)V", false,
)

///|
/// Sets the bits from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to `false`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#clear(int,%20int)>
pub fn BitSet::clear_int_int(
  self : BitSet,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_bit_set__clear_int_int.invoke_void_i32_i32(self.0, from_index, to_index)
}

///|
let m_bit_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Cloning this `BitSet` produces a new `BitSet` that is equal to it.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#clone()>
pub fn BitSet::clone(self : BitSet) -> @JavaLang.Object? {
  let value = m_bit_set__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_bit_set__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object against the specified object.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BitSet::equals(self : BitSet, obj : T) -> Bool {
  let value = m_bit_set__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_bit_set__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"flip", b"(I)V", false,
)

///|
/// Sets the bit at the specified index to the complement of its current value.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#flip(int)>
pub fn BitSet::flip(self : BitSet, bit_index : Int32) -> Unit {
  m_bit_set__flip.invoke_void_i32(self.0, bit_index)
}

///|
let m_bit_set__flip_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"flip", b"(II)V", false,
)

///|
/// Sets each bit from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to the complement of its current value.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#flip(int,%20int)>
pub fn BitSet::flip_int(
  self : BitSet,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_bit_set__flip_int.invoke_void_i32_i32(self.0, from_index, to_index)
}

///|
let m_bit_set__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"get", b"(I)Z", false,
)

///|
/// Returns the value of the bit with the specified index.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#get(int)>
pub fn BitSet::get(self : BitSet, bit_index : Int32) -> Bool {
  let value = m_bit_set__get.invoke_bool_i32(self.0, bit_index)
  value
}

///|
let m_bit_set__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"get", b"(II)Ljava/util/BitSet;", false,
)

///|
/// Returns a new `BitSet` composed of bits from this `BitSet` from `fromIndex` (inclusive) to `toIndex` (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/BitSet#get(int,%20int)>
pub fn BitSet::get_int(
  self : BitSet,
  from_index : Int32,
  to_index : Int32,
) -> BitSet? {
  let value = m_bit_set__get_int.invoke_obj_i32_i32(
    self.0,
    from_index,
    to_index,
  )
  match value {
    None => None
    Some(obj) => Some(BitSet::from_jobject(obj))
  }
}

///|
let m_bit_set__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this bit set.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#hashCode()>
pub fn BitSet::hash_code(self : BitSet) -> Int32 {
  let value = m_bit_set__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_bit_set__intersects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"intersects", b"(Ljava/util/BitSet;)Z", false,
)

///|
/// Returns true if the specified `BitSet` has any bits set to `true` that are also set to `true` in this `BitSet`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#intersects(java.util.BitSet)>
pub fn[T : IsBitSet] BitSet::intersects(self : BitSet, set : T) -> Bool {
  let value = m_bit_set__intersects.invoke_bool_obj(
    self.0,
    set.as_bit_set().as_jobject(),
  )
  value
}

///|
let m_bit_set__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"isEmpty", b"()Z", false,
)

///|
/// Returns true if this `BitSet` contains no bits that are set to `true`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#isEmpty()>
pub fn BitSet::is_empty(self : BitSet) -> Bool {
  let value = m_bit_set__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_bit_set__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"length", b"()I", false,
)

///|
/// Returns the "logical size" of this `BitSet`: the index of the highest set bit in the `BitSet` plus one.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#length()>
pub fn BitSet::length(self : BitSet) -> Int32 {
  let value = m_bit_set__length.invoke_i32_0(self.0)
  value
}

///|
let m_bit_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"<init>", b"()V", false,
)

///|
/// Creates a new bit set.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#BitSet()>
pub fn BitSet::new() -> BitSet {
  let made = m_bit_set__new.invoke_new_0()
  match made {
    Some(obj) => BitSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bit_set__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"<init>", b"(I)V", false,
)

///|
/// Creates a bit set whose initial size is large enough to explicitly represent bits with indices in the range `0` through `nbits-1`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#BitSet(int)>
pub fn BitSet::new_int(nbits : Int32) -> BitSet {
  let made = m_bit_set__new_int.invoke_new_i32(nbits)
  match made {
    Some(obj) => BitSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bit_set__next_clear_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"nextClearBit", b"(I)I", false,
)

///|
/// Returns the index of the first bit that is set to `false` that occurs on or after the specified starting index.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#nextClearBit(int)>
pub fn BitSet::next_clear_bit(self : BitSet, from_index : Int32) -> Int32 {
  let value = m_bit_set__next_clear_bit.invoke_i32_i32(self.0, from_index)
  value
}

///|
let m_bit_set__next_set_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"nextSetBit", b"(I)I", false,
)

///|
/// Returns the index of the first bit that is set to `true` that occurs on or after the specified starting index.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#nextSetBit(int)>
pub fn BitSet::next_set_bit(self : BitSet, from_index : Int32) -> Int32 {
  let value = m_bit_set__next_set_bit.invoke_i32_i32(self.0, from_index)
  value
}

///|
let m_bit_set__or_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"or", b"(Ljava/util/BitSet;)V", false,
)

///|
/// Performs a logical OR of this bit set with the bit set argument.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#or(java.util.BitSet)>
pub fn[T : IsBitSet] BitSet::or_(self : BitSet, set : T) -> Unit {
  m_bit_set__or_.invoke_void_obj(self.0, set.as_bit_set().as_jobject())
}

///|
let m_bit_set__previous_clear_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"previousClearBit", b"(I)I", false,
)

///|
/// Returns the index of the nearest bit that is set to `false` that occurs on or before the specified starting index.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#previousClearBit(int)>
pub fn BitSet::previous_clear_bit(self : BitSet, from_index : Int32) -> Int32 {
  let value = m_bit_set__previous_clear_bit.invoke_i32_i32(self.0, from_index)
  value
}

///|
let m_bit_set__previous_set_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"previousSetBit", b"(I)I", false,
)

///|
/// Returns the index of the nearest bit that is set to `true` that occurs on or before the specified starting index.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#previousSetBit(int)>
pub fn BitSet::previous_set_bit(self : BitSet, from_index : Int32) -> Int32 {
  let value = m_bit_set__previous_set_bit.invoke_i32_i32(self.0, from_index)
  value
}

///|
let m_bit_set__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"set", b"(I)V", false,
)

///|
/// Sets the bit at the specified index to `true`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#set(int)>
pub fn BitSet::set(self : BitSet, bit_index : Int32) -> Unit {
  m_bit_set__set.invoke_void_i32(self.0, bit_index)
}

///|
let m_bit_set__set_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"set", b"(IZ)V", false,
)

///|
/// Sets the bit at the specified index to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#set(int,%20boolean)>
pub fn BitSet::set_bool(self : BitSet, bit_index : Int32, value : Bool) -> Unit {
  let args = m_bit_set__set_bool.borrow_args(2)
  args.set_i32(0, bit_index)
  args.set_bool(1, value)
  m_bit_set__set_bool.invoke_void(self.0, args)
  m_bit_set__set_bool.release_args()
}

///|
let m_bit_set__set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"set", b"(II)V", false,
)

///|
/// Sets the bits from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to `true`.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#set(int,%20int)>
pub fn BitSet::set_int(
  self : BitSet,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_bit_set__set_int.invoke_void_i32_i32(self.0, from_index, to_index)
}

///|
let m_bit_set__set_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"set", b"(IIZ)V", false,
)

///|
/// Sets the bits from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#set(int,%20int,%20boolean)>
pub fn BitSet::set_int_bool(
  self : BitSet,
  from_index : Int32,
  to_index : Int32,
  value : Bool,
) -> Unit {
  let args = m_bit_set__set_int_bool.borrow_args(3)
  args.set_i32(0, from_index)
  args.set_i32(1, to_index)
  args.set_bool(2, value)
  m_bit_set__set_int_bool.invoke_void(self.0, args)
  m_bit_set__set_int_bool.release_args()
}

///|
let m_bit_set__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"size", b"()I", false,
)

///|
/// Returns the number of bits of space actually in use by this `BitSet` to represent bit values.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#size()>
pub fn BitSet::size(self : BitSet) -> Int32 {
  let value = m_bit_set__size.invoke_i32_0(self.0)
  value
}

///|
let m_bit_set__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"stream", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream of indices for which this `BitSet` contains a bit in the set state.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#stream()>
pub fn BitSet::stream(self : BitSet) -> @JavaUtilStream.IntStream? {
  let value = m_bit_set__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_bit_set__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"toByteArray", b"()[B", false,
)

///|
/// Returns a new byte array containing all the bits in this bit set.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#toByteArray()>
pub fn BitSet::to_byte_array(self : BitSet) -> @JniRuntime.JByteArray? {
  let value = m_bit_set__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_bit_set__to_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"toLongArray", b"()[J", false,
)

///|
/// Returns a new long array containing all the bits in this bit set.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#toLongArray()>
pub fn BitSet::to_long_array(self : BitSet) -> @JniRuntime.JLongArray? {
  let value = m_bit_set__to_long_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_bit_set__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this bit set.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#toString()>
pub fn BitSet::to_string_(self : BitSet) -> String? {
  let value = m_bit_set__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_bit_set__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"valueOf", b"(Ljava/nio/ByteBuffer;)Ljava/util/BitSet;",
  true,
)

///|
/// Returns a new bit set containing all the bits in the given byte buffer between its position and limit.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#valueOf(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] BitSet::value_of(bb : T) -> BitSet? {
  let value = m_bit_set__value_of.invoke_static_obj_obj(
    bb.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BitSet::from_jobject(obj))
  }
}

///|
let m_bit_set__value_of_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"valueOf", b"([B)Ljava/util/BitSet;", true,
)

///|
/// Returns a new bit set containing all the bits in the given byte array.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#valueOf(byte[])>
pub fn BitSet::value_of_array_byte(bytes : @JniRuntime.JByteArray) -> BitSet? {
  let value = m_bit_set__value_of_array_byte.invoke_static_obj_obj(
    bytes.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BitSet::from_jobject(obj))
  }
}

///|
let m_bit_set__value_of_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"valueOf", b"([J)Ljava/util/BitSet;", true,
)

///|
/// Returns a new bit set containing all the bits in the given long array.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#valueOf(long[])>
pub fn BitSet::value_of_array_long(longs : @JniRuntime.JLongArray) -> BitSet? {
  let value = m_bit_set__value_of_array_long.invoke_static_obj_obj(
    longs.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BitSet::from_jobject(obj))
  }
}

///|
let m_bit_set__value_of_long_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"valueOf", b"(Ljava/nio/LongBuffer;)Ljava/util/BitSet;",
  true,
)

///|
/// Returns a new bit set containing all the bits in the given long buffer between its position and limit.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#valueOf(java.nio.LongBuffer)>
pub fn[T : @JavaNio.IsLongBuffer] BitSet::value_of_long_buffer(
  lb : T,
) -> BitSet? {
  let value = m_bit_set__value_of_long_buffer.invoke_static_obj_obj(
    lb.as_long_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BitSet::from_jobject(obj))
  }
}

///|
let m_bit_set__xor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/BitSet", b"xor", b"(Ljava/util/BitSet;)V", false,
)

///|
/// Performs a logical XOR of this bit set with the bit set argument.
/// Docs: <https://developer.android.com/reference/java/util/BitSet#xor(java.util.BitSet)>
pub fn[T : IsBitSet] BitSet::xor(self : BitSet, set : T) -> Unit {
  m_bit_set__xor.invoke_void_obj(self.0, set.as_bit_set().as_jobject())
}

///|
pub fn[T : @JniRuntime.JavaObject] BitSet::cast(obj : T) -> BitSet? {
  @JniRuntime.cast(obj.as_jobject())
}
