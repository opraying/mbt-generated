///|
/// This class contains various methods for manipulating arrays (such as sorting and searching).
/// Docs: <https://developer.android.com/reference/java/util/Arrays>
/// java: java.util.Arrays
pub struct Arrays(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Arrays with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Arrays with fn from_jobject(obj) {
  Arrays(obj)
}

///|
pub impl @JniRuntime.JavaObject for Arrays with fn static_class_name() {
  Some(b"java/util/Arrays")
}

///|
pub impl Eq for Arrays with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Arrays with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Arrays with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Arrays with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Arrays with Eq::{equal, not_equal}

///|
pub extend Arrays with Hash::{hash_combine, hash}

///|
pub extend Arrays with Show::{output, to_string}

///|
pub impl @debug.Debug for Arrays with fn to_repr(self) {
  @debug.Repr::opaque_("Arrays", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Arrays with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrays {
  fn as_arrays(Self) -> Arrays
}

///|
pub impl IsArrays for Arrays with fn as_arrays(self) {
  self
}

///|
pub extend Arrays with IsArrays::{as_arrays}

///|
pub impl @JavaLang.IsObject for Arrays with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Arrays with @JavaLang.IsObject::{as_object}

///|
let m_arrays__as_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"asList", b"([Ljava/lang/Object;)Ljava/util/List;", true,
)

///|
/// Returns a fixed-size list backed by the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#asList(java.lang.Object[])>
pub fn Arrays::as_list(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> List[@JniRuntime.JObject] {
  let value = m_arrays__as_list.invoke_static_obj_obj(a.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_arrays__binary_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([Ljava/lang/Object;Ljava/lang/Object;)I",
  true,
)

///|
/// Searches the specified array for the specified object using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(java.lang.Object[],%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Arrays::binary_search(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  key : T,
) -> Int32 {
  let args = m_arrays__binary_search.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = key.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__binary_search.invoke_static_i32(args)
  m_arrays__binary_search.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__binary_search_array_byte_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([BB)I", true,
)

///|
/// Searches the specified array of bytes for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(byte[],%20byte)>
pub fn Arrays::binary_search_array_byte_byte(
  a : @JniRuntime.JByteArray,
  key : Byte,
) -> Int32 {
  let args = m_arrays__binary_search_array_byte_byte.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, key)
  let value = m_arrays__binary_search_array_byte_byte.invoke_static_i32(args)
  m_arrays__binary_search_array_byte_byte.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_byte_int_int_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([BIIB)I", true,
)

///|
/// Searches a range of the specified array of bytes for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(byte[],%20int,%20int,%20byte)>
pub fn Arrays::binary_search_array_byte_int_int_byte(
  a : @JniRuntime.JByteArray,
  from_index : Int32,
  to_index : Int32,
  key : Byte,
) -> Int32 {
  let args = m_arrays__binary_search_array_byte_int_int_byte.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_byte(3, key)
  let value = m_arrays__binary_search_array_byte_int_int_byte.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_byte_int_int_byte.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_char_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([CC)I", true,
)

///|
/// Searches the specified array of chars for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(char[],%20char)>
pub fn Arrays::binary_search_array_char_char(
  a : @JniRuntime.JCharArray,
  key : UInt16,
) -> Int32 {
  let args = m_arrays__binary_search_array_char_char.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_u16(1, key)
  let value = m_arrays__binary_search_array_char_char.invoke_static_i32(args)
  m_arrays__binary_search_array_char_char.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_char_int_int_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([CIIC)I", true,
)

///|
/// Searches a range of the specified array of chars for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(char[],%20int,%20int,%20char)>
pub fn Arrays::binary_search_array_char_int_int_char(
  a : @JniRuntime.JCharArray,
  from_index : Int32,
  to_index : Int32,
  key : UInt16,
) -> Int32 {
  let args = m_arrays__binary_search_array_char_int_int_char.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_u16(3, key)
  let value = m_arrays__binary_search_array_char_int_int_char.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_char_int_int_char.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([DD)I", true,
)

///|
/// Searches the specified array of doubles for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(double[],%20double)>
pub fn Arrays::binary_search_array_double_double(
  a : @JniRuntime.JDoubleArray,
  key : Double,
) -> Int32 {
  let args = m_arrays__binary_search_array_double_double.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_f64(1, key)
  let value = m_arrays__binary_search_array_double_double.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_double_double.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_double_int_int_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([DIID)I", true,
)

///|
/// Searches a range of the specified array of doubles for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(double[],%20int,%20int,%20double)>
pub fn Arrays::binary_search_array_double_int_int_double(
  a : @JniRuntime.JDoubleArray,
  from_index : Int32,
  to_index : Int32,
  key : Double,
) -> Int32 {
  let args = m_arrays__binary_search_array_double_int_int_double.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_f64(3, key)
  let value = m_arrays__binary_search_array_double_int_int_double.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_double_int_int_double.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([FF)I", true,
)

///|
/// Searches the specified array of floats for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(float[],%20float)>
pub fn Arrays::binary_search_array_float_float(
  a : @JniRuntime.JFloatArray,
  key : Float,
) -> Int32 {
  let args = m_arrays__binary_search_array_float_float.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, key)
  let value = m_arrays__binary_search_array_float_float.invoke_static_i32(args)
  m_arrays__binary_search_array_float_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_float_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([FIIF)I", true,
)

///|
/// Searches a range of the specified array of floats for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(float[],%20int,%20int,%20float)>
pub fn Arrays::binary_search_array_float_int_int_float(
  a : @JniRuntime.JFloatArray,
  from_index : Int32,
  to_index : Int32,
  key : Float,
) -> Int32 {
  let args = m_arrays__binary_search_array_float_int_int_float.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_f32(3, key)
  let value = m_arrays__binary_search_array_float_int_int_float.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_float_int_int_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([II)I", true,
)

///|
/// Searches the specified array of ints for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(int[],%20int)>
pub fn Arrays::binary_search_array_int_int(
  a : @JniRuntime.JIntArray,
  key : Int32,
) -> Int32 {
  let args = m_arrays__binary_search_array_int_int.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, key)
  let value = m_arrays__binary_search_array_int_int.invoke_static_i32(args)
  m_arrays__binary_search_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([IIII)I", true,
)

///|
/// Searches a range of the specified array of ints for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(int[],%20int,%20int,%20int)>
pub fn Arrays::binary_search_array_int_int_int_int(
  a : @JniRuntime.JIntArray,
  from_index : Int32,
  to_index : Int32,
  key : Int32,
) -> Int32 {
  let args = m_arrays__binary_search_array_int_int_int_int.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i32(3, key)
  let value = m_arrays__binary_search_array_int_int_int_int.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_long_int_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([JIIJ)I", true,
)

///|
/// Searches a range of the specified array of longs for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(long[],%20int,%20int,%20long)>
pub fn Arrays::binary_search_array_long_int_int_long(
  a : @JniRuntime.JLongArray,
  from_index : Int32,
  to_index : Int32,
  key : Int64,
) -> Int32 {
  let args = m_arrays__binary_search_array_long_int_int_long.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i64(3, key)
  let value = m_arrays__binary_search_array_long_int_int_long.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_long_int_int_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([JJ)I", true,
)

///|
/// Searches the specified array of longs for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(long[],%20long)>
pub fn Arrays::binary_search_array_long_long(
  a : @JniRuntime.JLongArray,
  key : Int64,
) -> Int32 {
  let args = m_arrays__binary_search_array_long_long.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, key)
  let value = m_arrays__binary_search_array_long_long.invoke_static_i32(args)
  m_arrays__binary_search_array_long_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_short_int_int_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([SIIS)I", true,
)

///|
/// Searches a range of the specified array of shorts for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(short[],%20int,%20int,%20short)>
pub fn Arrays::binary_search_array_short_int_int_short(
  a : @JniRuntime.JShortArray,
  from_index : Int32,
  to_index : Int32,
  key : Int16,
) -> Int32 {
  let args = m_arrays__binary_search_array_short_int_int_short.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i16(3, key)
  let value = m_arrays__binary_search_array_short_int_int_short.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_array_short_int_int_short.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_array_short_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([SS)I", true,
)

///|
/// Searches the specified array of shorts for the specified value using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(short[],%20short)>
pub fn Arrays::binary_search_array_short_short(
  a : @JniRuntime.JShortArray,
  key : Int16,
) -> Int32 {
  let args = m_arrays__binary_search_array_short_short.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i16(1, key)
  let value = m_arrays__binary_search_array_short_short.invoke_static_i32(args)
  m_arrays__binary_search_array_short_short.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_arrays__binary_search_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)I",
  true,
)

///|
/// Searches the specified array for the specified object using the binary search algorithm.
/// signature: <T:Ljava/lang/Object;>([TT;TT;Ljava/util/Comparator<-TT;>;)I
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(java.lang.Object[],%20java.lang.Object,%20java.util.Comparator)>
pub fn[T : @JniRuntime.JavaObject, W : IsComparator] Arrays::binary_search_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  key : T,
  c : W?,
) -> Int32 {
  let args = m_arrays__binary_search_comparator.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let held2 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_arrays__binary_search_comparator.invoke_static_i32(args)
  m_arrays__binary_search_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_arrays__binary_search_int_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([Ljava/lang/Object;IILjava/lang/Object;)I",
  true,
)

///|
/// Searches a range of the specified array for the specified object using the binary search algorithm.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(java.lang.Object[],%20int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Arrays::binary_search_int_int_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  key : T,
) -> Int32 {
  let args = m_arrays__binary_search_int_int_object.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = key.as_object().as_jobject()
  args.set_obj(3, held3)
  let value = m_arrays__binary_search_int_int_object.invoke_static_i32(args)
  m_arrays__binary_search_int_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_arrays__binary_search_int_int_object_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"binarySearch", b"([Ljava/lang/Object;IILjava/lang/Object;Ljava/util/Comparator;)I",
  true,
)

///|
/// Searches a range of the specified array for the specified object using the binary search algorithm.
/// signature: <T:Ljava/lang/Object;>([TT;IITT;Ljava/util/Comparator<-TT;>;)I
/// Docs: <https://developer.android.com/reference/java/util/Arrays#binarySearch(java.lang.Object[],%20int,%20int,%20java.lang.Object,%20java.util.Comparator)>
pub fn[T : @JniRuntime.JavaObject, W : IsComparator] Arrays::binary_search_int_int_object_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  key : T,
  c : W?,
) -> Int32 {
  let args = m_arrays__binary_search_int_int_object_comparator.borrow_args(5)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = key.as_jobject()
  args.set_obj(3, held3)
  let held4 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_arrays__binary_search_int_int_object_comparator.invoke_static_i32(
    args,
  )
  m_arrays__binary_search_int_int_object_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_arrays__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([B[B)I", true,
)

///|
/// Compares two `byte` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(byte[],%20byte[])>
pub fn Arrays::compare(
  a : @JniRuntime.JByteArray?,
  b : @JniRuntime.JByteArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare.invoke_static_i32(args)
  m_arrays__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_bool_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([Z[Z)I", true,
)

///|
/// Compares two `boolean` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(boolean[],%20boolean[])>
pub fn Arrays::compare_array_bool_array_bool(
  a : @JniRuntime.JBooleanArray?,
  b : @JniRuntime.JBooleanArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_bool_array_bool.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_bool_array_bool.invoke_static_i32(args)
  m_arrays__compare_array_bool_array_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_bool_array_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_bool_int_int_array_bool_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([ZII[ZII)I", true,
)

///|
/// Compares two `boolean` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(boolean[],%20int,%20int,%20boolean[],%20int,%20int)>
pub fn Arrays::compare_array_bool_int_int_array_bool_int_int(
  a : @JniRuntime.JBooleanArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JBooleanArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_bool_int_int_array_bool_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_bool_int_int_array_bool_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_bool_int_int_array_bool_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_bool_int_int_array_bool_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_char_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([C[C)I", true,
)

///|
/// Compares two `char` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(char[],%20char[])>
pub fn Arrays::compare_array_char_array_char(
  a : @JniRuntime.JCharArray?,
  b : @JniRuntime.JCharArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_char_array_char.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_char_array_char.invoke_static_i32(args)
  m_arrays__compare_array_char_array_char.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_char_array_char_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_char_int_int_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([CII[CII)I", true,
)

///|
/// Compares two `char` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(char[],%20int,%20int,%20char[],%20int,%20int)>
pub fn Arrays::compare_array_char_int_int_array_char_int_int(
  a : @JniRuntime.JCharArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JCharArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_char_int_int_array_char_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_char_int_int_array_char_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_char_int_int_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_char_int_int_array_char_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_comparable_array_comparable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([Ljava/lang/Comparable;[Ljava/lang/Comparable;)I",
  true,
)

///|
/// Compares two `Object` arrays, within comparable elements, lexicographically.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>([TT;[TT;)I
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(java.lang.Comparable[],%20java.lang.Comparable[])>
pub fn Arrays::compare_array_comparable_array_comparable(
  a : @JniRuntime.JObjectArray[@JavaLang.Comparable[@JniRuntime.JObject]]?,
  b : @JniRuntime.JObjectArray[@JavaLang.Comparable[@JniRuntime.JObject]]?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_comparable_array_comparable.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_comparable_array_comparable.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_comparable_array_comparable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_comparable_array_comparable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_comparable_int_int_array_comparable_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([Ljava/lang/Comparable;II[Ljava/lang/Comparable;II)I",
  true,
)

///|
/// Compares two `Object` arrays lexicographically over the specified ranges.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>([TT;II[TT;II)I
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(java.lang.Comparable[],%20int,%20int,%20java.lang.Comparable[],%20int,%20int)>
pub fn Arrays::compare_array_comparable_int_int_array_comparable_int_int(
  a : @JniRuntime.JObjectArray[@JavaLang.Comparable[@JniRuntime.JObject]],
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JObjectArray[@JavaLang.Comparable[@JniRuntime.JObject]],
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_comparable_int_int_array_comparable_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_comparable_int_int_array_comparable_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_comparable_int_int_array_comparable_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_comparable_int_int_array_comparable_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_double_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([D[D)I", true,
)

///|
/// Compares two `double` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(double[],%20double[])>
pub fn Arrays::compare_array_double_array_double(
  a : @JniRuntime.JDoubleArray?,
  b : @JniRuntime.JDoubleArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_double_array_double.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_double_array_double.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_double_array_double.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_double_array_double_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_double_int_int_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([DII[DII)I", true,
)

///|
/// Compares two `double` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(double[],%20int,%20int,%20double[],%20int,%20int)>
pub fn Arrays::compare_array_double_int_int_array_double_int_int(
  a : @JniRuntime.JDoubleArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JDoubleArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_double_int_int_array_double_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_double_int_int_array_double_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_double_int_int_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_double_int_int_array_double_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_float_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([F[F)I", true,
)

///|
/// Compares two `float` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(float[],%20float[])>
pub fn Arrays::compare_array_float_array_float(
  a : @JniRuntime.JFloatArray?,
  b : @JniRuntime.JFloatArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_float_array_float.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_float_array_float.invoke_static_i32(args)
  m_arrays__compare_array_float_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_float_array_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_float_int_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([FII[FII)I", true,
)

///|
/// Compares two `float` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(float[],%20int,%20int,%20float[],%20int,%20int)>
pub fn Arrays::compare_array_float_int_int_array_float_int_int(
  a : @JniRuntime.JFloatArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JFloatArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_float_int_int_array_float_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_float_int_int_array_float_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_float_int_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_float_int_int_array_float_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([I[I)I", true,
)

///|
/// Compares two `int` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(int[],%20int[])>
pub fn Arrays::compare_array_int_array_int(
  a : @JniRuntime.JIntArray?,
  b : @JniRuntime.JIntArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_int_array_int.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_int_array_int.invoke_static_i32(args)
  m_arrays__compare_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_int_array_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_int_int_int_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([III[III)I", true,
)

///|
/// Compares two `int` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(int[],%20int,%20int,%20int[],%20int,%20int)>
pub fn Arrays::compare_array_int_int_int_array_int_int_int(
  a : @JniRuntime.JIntArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JIntArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_int_int_int_array_int_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_int_int_int_array_int_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_int_int_int_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_int_int_int_array_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_long_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([J[J)I", true,
)

///|
/// Compares two `long` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(long[],%20long[])>
pub fn Arrays::compare_array_long_array_long(
  a : @JniRuntime.JLongArray?,
  b : @JniRuntime.JLongArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_long_array_long.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_long_array_long.invoke_static_i32(args)
  m_arrays__compare_array_long_array_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_long_array_long_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_long_int_int_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([JII[JII)I", true,
)

///|
/// Compares two `long` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(long[],%20int,%20int,%20long[],%20int,%20int)>
pub fn Arrays::compare_array_long_int_int_array_long_int_int(
  a : @JniRuntime.JLongArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JLongArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_long_int_int_array_long_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_long_int_int_array_long_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_long_int_int_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_long_int_int_array_long_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_object_array_object_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([Ljava/lang/Object;[Ljava/lang/Object;Ljava/util/Comparator;)I",
  true,
)

///|
/// Compares two `Object` arrays lexicographically using a specified comparator.
/// signature: <T:Ljava/lang/Object;>([TT;[TT;Ljava/util/Comparator<-TT;>;)I
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(java.lang.Object[],%20java.lang.Object[],%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::compare_array_object_array_object_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
  b : @JniRuntime.JObjectArray[@JavaLang.Object]?,
  cmp : W,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_object_array_object_comparator.borrow_args(
    3,
  )
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = cmp.as_comparator().as_jobject()
  args.set_obj(2, held2)
  let value = m_arrays__compare_array_object_array_object_comparator.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_object_array_object_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn Arrays::compare_array_object_array_object_comparator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_object_int_int_array_object_int_int_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([Ljava/lang/Object;II[Ljava/lang/Object;IILjava/util/Comparator;)I",
  true,
)

///|
/// Compares two `Object` arrays lexicographically over the specified ranges.
/// signature: <T:Ljava/lang/Object;>([TT;II[TT;IILjava/util/Comparator<-TT;>;)I
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(java.lang.Object[],%20int,%20int,%20java.lang.Object[],%20int,%20int,%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::compare_array_object_int_int_array_object_int_int_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
  b_from_index : Int32,
  b_to_index : Int32,
  cmp : W,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_object_int_int_array_object_int_int_comparator.borrow_args(
    7,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let held6 = cmp.as_comparator().as_jobject()
  args.set_obj(6, held6)
  let value = m_arrays__compare_array_object_int_int_array_object_int_int_comparator.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_object_int_int_array_object_int_int_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  value
}

///|
pub fn Arrays::compare_array_object_int_int_array_object_int_int_comparator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_short_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([S[S)I", true,
)

///|
/// Compares two `short` arrays lexicographically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(short[],%20short[])>
pub fn Arrays::compare_array_short_array_short(
  a : @JniRuntime.JShortArray?,
  b : @JniRuntime.JShortArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_short_array_short.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_array_short_array_short.invoke_static_i32(args)
  m_arrays__compare_array_short_array_short.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_array_short_array_short_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_array_short_int_int_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([SII[SII)I", true,
)

///|
/// Compares two `short` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(short[],%20int,%20int,%20short[],%20int,%20int)>
pub fn Arrays::compare_array_short_int_int_array_short_int_int(
  a : @JniRuntime.JShortArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JShortArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_array_short_int_int_array_short_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_array_short_int_int_array_short_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_array_short_int_int_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_array_short_int_int_array_short_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_int_int_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compare", b"([BII[BII)I", true,
)

///|
/// Compares two `byte` arrays lexicographically over the specified ranges.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compare(byte[],%20int,%20int,%20byte[],%20int,%20int)>
pub fn Arrays::compare_int_int_array_byte_int_int(
  a : @JniRuntime.JByteArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JByteArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_int_int_array_byte_int_int.borrow_args(6)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_int_int_array_byte_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_int_int_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_int_int_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([B[B)I", true,
)

///|
/// Compares two `byte` arrays lexicographically, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(byte[],%20byte[])>
pub fn Arrays::compare_unsigned(
  a : @JniRuntime.JByteArray?,
  b : @JniRuntime.JByteArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_unsigned.invoke_static_i32(args)
  m_arrays__compare_unsigned.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_unsigned_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([I[I)I", true,
)

///|
/// Compares two `int` arrays lexicographically, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(int[],%20int[])>
pub fn Arrays::compare_unsigned_array_int_array_int(
  a : @JniRuntime.JIntArray?,
  b : @JniRuntime.JIntArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_array_int_array_int.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_unsigned_array_int_array_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_unsigned_array_int_array_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_array_int_int_int_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([III[III)I", true,
)

///|
/// Compares two `int` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(int[],%20int,%20int,%20int[],%20int,%20int)>
pub fn Arrays::compare_unsigned_array_int_int_int_array_int_int_int(
  a : @JniRuntime.JIntArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JIntArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_array_int_int_int_array_int_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_unsigned_array_int_int_int_array_int_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_array_int_int_int_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_unsigned_array_int_int_int_array_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_array_long_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([J[J)I", true,
)

///|
/// Compares two `long` arrays lexicographically, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(long[],%20long[])>
pub fn Arrays::compare_unsigned_array_long_array_long(
  a : @JniRuntime.JLongArray?,
  b : @JniRuntime.JLongArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_array_long_array_long.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_unsigned_array_long_array_long.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_array_long_array_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_unsigned_array_long_array_long_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_array_long_int_int_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([JII[JII)I", true,
)

///|
/// Compares two `long` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(long[],%20int,%20int,%20long[],%20int,%20int)>
pub fn Arrays::compare_unsigned_array_long_int_int_array_long_int_int(
  a : @JniRuntime.JLongArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JLongArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_array_long_int_int_array_long_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_unsigned_array_long_int_int_array_long_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_array_long_int_int_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_unsigned_array_long_int_int_array_long_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_array_short_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([S[S)I", true,
)

///|
/// Compares two `short` arrays lexicographically, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(short[],%20short[])>
pub fn Arrays::compare_unsigned_array_short_array_short(
  a : @JniRuntime.JShortArray?,
  b : @JniRuntime.JShortArray?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_array_short_array_short.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__compare_unsigned_array_short_array_short.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_array_short_array_short.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::compare_unsigned_array_short_array_short_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_array_short_int_int_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([SII[SII)I", true,
)

///|
/// Compares two `short` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(short[],%20int,%20int,%20short[],%20int,%20int)>
pub fn Arrays::compare_unsigned_array_short_int_int_array_short_int_int(
  a : @JniRuntime.JShortArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JShortArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_array_short_int_int_array_short_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_unsigned_array_short_int_int_array_short_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_array_short_int_int_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_unsigned_array_short_int_int_array_short_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__compare_unsigned_int_int_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"compareUnsigned", b"([BII[BII)I", true,
)

///|
/// Compares two `byte` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#compareUnsigned(byte[],%20int,%20int,%20byte[],%20int,%20int)>
pub fn Arrays::compare_unsigned_int_int_array_byte_int_int(
  a : @JniRuntime.JByteArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JByteArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__compare_unsigned_int_int_array_byte_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__compare_unsigned_int_int_array_byte_int_int.invoke_static_i32(
    args,
  )
  m_arrays__compare_unsigned_int_int_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::compare_unsigned_int_int_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__copy_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([BI)[B", true,
)

///|
/// Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(byte[],%20int)>
pub fn Arrays::copy_of(
  original : @JniRuntime.JByteArray,
  new_length : Int32,
) -> @JniRuntime.JByteArray {
  let args = m_arrays__copy_of.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of.invoke_static_obj(args)
  m_arrays__copy_of.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_bool_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([ZI)[Z", true,
)

///|
/// Copies the specified array, truncating or padding with `false` (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(boolean[],%20int)>
pub fn Arrays::copy_of_array_bool_int(
  original : @JniRuntime.JBooleanArray,
  new_length : Int32,
) -> @JniRuntime.JBooleanArray {
  let args = m_arrays__copy_of_array_bool_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_bool_int.invoke_static_obj(args)
  m_arrays__copy_of_array_bool_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JBooleanArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JBooleanArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([CI)[C", true,
)

///|
/// Copies the specified array, truncating or padding with null characters (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(char[],%20int)>
pub fn Arrays::copy_of_array_char_int(
  original : @JniRuntime.JCharArray,
  new_length : Int32,
) -> @JniRuntime.JCharArray {
  let args = m_arrays__copy_of_array_char_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_char_int.invoke_static_obj(args)
  m_arrays__copy_of_array_char_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JCharArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JCharArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_double_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([DI)[D", true,
)

///|
/// Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(double[],%20int)>
pub fn Arrays::copy_of_array_double_int(
  original : @JniRuntime.JDoubleArray,
  new_length : Int32,
) -> @JniRuntime.JDoubleArray {
  let args = m_arrays__copy_of_array_double_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_double_int.invoke_static_obj(args)
  m_arrays__copy_of_array_double_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JDoubleArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JDoubleArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([FI)[F", true,
)

///|
/// Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(float[],%20int)>
pub fn Arrays::copy_of_array_float_int(
  original : @JniRuntime.JFloatArray,
  new_length : Int32,
) -> @JniRuntime.JFloatArray {
  let args = m_arrays__copy_of_array_float_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_float_int.invoke_static_obj(args)
  m_arrays__copy_of_array_float_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([II)[I", true,
)

///|
/// Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(int[],%20int)>
pub fn Arrays::copy_of_array_int_int(
  original : @JniRuntime.JIntArray,
  new_length : Int32,
) -> @JniRuntime.JIntArray {
  let args = m_arrays__copy_of_array_int_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_int_int.invoke_static_obj(args)
  m_arrays__copy_of_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([JI)[J", true,
)

///|
/// Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(long[],%20int)>
pub fn Arrays::copy_of_array_long_int(
  original : @JniRuntime.JLongArray,
  new_length : Int32,
) -> @JniRuntime.JLongArray {
  let args = m_arrays__copy_of_array_long_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_long_int.invoke_static_obj(args)
  m_arrays__copy_of_array_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JLongArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JLongArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_object_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([Ljava/lang/Object;I)[Ljava/lang/Object;", true,
)

///|
/// Copies the specified array, truncating or padding with nulls (if necessary) so the copy has the specified length.
/// signature: <T:Ljava/lang/Object;>([TT;I)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(java.lang.Object[],%20int)>
pub fn Arrays::copy_of_array_object_int(
  original : @JniRuntime.JObjectArray[@JavaLang.Object],
  new_length : Int32,
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let args = m_arrays__copy_of_array_object_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_object_int.invoke_static_obj(args)
  m_arrays__copy_of_array_object_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_object_int_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;",
  true,
)

///|
/// Copies the specified array, truncating or padding with nulls (if necessary) so the copy has the specified length.
/// signature: <T:Ljava/lang/Object;U:Ljava/lang/Object;>([TU;ILjava/lang/Class<+[TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(java.lang.Object[],%20int,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] Arrays::copy_of_array_object_int_class(
  original : @JniRuntime.JObjectArray[@JavaLang.Object],
  new_length : Int32,
  new_type : W,
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let args = m_arrays__copy_of_array_object_int_class.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let held2 = new_type.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_arrays__copy_of_array_object_int_class.invoke_static_obj(args)
  m_arrays__copy_of_array_object_int_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_array_short_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOf", b"([SI)[S", true,
)

///|
/// Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOf(short[],%20int)>
pub fn Arrays::copy_of_array_short_int(
  original : @JniRuntime.JShortArray,
  new_length : Int32,
) -> @JniRuntime.JShortArray {
  let args = m_arrays__copy_of_array_short_int.borrow_args(2)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_length)
  let value = m_arrays__copy_of_array_short_int.invoke_static_obj(args)
  m_arrays__copy_of_array_short_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JShortArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JShortArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([BII)[B", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(byte[],%20int,%20int)>
pub fn Arrays::copy_of_range(
  original : @JniRuntime.JByteArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JByteArray {
  let args = m_arrays__copy_of_range.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range.invoke_static_obj(args)
  m_arrays__copy_of_range.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_bool_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([ZII)[Z", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(boolean[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_bool_int_int(
  original : @JniRuntime.JBooleanArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JBooleanArray {
  let args = m_arrays__copy_of_range_array_bool_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_bool_int_int.invoke_static_obj(args)
  m_arrays__copy_of_range_array_bool_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JBooleanArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JBooleanArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([CII)[C", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(char[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_char_int_int(
  original : @JniRuntime.JCharArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JCharArray {
  let args = m_arrays__copy_of_range_array_char_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_char_int_int.invoke_static_obj(args)
  m_arrays__copy_of_range_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JCharArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JCharArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([DII)[D", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(double[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_double_int_int(
  original : @JniRuntime.JDoubleArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JDoubleArray {
  let args = m_arrays__copy_of_range_array_double_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_double_int_int.invoke_static_obj(
    args,
  )
  m_arrays__copy_of_range_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JDoubleArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JDoubleArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([FII)[F", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(float[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_float_int_int(
  original : @JniRuntime.JFloatArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JFloatArray {
  let args = m_arrays__copy_of_range_array_float_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_float_int_int.invoke_static_obj(
    args,
  )
  m_arrays__copy_of_range_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([III)[I", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(int[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_int_int_int(
  original : @JniRuntime.JIntArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JIntArray {
  let args = m_arrays__copy_of_range_array_int_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_int_int_int.invoke_static_obj(args)
  m_arrays__copy_of_range_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([JII)[J", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(long[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_long_int_int(
  original : @JniRuntime.JLongArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JLongArray {
  let args = m_arrays__copy_of_range_array_long_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_long_int_int.invoke_static_obj(args)
  m_arrays__copy_of_range_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JLongArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JLongArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_object_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([Ljava/lang/Object;II)[Ljava/lang/Object;",
  true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// signature: <T:Ljava/lang/Object;>([TT;II)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(java.lang.Object[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_object_int_int(
  original : @JniRuntime.JObjectArray[@JavaLang.Object],
  from : Int32,
  to : Int32,
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let args = m_arrays__copy_of_range_array_object_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_object_int_int.invoke_static_obj(
    args,
  )
  m_arrays__copy_of_range_array_object_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_object_int_int_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([Ljava/lang/Object;IILjava/lang/Class;)[Ljava/lang/Object;",
  true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// signature: <T:Ljava/lang/Object;U:Ljava/lang/Object;>([TU;IILjava/lang/Class<+[TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(java.lang.Object[],%20int,%20int,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] Arrays::copy_of_range_array_object_int_int_class(
  original : @JniRuntime.JObjectArray[@JavaLang.Object],
  from : Int32,
  to : Int32,
  new_type : W,
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let args = m_arrays__copy_of_range_array_object_int_int_class.borrow_args(4)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let held3 = new_type.as_class().as_jobject()
  args.set_obj(3, held3)
  let value = m_arrays__copy_of_range_array_object_int_int_class.invoke_static_obj(
    args,
  )
  m_arrays__copy_of_range_array_object_int_int_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_arrays__copy_of_range_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"copyOfRange", b"([SII)[S", true,
)

///|
/// Copies the specified range of the specified array into a new array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#copyOfRange(short[],%20int,%20int)>
pub fn Arrays::copy_of_range_array_short_int_int(
  original : @JniRuntime.JShortArray,
  from : Int32,
  to : Int32,
) -> @JniRuntime.JShortArray {
  let args = m_arrays__copy_of_range_array_short_int_int.borrow_args(3)
  let held0 = original.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  let value = m_arrays__copy_of_range_array_short_int_int.invoke_static_obj(
    args,
  )
  m_arrays__copy_of_range_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JShortArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JShortArray::from_jobject(obj)
  }
}

///|
let m_arrays__deep_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"deepEquals", b"([Ljava/lang/Object;[Ljava/lang/Object;)Z",
  true,
)

///|
/// Returns `true` if the two specified arrays are deeply equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#deepEquals(java.lang.Object[],%20java.lang.Object[])>
pub fn Arrays::deep_equals(
  a1 : @JniRuntime.JObjectArray[@JavaLang.Object]?,
  a2 : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> Bool {
  let args = m_arrays__deep_equals.borrow_args(2)
  let held0 = match a1 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__deep_equals.invoke_static_bool(args)
  m_arrays__deep_equals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__deep_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"deepHashCode", b"([Ljava/lang/Object;)I", true,
)

///|
/// Returns a hash code based on the "deep contents" of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#deepHashCode(java.lang.Object[])>
pub fn Arrays::deep_hash_code(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__deep_hash_code.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__deep_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"deepToString", b"([Ljava/lang/Object;)Ljava/lang/String;",
  true,
)

///|
/// Returns a string representation of the "deep contents" of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#deepToString(java.lang.Object[])>
pub fn Arrays::deep_to_string(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__deep_to_string.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([B[B)Z", true,
)

///|
/// Returns `true` if the two specified arrays of bytes are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(byte[],%20byte[])>
pub fn Arrays::equals(
  a : @JniRuntime.JByteArray?,
  a2 : @JniRuntime.JByteArray?,
) -> Bool {
  let args = m_arrays__equals.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals.invoke_static_bool(args)
  m_arrays__equals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_bool_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([Z[Z)Z", true,
)

///|
/// Returns `true` if the two specified arrays of booleans are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(boolean[],%20boolean[])>
pub fn Arrays::equals_array_bool_array_bool(
  a : @JniRuntime.JBooleanArray?,
  a2 : @JniRuntime.JBooleanArray?,
) -> Bool {
  let args = m_arrays__equals_array_bool_array_bool.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_bool_array_bool.invoke_static_bool(args)
  m_arrays__equals_array_bool_array_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_bool_int_int_array_bool_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([ZII[ZII)Z", true,
)

///|
/// Returns true if the two specified arrays of booleans, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(boolean[],%20int,%20int,%20boolean[],%20int,%20int)>
pub fn Arrays::equals_array_bool_int_int_array_bool_int_int(
  a : @JniRuntime.JBooleanArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JBooleanArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_bool_int_int_array_bool_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_bool_int_int_array_bool_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_bool_int_int_array_bool_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_bool_int_int_array_bool_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_char_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([C[C)Z", true,
)

///|
/// Returns `true` if the two specified arrays of chars are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(char[],%20char[])>
pub fn Arrays::equals_array_char_array_char(
  a : @JniRuntime.JCharArray?,
  a2 : @JniRuntime.JCharArray?,
) -> Bool {
  let args = m_arrays__equals_array_char_array_char.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_char_array_char.invoke_static_bool(args)
  m_arrays__equals_array_char_array_char.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_char_int_int_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([CII[CII)Z", true,
)

///|
/// Returns true if the two specified arrays of chars, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(char[],%20int,%20int,%20char[],%20int,%20int)>
pub fn Arrays::equals_array_char_int_int_array_char_int_int(
  a : @JniRuntime.JCharArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JCharArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_char_int_int_array_char_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_char_int_int_array_char_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_char_int_int_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_char_int_int_array_char_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_double_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([D[D)Z", true,
)

///|
/// Returns `true` if the two specified arrays of doubles are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(double[],%20double[])>
pub fn Arrays::equals_array_double_array_double(
  a : @JniRuntime.JDoubleArray?,
  a2 : @JniRuntime.JDoubleArray?,
) -> Bool {
  let args = m_arrays__equals_array_double_array_double.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_double_array_double.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_double_array_double.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_double_int_int_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([DII[DII)Z", true,
)

///|
/// Returns true if the two specified arrays of doubles, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(double[],%20int,%20int,%20double[],%20int,%20int)>
pub fn Arrays::equals_array_double_int_int_array_double_int_int(
  a : @JniRuntime.JDoubleArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JDoubleArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_double_int_int_array_double_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_double_int_int_array_double_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_double_int_int_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_double_int_int_array_double_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_float_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([F[F)Z", true,
)

///|
/// Returns `true` if the two specified arrays of floats are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(float[],%20float[])>
pub fn Arrays::equals_array_float_array_float(
  a : @JniRuntime.JFloatArray?,
  a2 : @JniRuntime.JFloatArray?,
) -> Bool {
  let args = m_arrays__equals_array_float_array_float.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_float_array_float.invoke_static_bool(args)
  m_arrays__equals_array_float_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_float_int_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([FII[FII)Z", true,
)

///|
/// Returns true if the two specified arrays of floats, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(float[],%20int,%20int,%20float[],%20int,%20int)>
pub fn Arrays::equals_array_float_int_int_array_float_int_int(
  a : @JniRuntime.JFloatArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JFloatArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_float_int_int_array_float_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_float_int_int_array_float_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_float_int_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_float_int_int_array_float_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([I[I)Z", true,
)

///|
/// Returns `true` if the two specified arrays of ints are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(int[],%20int[])>
pub fn Arrays::equals_array_int_array_int(
  a : @JniRuntime.JIntArray?,
  a2 : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_arrays__equals_array_int_array_int.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_int_array_int.invoke_static_bool(args)
  m_arrays__equals_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_int_int_int_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([III[III)Z", true,
)

///|
/// Returns true if the two specified arrays of ints, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(int[],%20int,%20int,%20int[],%20int,%20int)>
pub fn Arrays::equals_array_int_int_int_array_int_int_int(
  a : @JniRuntime.JIntArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JIntArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_int_int_int_array_int_int_int.borrow_args(6)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_int_int_int_array_int_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_int_int_int_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_int_int_int_array_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_long_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([J[J)Z", true,
)

///|
/// Returns `true` if the two specified arrays of longs are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(long[],%20long[])>
pub fn Arrays::equals_array_long_array_long(
  a : @JniRuntime.JLongArray?,
  a2 : @JniRuntime.JLongArray?,
) -> Bool {
  let args = m_arrays__equals_array_long_array_long.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_long_array_long.invoke_static_bool(args)
  m_arrays__equals_array_long_array_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_long_int_int_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([JII[JII)Z", true,
)

///|
/// Returns true if the two specified arrays of longs, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(long[],%20int,%20int,%20long[],%20int,%20int)>
pub fn Arrays::equals_array_long_int_int_array_long_int_int(
  a : @JniRuntime.JLongArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JLongArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_long_int_int_array_long_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_long_int_int_array_long_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_long_int_int_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_long_int_int_array_long_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_object_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([Ljava/lang/Object;[Ljava/lang/Object;)Z", true,
)

///|
/// Returns `true` if the two specified arrays of Objects are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(java.lang.Object[],%20java.lang.Object[])>
pub fn Arrays::equals_array_object_array_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
  a2 : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> Bool {
  let args = m_arrays__equals_array_object_array_object.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_object_array_object.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_object_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_object_array_object_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([Ljava/lang/Object;[Ljava/lang/Object;Ljava/util/Comparator;)Z",
  true,
)

///|
/// Returns `true` if the two specified arrays of Objects are equal to one another.
/// signature: <T:Ljava/lang/Object;>([TT;[TT;Ljava/util/Comparator<-TT;>;)Z
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(java.lang.Object[],%20java.lang.Object[],%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::equals_array_object_array_object_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
  a2 : @JniRuntime.JObjectArray[@JavaLang.Object]?,
  cmp : W,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_object_array_object_comparator.borrow_args(
    3,
  )
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = cmp.as_comparator().as_jobject()
  args.set_obj(2, held2)
  let value = m_arrays__equals_array_object_array_object_comparator.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_object_array_object_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn Arrays::equals_array_object_array_object_comparator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_object_int_int_array_object_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([Ljava/lang/Object;II[Ljava/lang/Object;II)Z",
  true,
)

///|
/// Returns true if the two specified arrays of Objects, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(java.lang.Object[],%20int,%20int,%20java.lang.Object[],%20int,%20int)>
pub fn Arrays::equals_array_object_int_int_array_object_int_int(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_object_int_int_array_object_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_object_int_int_array_object_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_object_int_int_array_object_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_object_int_int_array_object_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_object_int_int_array_object_int_int_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([Ljava/lang/Object;II[Ljava/lang/Object;IILjava/util/Comparator;)Z",
  true,
)

///|
/// Returns true if the two specified arrays of Objects, over the specified ranges, are equal to one another.
/// signature: <T:Ljava/lang/Object;>([TT;II[TT;IILjava/util/Comparator<-TT;>;)Z
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(java.lang.Object[],%20int,%20int,%20java.lang.Object[],%20int,%20int,%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::equals_array_object_int_int_array_object_int_int_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
  b_from_index : Int32,
  b_to_index : Int32,
  cmp : W,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_object_int_int_array_object_int_int_comparator.borrow_args(
    7,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let held6 = cmp.as_comparator().as_jobject()
  args.set_obj(6, held6)
  let value = m_arrays__equals_array_object_int_int_array_object_int_int_comparator.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_object_int_int_array_object_int_int_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  value
}

///|
pub fn Arrays::equals_array_object_int_int_array_object_int_int_comparator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_array_short_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([S[S)Z", true,
)

///|
/// Returns `true` if the two specified arrays of shorts are equal to one another.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(short[],%20short[])>
pub fn Arrays::equals_array_short_array_short(
  a : @JniRuntime.JShortArray?,
  a2 : @JniRuntime.JShortArray?,
) -> Bool {
  let args = m_arrays__equals_array_short_array_short.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_arrays__equals_array_short_array_short.invoke_static_bool(args)
  m_arrays__equals_array_short_array_short.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrays__equals_array_short_int_int_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([SII[SII)Z", true,
)

///|
/// Returns true if the two specified arrays of shorts, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(short[],%20int,%20int,%20short[],%20int,%20int)>
pub fn Arrays::equals_array_short_int_int_array_short_int_int(
  a : @JniRuntime.JShortArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JShortArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_array_short_int_int_array_short_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_array_short_int_int_array_short_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_array_short_int_int_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_array_short_int_int_array_short_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__equals_int_int_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"equals", b"([BII[BII)Z", true,
)

///|
/// Returns true if the two specified arrays of bytes, over the specified ranges, are equal to one another.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#equals(byte[],%20int,%20int,%20byte[],%20int,%20int)>
pub fn Arrays::equals_int_int_array_byte_int_int(
  a : @JniRuntime.JByteArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JByteArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__equals_int_int_array_byte_int_int.borrow_args(6)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__equals_int_int_array_byte_int_int.invoke_static_bool(
    args,
  )
  m_arrays__equals_int_int_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::equals_int_int_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__fill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([Ljava/lang/Object;Ljava/lang/Object;)V", true,
)

///|
/// Assigns the specified Object reference to each element of the specified array of Objects.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(java.lang.Object[],%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Arrays::fill(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  val : T?,
) -> Unit {
  let args = m_arrays__fill.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  m_arrays__fill.invoke_static_void(args)
  m_arrays__fill.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__fill_array_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([ZZ)V", true,
)

///|
/// Assigns the specified boolean value to each element of the specified array of booleans.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(boolean[],%20boolean)>
pub fn Arrays::fill_array_bool_bool(
  a : @JniRuntime.JBooleanArray,
  val : Bool,
) -> Unit {
  let args = m_arrays__fill_array_bool_bool.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, val)
  m_arrays__fill_array_bool_bool.invoke_static_void(args)
  m_arrays__fill_array_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_bool_int_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([ZIIZ)V", true,
)

///|
/// Assigns the specified boolean value to each element of the specified range of the specified array of booleans.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(boolean[],%20int,%20int,%20boolean)>
pub fn Arrays::fill_array_bool_int_int_bool(
  a : @JniRuntime.JBooleanArray,
  from_index : Int32,
  to_index : Int32,
  val : Bool,
) -> Unit {
  let args = m_arrays__fill_array_bool_int_int_bool.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_bool(3, val)
  m_arrays__fill_array_bool_int_int_bool.invoke_static_void(args)
  m_arrays__fill_array_bool_int_int_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_byte_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([BB)V", true,
)

///|
/// Assigns the specified byte value to each element of the specified array of bytes.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(byte[],%20byte)>
pub fn Arrays::fill_array_byte_byte(
  a : @JniRuntime.JByteArray,
  val : Byte,
) -> Unit {
  let args = m_arrays__fill_array_byte_byte.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, val)
  m_arrays__fill_array_byte_byte.invoke_static_void(args)
  m_arrays__fill_array_byte_byte.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_byte_int_int_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([BIIB)V", true,
)

///|
/// Assigns the specified byte value to each element of the specified range of the specified array of bytes.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(byte[],%20int,%20int,%20byte)>
pub fn Arrays::fill_array_byte_int_int_byte(
  a : @JniRuntime.JByteArray,
  from_index : Int32,
  to_index : Int32,
  val : Byte,
) -> Unit {
  let args = m_arrays__fill_array_byte_int_int_byte.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_byte(3, val)
  m_arrays__fill_array_byte_int_int_byte.invoke_static_void(args)
  m_arrays__fill_array_byte_int_int_byte.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_char_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([CC)V", true,
)

///|
/// Assigns the specified char value to each element of the specified array of chars.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(char[],%20char)>
pub fn Arrays::fill_array_char_char(
  a : @JniRuntime.JCharArray,
  val : UInt16,
) -> Unit {
  let args = m_arrays__fill_array_char_char.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_u16(1, val)
  m_arrays__fill_array_char_char.invoke_static_void(args)
  m_arrays__fill_array_char_char.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_char_int_int_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([CIIC)V", true,
)

///|
/// Assigns the specified char value to each element of the specified range of the specified array of chars.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(char[],%20int,%20int,%20char)>
pub fn Arrays::fill_array_char_int_int_char(
  a : @JniRuntime.JCharArray,
  from_index : Int32,
  to_index : Int32,
  val : UInt16,
) -> Unit {
  let args = m_arrays__fill_array_char_int_int_char.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_u16(3, val)
  m_arrays__fill_array_char_int_int_char.invoke_static_void(args)
  m_arrays__fill_array_char_int_int_char.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([DD)V", true,
)

///|
/// Assigns the specified double value to each element of the specified array of doubles.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(double[],%20double)>
pub fn Arrays::fill_array_double_double(
  a : @JniRuntime.JDoubleArray,
  val : Double,
) -> Unit {
  let args = m_arrays__fill_array_double_double.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_f64(1, val)
  m_arrays__fill_array_double_double.invoke_static_void(args)
  m_arrays__fill_array_double_double.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_double_int_int_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([DIID)V", true,
)

///|
/// Assigns the specified double value to each element of the specified range of the specified array of doubles.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(double[],%20int,%20int,%20double)>
pub fn Arrays::fill_array_double_int_int_double(
  a : @JniRuntime.JDoubleArray,
  from_index : Int32,
  to_index : Int32,
  val : Double,
) -> Unit {
  let args = m_arrays__fill_array_double_int_int_double.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_f64(3, val)
  m_arrays__fill_array_double_int_int_double.invoke_static_void(args)
  m_arrays__fill_array_double_int_int_double.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([FF)V", true,
)

///|
/// Assigns the specified float value to each element of the specified array of floats.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(float[],%20float)>
pub fn Arrays::fill_array_float_float(
  a : @JniRuntime.JFloatArray,
  val : Float,
) -> Unit {
  let args = m_arrays__fill_array_float_float.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, val)
  m_arrays__fill_array_float_float.invoke_static_void(args)
  m_arrays__fill_array_float_float.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_float_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([FIIF)V", true,
)

///|
/// Assigns the specified float value to each element of the specified range of the specified array of floats.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(float[],%20int,%20int,%20float)>
pub fn Arrays::fill_array_float_int_int_float(
  a : @JniRuntime.JFloatArray,
  from_index : Int32,
  to_index : Int32,
  val : Float,
) -> Unit {
  let args = m_arrays__fill_array_float_int_int_float.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_f32(3, val)
  m_arrays__fill_array_float_int_int_float.invoke_static_void(args)
  m_arrays__fill_array_float_int_int_float.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([II)V", true,
)

///|
/// Assigns the specified int value to each element of the specified array of ints.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(int[],%20int)>
pub fn Arrays::fill_array_int_int(
  a : @JniRuntime.JIntArray,
  val : Int32,
) -> Unit {
  let args = m_arrays__fill_array_int_int.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, val)
  m_arrays__fill_array_int_int.invoke_static_void(args)
  m_arrays__fill_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([IIII)V", true,
)

///|
/// Assigns the specified int value to each element of the specified range of the specified array of ints.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(int[],%20int,%20int,%20int)>
pub fn Arrays::fill_array_int_int_int_int(
  a : @JniRuntime.JIntArray,
  from_index : Int32,
  to_index : Int32,
  val : Int32,
) -> Unit {
  let args = m_arrays__fill_array_int_int_int_int.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i32(3, val)
  m_arrays__fill_array_int_int_int_int.invoke_static_void(args)
  m_arrays__fill_array_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_long_int_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([JIIJ)V", true,
)

///|
/// Assigns the specified long value to each element of the specified range of the specified array of longs.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(long[],%20int,%20int,%20long)>
pub fn Arrays::fill_array_long_int_int_long(
  a : @JniRuntime.JLongArray,
  from_index : Int32,
  to_index : Int32,
  val : Int64,
) -> Unit {
  let args = m_arrays__fill_array_long_int_int_long.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i64(3, val)
  m_arrays__fill_array_long_int_int_long.invoke_static_void(args)
  m_arrays__fill_array_long_int_int_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([JJ)V", true,
)

///|
/// Assigns the specified long value to each element of the specified array of longs.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(long[],%20long)>
pub fn Arrays::fill_array_long_long(
  a : @JniRuntime.JLongArray,
  val : Int64,
) -> Unit {
  let args = m_arrays__fill_array_long_long.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, val)
  m_arrays__fill_array_long_long.invoke_static_void(args)
  m_arrays__fill_array_long_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_short_int_int_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([SIIS)V", true,
)

///|
/// Assigns the specified short value to each element of the specified range of the specified array of shorts.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(short[],%20int,%20int,%20short)>
pub fn Arrays::fill_array_short_int_int_short(
  a : @JniRuntime.JShortArray,
  from_index : Int32,
  to_index : Int32,
  val : Int16,
) -> Unit {
  let args = m_arrays__fill_array_short_int_int_short.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i16(3, val)
  m_arrays__fill_array_short_int_int_short.invoke_static_void(args)
  m_arrays__fill_array_short_int_int_short.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_array_short_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([SS)V", true,
)

///|
/// Assigns the specified short value to each element of the specified array of shorts.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(short[],%20short)>
pub fn Arrays::fill_array_short_short(
  a : @JniRuntime.JShortArray,
  val : Int16,
) -> Unit {
  let args = m_arrays__fill_array_short_short.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i16(1, val)
  m_arrays__fill_array_short_short.invoke_static_void(args)
  m_arrays__fill_array_short_short.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__fill_int_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"fill", b"([Ljava/lang/Object;IILjava/lang/Object;)V", true,
)

///|
/// Assigns the specified Object reference to each element of the specified range of the specified array of Objects.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#fill(java.lang.Object[],%20int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Arrays::fill_int_int_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  val : T?,
) -> Unit {
  let args = m_arrays__fill_int_int_object.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(3, held3)
  m_arrays__fill_int_int_object.invoke_static_void(args)
  m_arrays__fill_int_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([B)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(byte[])>
pub fn Arrays::hash_code(a : @JniRuntime.JByteArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([Z)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(boolean[])>
pub fn Arrays::hash_code_array_bool(a : @JniRuntime.JBooleanArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_bool.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([C)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(char[])>
pub fn Arrays::hash_code_array_char(a : @JniRuntime.JCharArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_char.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([D)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(double[])>
pub fn Arrays::hash_code_array_double(a : @JniRuntime.JDoubleArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_double.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([F)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(float[])>
pub fn Arrays::hash_code_array_float(a : @JniRuntime.JFloatArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_float.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([I)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(int[])>
pub fn Arrays::hash_code_array_int(a : @JniRuntime.JIntArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_int.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([J)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(long[])>
pub fn Arrays::hash_code_array_long(a : @JniRuntime.JLongArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_long.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([Ljava/lang/Object;)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(java.lang.Object[])>
pub fn Arrays::hash_code_array_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_object.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__hash_code_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"hashCode", b"([S)I", true,
)

///|
/// Returns a hash code based on the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#hashCode(short[])>
pub fn Arrays::hash_code_array_short(a : @JniRuntime.JShortArray?) -> Int32 {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__hash_code_array_short.invoke_static_i32_obj(held0)
  value
}

///|
let m_arrays__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([B[B)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `byte` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(byte[],%20byte[])>
pub fn Arrays::mismatch(
  a : @JniRuntime.JByteArray,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch.invoke_static_i32(args)
  m_arrays__mismatch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_bool_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([Z[Z)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `boolean` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(boolean[],%20boolean[])>
pub fn Arrays::mismatch_array_bool_array_bool(
  a : @JniRuntime.JBooleanArray,
  b : @JniRuntime.JBooleanArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_bool_array_bool.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_bool_array_bool.invoke_static_i32(args)
  m_arrays__mismatch_array_bool_array_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_bool_array_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_bool_int_int_array_bool_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([ZII[ZII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `boolean` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(boolean[],%20int,%20int,%20boolean[],%20int,%20int)>
pub fn Arrays::mismatch_array_bool_int_int_array_bool_int_int(
  a : @JniRuntime.JBooleanArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JBooleanArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_bool_int_int_array_bool_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_bool_int_int_array_bool_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_bool_int_int_array_bool_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_bool_int_int_array_bool_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_char_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([C[C)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `char` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(char[],%20char[])>
pub fn Arrays::mismatch_array_char_array_char(
  a : @JniRuntime.JCharArray,
  b : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_char_array_char.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_char_array_char.invoke_static_i32(args)
  m_arrays__mismatch_array_char_array_char.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_char_array_char_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_char_int_int_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([CII[CII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `char` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(char[],%20int,%20int,%20char[],%20int,%20int)>
pub fn Arrays::mismatch_array_char_int_int_array_char_int_int(
  a : @JniRuntime.JCharArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JCharArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_char_int_int_array_char_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_char_int_int_array_char_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_char_int_int_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_char_int_int_array_char_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_double_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([D[D)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `double` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(double[],%20double[])>
pub fn Arrays::mismatch_array_double_array_double(
  a : @JniRuntime.JDoubleArray,
  b : @JniRuntime.JDoubleArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_double_array_double.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_double_array_double.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_double_array_double.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_double_array_double_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_double_int_int_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([DII[DII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `double` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(double[],%20int,%20int,%20double[],%20int,%20int)>
pub fn Arrays::mismatch_array_double_int_int_array_double_int_int(
  a : @JniRuntime.JDoubleArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JDoubleArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_double_int_int_array_double_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_double_int_int_array_double_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_double_int_int_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_double_int_int_array_double_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_float_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([F[F)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `float` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(float[],%20float[])>
pub fn Arrays::mismatch_array_float_array_float(
  a : @JniRuntime.JFloatArray,
  b : @JniRuntime.JFloatArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_float_array_float.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_float_array_float.invoke_static_i32(args)
  m_arrays__mismatch_array_float_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_float_array_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_float_int_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([FII[FII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `float` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(float[],%20int,%20int,%20float[],%20int,%20int)>
pub fn Arrays::mismatch_array_float_int_int_array_float_int_int(
  a : @JniRuntime.JFloatArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JFloatArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_float_int_int_array_float_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_float_int_int_array_float_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_float_int_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_float_int_int_array_float_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([I[I)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `int` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(int[],%20int[])>
pub fn Arrays::mismatch_array_int_array_int(
  a : @JniRuntime.JIntArray,
  b : @JniRuntime.JIntArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_int_array_int.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_int_array_int.invoke_static_i32(args)
  m_arrays__mismatch_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_int_array_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_int_int_int_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([III[III)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `int` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(int[],%20int,%20int,%20int[],%20int,%20int)>
pub fn Arrays::mismatch_array_int_int_int_array_int_int_int(
  a : @JniRuntime.JIntArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JIntArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_int_int_int_array_int_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_int_int_int_array_int_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_int_int_int_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_int_int_int_array_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_long_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([J[J)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `long` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(long[],%20long[])>
pub fn Arrays::mismatch_array_long_array_long(
  a : @JniRuntime.JLongArray,
  b : @JniRuntime.JLongArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_long_array_long.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_long_array_long.invoke_static_i32(args)
  m_arrays__mismatch_array_long_array_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_long_array_long_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_long_int_int_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([JII[JII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `long` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(long[],%20int,%20int,%20long[],%20int,%20int)>
pub fn Arrays::mismatch_array_long_int_int_array_long_int_int(
  a : @JniRuntime.JLongArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JLongArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_long_int_int_array_long_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_long_int_int_array_long_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_long_int_int_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_long_int_int_array_long_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_object_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([Ljava/lang/Object;[Ljava/lang/Object;)I",
  true,
)

///|
/// Finds and returns the index of the first mismatch between two `Object` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(java.lang.Object[],%20java.lang.Object[])>
pub fn Arrays::mismatch_array_object_array_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_object_array_object.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_object_array_object.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_object_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_object_array_object_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_object_array_object_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([Ljava/lang/Object;[Ljava/lang/Object;Ljava/util/Comparator;)I",
  true,
)

///|
/// Finds and returns the index of the first mismatch between two `Object` arrays, otherwise return -1 if no mismatch is found.
/// signature: <T:Ljava/lang/Object;>([TT;[TT;Ljava/util/Comparator<-TT;>;)I
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(java.lang.Object[],%20java.lang.Object[],%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::mismatch_array_object_array_object_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
  cmp : W,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_object_array_object_comparator.borrow_args(
    3,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let held2 = cmp.as_comparator().as_jobject()
  args.set_obj(2, held2)
  let value = m_arrays__mismatch_array_object_array_object_comparator.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_object_array_object_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn Arrays::mismatch_array_object_array_object_comparator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_object_int_int_array_object_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([Ljava/lang/Object;II[Ljava/lang/Object;II)I",
  true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `Object` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(java.lang.Object[],%20int,%20int,%20java.lang.Object[],%20int,%20int)>
pub fn Arrays::mismatch_array_object_int_int_array_object_int_int(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_object_int_int_array_object_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_object_int_int_array_object_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_object_int_int_array_object_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_object_int_int_array_object_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_object_int_int_array_object_int_int_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([Ljava/lang/Object;II[Ljava/lang/Object;IILjava/util/Comparator;)I",
  true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `Object` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// signature: <T:Ljava/lang/Object;>([TT;II[TT;IILjava/util/Comparator<-TT;>;)I
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(java.lang.Object[],%20int,%20int,%20java.lang.Object[],%20int,%20int,%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::mismatch_array_object_int_int_array_object_int_int_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JObjectArray[@JavaLang.Object],
  b_from_index : Int32,
  b_to_index : Int32,
  cmp : W,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_object_int_int_array_object_int_int_comparator.borrow_args(
    7,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let held6 = cmp.as_comparator().as_jobject()
  args.set_obj(6, held6)
  let value = m_arrays__mismatch_array_object_int_int_array_object_int_int_comparator.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_object_int_int_array_object_int_int_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  value
}

///|
pub fn Arrays::mismatch_array_object_int_int_array_object_int_int_comparator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_short_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([S[S)I", true,
)

///|
/// Finds and returns the index of the first mismatch between two `short` arrays, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(short[],%20short[])>
pub fn Arrays::mismatch_array_short_array_short(
  a : @JniRuntime.JShortArray,
  b : @JniRuntime.JShortArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_short_array_short.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_arrays__mismatch_array_short_array_short.invoke_static_i32(args)
  m_arrays__mismatch_array_short_array_short.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Arrays::mismatch_array_short_array_short_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_array_short_int_int_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([SII[SII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `short` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(short[],%20int,%20int,%20short[],%20int,%20int)>
pub fn Arrays::mismatch_array_short_int_int_array_short_int_int(
  a : @JniRuntime.JShortArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JShortArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_array_short_int_int_array_short_int_int.borrow_args(
    6,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_array_short_int_int_array_short_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_array_short_int_int_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_array_short_int_int_array_short_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__mismatch_int_int_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"mismatch", b"([BII[BII)I", true,
)

///|
/// Finds and returns the relative index of the first mismatch between two `byte` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Arrays#mismatch(byte[],%20int,%20int,%20byte[],%20int,%20int)>
pub fn Arrays::mismatch_int_int_array_byte_int_int(
  a : @JniRuntime.JByteArray,
  a_from_index : Int32,
  a_to_index : Int32,
  b : @JniRuntime.JByteArray,
  b_from_index : Int32,
  b_to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_arrays__mismatch_int_int_array_byte_int_int.borrow_args(6)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a_from_index)
  args.set_i32(2, a_to_index)
  let held3 = b.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, b_from_index)
  args.set_i32(5, b_to_index)
  let value = m_arrays__mismatch_int_int_array_byte_int_int.invoke_static_i32(
    args,
  )
  m_arrays__mismatch_int_int_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Arrays::mismatch_int_int_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_arrays__parallel_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([DLjava/util/function/DoubleBinaryOperator;)V",
  true,
)

///|
/// Cumulates, in parallel, each element of the given array in place, using the supplied function.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(double[],%20java.util.function.DoubleBinaryOperator)>
pub fn[T : @JavaUtilFunction.IsDoubleBinaryOperator] Arrays::parallel_prefix(
  array : @JniRuntime.JDoubleArray,
  op : T,
) -> Unit {
  let args = m_arrays__parallel_prefix.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_double_binary_operator().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_prefix.invoke_static_void(args)
  m_arrays__parallel_prefix.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_prefix_array_int_int_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([ILjava/util/function/IntBinaryOperator;)V",
  true,
)

///|
/// Cumulates, in parallel, each element of the given array in place, using the supplied function.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(int[],%20java.util.function.IntBinaryOperator)>
pub fn[T : @JavaUtilFunction.IsIntBinaryOperator] Arrays::parallel_prefix_array_int_int_binary_operator(
  array : @JniRuntime.JIntArray,
  op : T,
) -> Unit {
  let args = m_arrays__parallel_prefix_array_int_int_binary_operator.borrow_args(
    2,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_int_binary_operator().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_prefix_array_int_int_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_array_int_int_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_prefix_array_int_int_int_int_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([IIILjava/util/function/IntBinaryOperator;)V",
  true,
)

///|
/// Performs `#parallelPrefix(int[], IntBinaryOperator)` for the given subrange of the array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(int[],%20int,%20int,%20java.util.function.IntBinaryOperator)>
pub fn[T : @JavaUtilFunction.IsIntBinaryOperator] Arrays::parallel_prefix_array_int_int_int_int_binary_operator(
  array : @JniRuntime.JIntArray,
  from_index : Int32,
  to_index : Int32,
  op : T,
) -> Unit {
  let args = m_arrays__parallel_prefix_array_int_int_int_int_binary_operator.borrow_args(
    4,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = op.as_int_binary_operator().as_jobject()
  args.set_obj(3, held3)
  m_arrays__parallel_prefix_array_int_int_int_int_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_array_int_int_int_int_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__parallel_prefix_array_long_int_int_long_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([JIILjava/util/function/LongBinaryOperator;)V",
  true,
)

///|
/// Performs `#parallelPrefix(long[], LongBinaryOperator)` for the given subrange of the array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(long[],%20int,%20int,%20java.util.function.LongBinaryOperator)>
pub fn[T : @JavaUtilFunction.IsLongBinaryOperator] Arrays::parallel_prefix_array_long_int_int_long_binary_operator(
  array : @JniRuntime.JLongArray,
  from_index : Int32,
  to_index : Int32,
  op : T,
) -> Unit {
  let args = m_arrays__parallel_prefix_array_long_int_int_long_binary_operator.borrow_args(
    4,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = op.as_long_binary_operator().as_jobject()
  args.set_obj(3, held3)
  m_arrays__parallel_prefix_array_long_int_int_long_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_array_long_int_int_long_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__parallel_prefix_array_long_long_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([JLjava/util/function/LongBinaryOperator;)V",
  true,
)

///|
/// Cumulates, in parallel, each element of the given array in place, using the supplied function.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(long[],%20java.util.function.LongBinaryOperator)>
pub fn[T : @JavaUtilFunction.IsLongBinaryOperator] Arrays::parallel_prefix_array_long_long_binary_operator(
  array : @JniRuntime.JLongArray,
  op : T,
) -> Unit {
  let args = m_arrays__parallel_prefix_array_long_long_binary_operator.borrow_args(
    2,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_long_binary_operator().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_prefix_array_long_long_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_array_long_long_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_prefix_array_object_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([Ljava/lang/Object;Ljava/util/function/BinaryOperator;)V",
  true,
)

///|
/// Cumulates, in parallel, each element of the given array in place, using the supplied function.
/// signature: <T:Ljava/lang/Object;>([TT;Ljava/util/function/BinaryOperator<TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(java.lang.Object[],%20java.util.function.BinaryOperator)>
pub fn[W : @JavaUtilFunction.IsBinaryOperator] Arrays::parallel_prefix_array_object_binary_operator(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  op : W,
) -> Unit {
  let args = m_arrays__parallel_prefix_array_object_binary_operator.borrow_args(
    2,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_binary_operator().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_prefix_array_object_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_array_object_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_prefix_array_object_int_int_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([Ljava/lang/Object;IILjava/util/function/BinaryOperator;)V",
  true,
)

///|
/// Performs `#parallelPrefix(Object[], BinaryOperator)` for the given subrange of the array.
/// signature: <T:Ljava/lang/Object;>([TT;IILjava/util/function/BinaryOperator<TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(java.lang.Object[],%20int,%20int,%20java.util.function.BinaryOperator)>
pub fn[W : @JavaUtilFunction.IsBinaryOperator] Arrays::parallel_prefix_array_object_int_int_binary_operator(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  op : W,
) -> Unit {
  let args = m_arrays__parallel_prefix_array_object_int_int_binary_operator.borrow_args(
    4,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = op.as_binary_operator().as_jobject()
  args.set_obj(3, held3)
  m_arrays__parallel_prefix_array_object_int_int_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_array_object_int_int_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__parallel_prefix_int_int_double_binary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelPrefix", b"([DIILjava/util/function/DoubleBinaryOperator;)V",
  true,
)

///|
/// Performs `#parallelPrefix(double[], DoubleBinaryOperator)` for the given subrange of the array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelPrefix(double[],%20int,%20int,%20java.util.function.DoubleBinaryOperator)>
pub fn[T : @JavaUtilFunction.IsDoubleBinaryOperator] Arrays::parallel_prefix_int_int_double_binary_operator(
  array : @JniRuntime.JDoubleArray,
  from_index : Int32,
  to_index : Int32,
  op : T,
) -> Unit {
  let args = m_arrays__parallel_prefix_int_int_double_binary_operator.borrow_args(
    4,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = op.as_double_binary_operator().as_jobject()
  args.set_obj(3, held3)
  m_arrays__parallel_prefix_int_int_double_binary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_prefix_int_int_double_binary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__parallel_set_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSetAll", b"([DLjava/util/function/IntToDoubleFunction;)V",
  true,
)

///|
/// Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSetAll(double[],%20java.util.function.IntToDoubleFunction)>
pub fn[T : @JavaUtilFunction.IsIntToDoubleFunction] Arrays::parallel_set_all(
  array : @JniRuntime.JDoubleArray,
  generator : T,
) -> Unit {
  let args = m_arrays__parallel_set_all.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_to_double_function().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_set_all.invoke_static_void(args)
  m_arrays__parallel_set_all.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_set_all_array_int_int_unary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSetAll", b"([ILjava/util/function/IntUnaryOperator;)V",
  true,
)

///|
/// Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSetAll(int[],%20java.util.function.IntUnaryOperator)>
pub fn[T : @JavaUtilFunction.IsIntUnaryOperator] Arrays::parallel_set_all_array_int_int_unary_operator(
  array : @JniRuntime.JIntArray,
  generator : T,
) -> Unit {
  let args = m_arrays__parallel_set_all_array_int_int_unary_operator.borrow_args(
    2,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_unary_operator().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_set_all_array_int_int_unary_operator.invoke_static_void(
    args,
  )
  m_arrays__parallel_set_all_array_int_int_unary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_set_all_array_long_int_to_long_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSetAll", b"([JLjava/util/function/IntToLongFunction;)V",
  true,
)

///|
/// Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSetAll(long[],%20java.util.function.IntToLongFunction)>
pub fn[T : @JavaUtilFunction.IsIntToLongFunction] Arrays::parallel_set_all_array_long_int_to_long_function(
  array : @JniRuntime.JLongArray,
  generator : T,
) -> Unit {
  let args = m_arrays__parallel_set_all_array_long_int_to_long_function.borrow_args(
    2,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_to_long_function().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_set_all_array_long_int_to_long_function.invoke_static_void(
    args,
  )
  m_arrays__parallel_set_all_array_long_int_to_long_function.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_set_all_array_object_int_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSetAll", b"([Ljava/lang/Object;Ljava/util/function/IntFunction;)V",
  true,
)

///|
/// Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
/// signature: <T:Ljava/lang/Object;>([TT;Ljava/util/function/IntFunction<+TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSetAll(java.lang.Object[],%20java.util.function.IntFunction)>
pub fn[W : @JavaUtilFunction.IsIntFunction] Arrays::parallel_set_all_array_object_int_function(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  generator : W,
) -> Unit {
  let args = m_arrays__parallel_set_all_array_object_int_function.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_function().as_jobject()
  args.set_obj(1, held1)
  m_arrays__parallel_set_all_array_object_int_function.invoke_static_void(args)
  m_arrays__parallel_set_all_array_object_int_function.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([B)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(byte[])>
pub fn Arrays::parallel_sort(a : @JniRuntime.JByteArray) -> Unit {
  m_arrays__parallel_sort.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([C)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(char[])>
pub fn Arrays::parallel_sort_array_char(a : @JniRuntime.JCharArray) -> Unit {
  m_arrays__parallel_sort_array_char.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([CII)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(char[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_char_int_int(
  a : @JniRuntime.JCharArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_char_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_char_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_array_comparable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([Ljava/lang/Comparable;)V", true,
)

///|
/// Sorts the specified array of objects into ascending order, according to the `Comparable natural ordering` of its elements.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>([TT;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(java.lang.Comparable[])>
pub fn Arrays::parallel_sort_array_comparable(
  a : @JniRuntime.JObjectArray[@JavaLang.Comparable[@JniRuntime.JObject]],
) -> Unit {
  m_arrays__parallel_sort_array_comparable.invoke_static_void_obj(
    a.as_jobject(),
  )
}

///|
let m_arrays__parallel_sort_array_comparable_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([Ljava/lang/Comparable;II)V", true,
)

///|
/// Sorts the specified range of the specified array of objects into ascending order, according to the `Comparable natural ordering` of its elements.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>([TT;II)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(java.lang.Comparable[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_comparable_int_int(
  a : @JniRuntime.JObjectArray[@JavaLang.Comparable[@JniRuntime.JObject]],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_comparable_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_comparable_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_comparable_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([D)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(double[])>
pub fn Arrays::parallel_sort_array_double(a : @JniRuntime.JDoubleArray) -> Unit {
  m_arrays__parallel_sort_array_double.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([DII)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(double[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_double_int_int(
  a : @JniRuntime.JDoubleArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_double_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_double_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([F)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(float[])>
pub fn Arrays::parallel_sort_array_float(a : @JniRuntime.JFloatArray) -> Unit {
  m_arrays__parallel_sort_array_float.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([FII)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(float[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_float_int_int(
  a : @JniRuntime.JFloatArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_float_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_float_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([I)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(int[])>
pub fn Arrays::parallel_sort_array_int(a : @JniRuntime.JIntArray) -> Unit {
  m_arrays__parallel_sort_array_int.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([III)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(int[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_int_int_int(
  a : @JniRuntime.JIntArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_int_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_int_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([J)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(long[])>
pub fn Arrays::parallel_sort_array_long(a : @JniRuntime.JLongArray) -> Unit {
  m_arrays__parallel_sort_array_long.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([JII)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(long[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_long_int_int(
  a : @JniRuntime.JLongArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_long_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_long_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_array_object_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([Ljava/lang/Object;Ljava/util/Comparator;)V",
  true,
)

///|
/// Sorts the specified array of objects according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>([TT;Ljava/util/Comparator<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(java.lang.Object[],%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::parallel_sort_array_object_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  cmp : W?,
) -> Unit {
  let args = m_arrays__parallel_sort_array_object_comparator.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = match cmp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(1, held1)
  m_arrays__parallel_sort_array_object_comparator.invoke_static_void(args)
  m_arrays__parallel_sort_array_object_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__parallel_sort_array_object_int_int_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([Ljava/lang/Object;IILjava/util/Comparator;)V",
  true,
)

///|
/// Sorts the specified range of the specified array of objects according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>([TT;IILjava/util/Comparator<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(java.lang.Object[],%20int,%20int,%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::parallel_sort_array_object_int_int_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  cmp : W?,
) -> Unit {
  let args = m_arrays__parallel_sort_array_object_int_int_comparator.borrow_args(
    4,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = match cmp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(3, held3)
  m_arrays__parallel_sort_array_object_int_int_comparator.invoke_static_void(
    args,
  )
  m_arrays__parallel_sort_array_object_int_int_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__parallel_sort_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([S)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(short[])>
pub fn Arrays::parallel_sort_array_short(a : @JniRuntime.JShortArray) -> Unit {
  m_arrays__parallel_sort_array_short.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__parallel_sort_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([SII)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(short[],%20int,%20int)>
pub fn Arrays::parallel_sort_array_short_int_int(
  a : @JniRuntime.JShortArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_array_short_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_array_short_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__parallel_sort_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"parallelSort", b"([BII)V", true,
)

///|
/// Sorts the specified range of the array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#parallelSort(byte[],%20int,%20int)>
pub fn Arrays::parallel_sort_int_int(
  a : @JniRuntime.JByteArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__parallel_sort_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__parallel_sort_int_int.invoke_static_void(args)
  m_arrays__parallel_sort_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__set_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"setAll", b"([DLjava/util/function/IntToDoubleFunction;)V",
  true,
)

///|
/// Set all elements of the specified array, using the provided generator function to compute each element.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#setAll(double[],%20java.util.function.IntToDoubleFunction)>
pub fn[T : @JavaUtilFunction.IsIntToDoubleFunction] Arrays::set_all(
  array : @JniRuntime.JDoubleArray,
  generator : T,
) -> Unit {
  let args = m_arrays__set_all.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_to_double_function().as_jobject()
  args.set_obj(1, held1)
  m_arrays__set_all.invoke_static_void(args)
  m_arrays__set_all.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__set_all_array_int_int_unary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"setAll", b"([ILjava/util/function/IntUnaryOperator;)V",
  true,
)

///|
/// Set all elements of the specified array, using the provided generator function to compute each element.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#setAll(int[],%20java.util.function.IntUnaryOperator)>
pub fn[T : @JavaUtilFunction.IsIntUnaryOperator] Arrays::set_all_array_int_int_unary_operator(
  array : @JniRuntime.JIntArray,
  generator : T,
) -> Unit {
  let args = m_arrays__set_all_array_int_int_unary_operator.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_unary_operator().as_jobject()
  args.set_obj(1, held1)
  m_arrays__set_all_array_int_int_unary_operator.invoke_static_void(args)
  m_arrays__set_all_array_int_int_unary_operator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__set_all_array_long_int_to_long_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"setAll", b"([JLjava/util/function/IntToLongFunction;)V",
  true,
)

///|
/// Set all elements of the specified array, using the provided generator function to compute each element.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#setAll(long[],%20java.util.function.IntToLongFunction)>
pub fn[T : @JavaUtilFunction.IsIntToLongFunction] Arrays::set_all_array_long_int_to_long_function(
  array : @JniRuntime.JLongArray,
  generator : T,
) -> Unit {
  let args = m_arrays__set_all_array_long_int_to_long_function.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_to_long_function().as_jobject()
  args.set_obj(1, held1)
  m_arrays__set_all_array_long_int_to_long_function.invoke_static_void(args)
  m_arrays__set_all_array_long_int_to_long_function.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__set_all_array_object_int_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"setAll", b"([Ljava/lang/Object;Ljava/util/function/IntFunction;)V",
  true,
)

///|
/// Set all elements of the specified array, using the provided generator function to compute each element.
/// signature: <T:Ljava/lang/Object;>([TT;Ljava/util/function/IntFunction<+TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#setAll(java.lang.Object[],%20java.util.function.IntFunction)>
pub fn[W : @JavaUtilFunction.IsIntFunction] Arrays::set_all_array_object_int_function(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  generator : W,
) -> Unit {
  let args = m_arrays__set_all_array_object_int_function.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  let held1 = generator.as_int_function().as_jobject()
  args.set_obj(1, held1)
  m_arrays__set_all_array_object_int_function.invoke_static_void(args)
  m_arrays__set_all_array_object_int_function.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([B)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(byte[])>
pub fn Arrays::sort(a : @JniRuntime.JByteArray) -> Unit {
  m_arrays__sort.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([C)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(char[])>
pub fn Arrays::sort_array_char(a : @JniRuntime.JCharArray) -> Unit {
  m_arrays__sort_array_char.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([CII)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(char[],%20int,%20int)>
pub fn Arrays::sort_array_char_int_int(
  a : @JniRuntime.JCharArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_char_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_char_int_int.invoke_static_void(args)
  m_arrays__sort_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([D)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(double[])>
pub fn Arrays::sort_array_double(a : @JniRuntime.JDoubleArray) -> Unit {
  m_arrays__sort_array_double.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([DII)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(double[],%20int,%20int)>
pub fn Arrays::sort_array_double_int_int(
  a : @JniRuntime.JDoubleArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_double_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_double_int_int.invoke_static_void(args)
  m_arrays__sort_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([F)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(float[])>
pub fn Arrays::sort_array_float(a : @JniRuntime.JFloatArray) -> Unit {
  m_arrays__sort_array_float.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([FII)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(float[],%20int,%20int)>
pub fn Arrays::sort_array_float_int_int(
  a : @JniRuntime.JFloatArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_float_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_float_int_int.invoke_static_void(args)
  m_arrays__sort_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([I)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(int[])>
pub fn Arrays::sort_array_int(a : @JniRuntime.JIntArray) -> Unit {
  m_arrays__sort_array_int.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([III)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(int[],%20int,%20int)>
pub fn Arrays::sort_array_int_int_int(
  a : @JniRuntime.JIntArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_int_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_int_int_int.invoke_static_void(args)
  m_arrays__sort_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([J)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(long[])>
pub fn Arrays::sort_array_long(a : @JniRuntime.JLongArray) -> Unit {
  m_arrays__sort_array_long.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([JII)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(long[],%20int,%20int)>
pub fn Arrays::sort_array_long_int_int(
  a : @JniRuntime.JLongArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_long_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_long_int_int.invoke_static_void(args)
  m_arrays__sort_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([Ljava/lang/Object;)V", true,
)

///|
/// Sorts the specified array of objects into ascending order, according to the `Comparable natural ordering` of its elements.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(java.lang.Object[])>
pub fn Arrays::sort_array_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_arrays__sort_array_object.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_object_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([Ljava/lang/Object;Ljava/util/Comparator;)V",
  true,
)

///|
/// Sorts the specified array of objects according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>([TT;Ljava/util/Comparator<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(java.lang.Object[],%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::sort_array_object_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  c : W?,
) -> Unit {
  let args = m_arrays__sort_array_object_comparator.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(1, held1)
  m_arrays__sort_array_object_comparator.invoke_static_void(args)
  m_arrays__sort_array_object_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrays__sort_array_object_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([Ljava/lang/Object;II)V", true,
)

///|
/// Sorts the specified range of the specified array of objects into ascending order, according to the `Comparable natural ordering` of its elements.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(java.lang.Object[],%20int,%20int)>
pub fn Arrays::sort_array_object_int_int(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_object_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_object_int_int.invoke_static_void(args)
  m_arrays__sort_array_object_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_array_object_int_int_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([Ljava/lang/Object;IILjava/util/Comparator;)V",
  true,
)

///|
/// Sorts the specified range of the specified array of objects according to the order induced by the specified comparator.
/// signature: <T:Ljava/lang/Object;>([TT;IILjava/util/Comparator<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(java.lang.Object[],%20int,%20int,%20java.util.Comparator)>
pub fn[W : IsComparator] Arrays::sort_array_object_int_int_comparator(
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  c : W?,
) -> Unit {
  let args = m_arrays__sort_array_object_int_int_comparator.borrow_args(4)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let held3 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_comparator().as_jobject()
  }
  args.set_obj(3, held3)
  m_arrays__sort_array_object_int_int_comparator.invoke_static_void(args)
  m_arrays__sort_array_object_int_int_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_arrays__sort_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([S)V", true,
)

///|
/// Sorts the specified array into ascending numerical order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(short[])>
pub fn Arrays::sort_array_short(a : @JniRuntime.JShortArray) -> Unit {
  m_arrays__sort_array_short.invoke_static_void_obj(a.as_jobject())
}

///|
let m_arrays__sort_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([SII)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(short[],%20int,%20int)>
pub fn Arrays::sort_array_short_int_int(
  a : @JniRuntime.JShortArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_array_short_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_array_short_int_int.invoke_static_void(args)
  m_arrays__sort_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__sort_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"sort", b"([BII)V", true,
)

///|
/// Sorts the specified range of the array into ascending order.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#sort(byte[],%20int,%20int)>
pub fn Arrays::sort_int_int(
  a : @JniRuntime.JByteArray,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  let args = m_arrays__sort_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  m_arrays__sort_int_int.invoke_static_void(args)
  m_arrays__sort_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_arrays__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([D)Ljava/util/Spliterator$OfDouble;", true,
)

///|
/// Returns a `Spliterator.OfDouble` covering all of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(double[])>
pub fn Arrays::spliterator(
  array : @JniRuntime.JDoubleArray,
) -> Spliterator_OfDouble {
  let value = m_arrays__spliterator.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator_OfDouble::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator_OfDouble::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([I)Ljava/util/Spliterator$OfInt;", true,
)

///|
/// Returns a `Spliterator.OfInt` covering all of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(int[])>
pub fn Arrays::spliterator_array_int(
  array : @JniRuntime.JIntArray,
) -> Spliterator_OfInt {
  let value = m_arrays__spliterator_array_int.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator_OfInt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator_OfInt::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([III)Ljava/util/Spliterator$OfInt;", true,
)

///|
/// Returns a `Spliterator.OfInt` covering the specified range of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(int[],%20int,%20int)>
pub fn Arrays::spliterator_array_int_int_int(
  array : @JniRuntime.JIntArray,
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> Spliterator_OfInt {
  let args = m_arrays__spliterator_array_int_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__spliterator_array_int_int_int.invoke_static_obj(args)
  m_arrays__spliterator_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator_OfInt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator_OfInt::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([J)Ljava/util/Spliterator$OfLong;", true,
)

///|
/// Returns a `Spliterator.OfLong` covering all of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(long[])>
pub fn Arrays::spliterator_array_long(
  array : @JniRuntime.JLongArray,
) -> Spliterator_OfLong {
  let value = m_arrays__spliterator_array_long.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator_OfLong::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator_OfLong::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([JII)Ljava/util/Spliterator$OfLong;", true,
)

///|
/// Returns a `Spliterator.OfLong` covering the specified range of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(long[],%20int,%20int)>
pub fn Arrays::spliterator_array_long_int_int(
  array : @JniRuntime.JLongArray,
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> Spliterator_OfLong {
  let args = m_arrays__spliterator_array_long_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__spliterator_array_long_int_int.invoke_static_obj(args)
  m_arrays__spliterator_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator_OfLong::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator_OfLong::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([Ljava/lang/Object;)Ljava/util/Spliterator;",
  true,
)

///|
/// Returns a `Spliterator` covering all of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(java.lang.Object[])>
pub fn Arrays::spliterator_array_object(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Spliterator[@JniRuntime.JObject] {
  let value = m_arrays__spliterator_array_object.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_array_object_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([Ljava/lang/Object;II)Ljava/util/Spliterator;",
  true,
)

///|
/// Returns a `Spliterator` covering the specified range of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;II)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(java.lang.Object[],%20int,%20int)>
pub fn Arrays::spliterator_array_object_int_int(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> Spliterator[@JniRuntime.JObject] {
  let args = m_arrays__spliterator_array_object_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__spliterator_array_object_int_int.invoke_static_obj(args)
  m_arrays__spliterator_array_object_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_arrays__spliterator_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"spliterator", b"([DII)Ljava/util/Spliterator$OfDouble;",
  true,
)

///|
/// Returns a `Spliterator.OfDouble` covering the specified range of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#spliterator(double[],%20int,%20int)>
pub fn Arrays::spliterator_int_int(
  array : @JniRuntime.JDoubleArray,
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> Spliterator_OfDouble {
  let args = m_arrays__spliterator_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__spliterator_int_int.invoke_static_obj(args)
  m_arrays__spliterator_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator_OfDouble::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator_OfDouble::from_jobject(obj)
  }
}

///|
let m_arrays__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([D)Ljava/util/stream/DoubleStream;", true,
)

///|
/// Returns a sequential `DoubleStream` with the specified array as its source.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(double[])>
pub fn Arrays::stream(
  array : @JniRuntime.JDoubleArray,
) -> @JavaUtilStream.DoubleStream {
  let value = m_arrays__stream.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.DoubleStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.DoubleStream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([I)Ljava/util/stream/IntStream;", true,
)

///|
/// Returns a sequential `IntStream` with the specified array as its source.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(int[])>
pub fn Arrays::stream_array_int(
  array : @JniRuntime.JIntArray,
) -> @JavaUtilStream.IntStream {
  let value = m_arrays__stream_array_int.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([III)Ljava/util/stream/IntStream;", true,
)

///|
/// Returns a sequential `IntStream` with the specified range of the specified array as its source.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(int[],%20int,%20int)>
pub fn Arrays::stream_array_int_int_int(
  array : @JniRuntime.JIntArray,
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> @JavaUtilStream.IntStream {
  let args = m_arrays__stream_array_int_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__stream_array_int_int_int.invoke_static_obj(args)
  m_arrays__stream_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([J)Ljava/util/stream/LongStream;", true,
)

///|
/// Returns a sequential `LongStream` with the specified array as its source.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(long[])>
pub fn Arrays::stream_array_long(
  array : @JniRuntime.JLongArray,
) -> @JavaUtilStream.LongStream {
  let value = m_arrays__stream_array_long.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.LongStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.LongStream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([JII)Ljava/util/stream/LongStream;", true,
)

///|
/// Returns a sequential `LongStream` with the specified range of the specified array as its source.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(long[],%20int,%20int)>
pub fn Arrays::stream_array_long_int_int(
  array : @JniRuntime.JLongArray,
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> @JavaUtilStream.LongStream {
  let args = m_arrays__stream_array_long_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__stream_array_long_int_int.invoke_static_obj(args)
  m_arrays__stream_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.LongStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.LongStream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([Ljava/lang/Object;)Ljava/util/stream/Stream;",
  true,
)

///|
/// Returns a sequential `Stream` with the specified array as its source.
/// signature: <T:Ljava/lang/Object;>([TT;)Ljava/util/stream/Stream<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(java.lang.Object[])>
pub fn Arrays::stream_array_object(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JavaUtilStream.Stream[@JniRuntime.JObject] {
  let value = m_arrays__stream_array_object.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.Stream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.Stream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_array_object_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([Ljava/lang/Object;II)Ljava/util/stream/Stream;",
  true,
)

///|
/// Returns a sequential `Stream` with the specified range of the specified array as its source.
/// signature: <T:Ljava/lang/Object;>([TT;II)Ljava/util/stream/Stream<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(java.lang.Object[],%20int,%20int)>
pub fn Arrays::stream_array_object_int_int(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> @JavaUtilStream.Stream[@JniRuntime.JObject] {
  let args = m_arrays__stream_array_object_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__stream_array_object_int_int.invoke_static_obj(args)
  m_arrays__stream_array_object_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.Stream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.Stream::from_jobject(obj)
  }
}

///|
let m_arrays__stream_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"stream", b"([DII)Ljava/util/stream/DoubleStream;", true,
)

///|
/// Returns a sequential `DoubleStream` with the specified range of the specified array as its source.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#stream(double[],%20int,%20int)>
pub fn Arrays::stream_int_int(
  array : @JniRuntime.JDoubleArray,
  start_inclusive : Int32,
  end_exclusive : Int32,
) -> @JavaUtilStream.DoubleStream {
  let args = m_arrays__stream_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_inclusive)
  args.set_i32(2, end_exclusive)
  let value = m_arrays__stream_int_int.invoke_static_obj(args)
  m_arrays__stream_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.DoubleStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.DoubleStream::from_jobject(obj)
  }
}

///|
let m_arrays__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([B)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(byte[])>
pub fn Arrays::to_string_(a : @JniRuntime.JByteArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([Z)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(boolean[])>
pub fn Arrays::to_string_array_bool(a : @JniRuntime.JBooleanArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_bool.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([C)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(char[])>
pub fn Arrays::to_string_array_char(a : @JniRuntime.JCharArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_char.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([D)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(double[])>
pub fn Arrays::to_string_array_double(a : @JniRuntime.JDoubleArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_double.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([F)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(float[])>
pub fn Arrays::to_string_array_float(a : @JniRuntime.JFloatArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_float.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([I)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(int[])>
pub fn Arrays::to_string_array_int(a : @JniRuntime.JIntArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_int.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([J)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(long[])>
pub fn Arrays::to_string_array_long(a : @JniRuntime.JLongArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_long.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([Ljava/lang/Object;)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(java.lang.Object[])>
pub fn Arrays::to_string_array_object(
  a : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_object.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_arrays__to_string_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Arrays", b"toString", b"([S)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the contents of the specified array.
/// Docs: <https://developer.android.com/reference/java/util/Arrays#toString(short[])>
pub fn Arrays::to_string_array_short(a : @JniRuntime.JShortArray?) -> String {
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_arrays__to_string_array_short.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Arrays::cast(obj : T) -> Arrays? {
  @JniRuntime.cast(obj.as_jobject())
}
