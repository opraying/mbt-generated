///|
/// This class consists of `static` utility methods for operating on objects, or checking certain conditions before operation.
/// Docs: <https://developer.android.com/reference/java/util/Objects>
/// java: java.util.Objects
pub struct Objects(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Objects with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Objects with fn from_jobject(obj) {
  Objects(obj)
}

///|
pub impl @JniRuntime.JavaObject for Objects with fn static_class_name() {
  Some(b"java/util/Objects")
}

///|
pub impl Eq for Objects with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Objects with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Objects with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Objects with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Objects with Eq::{equal, not_equal}

///|
pub extend Objects with Hash::{hash_combine, hash}

///|
pub extend Objects with Show::{output, to_string}

///|
pub impl @debug.Debug for Objects with fn to_repr(self) {
  @debug.Repr::opaque_("Objects", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Objects with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjects {
  fn as_objects(Self) -> Objects
}

///|
pub impl IsObjects for Objects with fn as_objects(self) {
  self
}

///|
pub extend Objects with IsObjects::{as_objects}

///|
pub impl @JavaLang.IsObject for Objects with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Objects with @JavaLang.IsObject::{as_object}

///|
let m_objects__check_from_index_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"checkFromIndexSize", b"(III)I", true,
)

///|
/// Checks if the sub-range from `fromIndex` (inclusive) to `fromIndex + size` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#checkFromIndexSize(int,%20int,%20int)>
pub fn Objects::check_from_index_size(
  from_index : Int32,
  size : Int32,
  length : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_objects__check_from_index_size.borrow_args(3)
  args.set_i32(0, from_index)
  args.set_i32(1, size)
  args.set_i32(2, length)
  let value = m_objects__check_from_index_size.invoke_static_i32(args)
  m_objects__check_from_index_size.release_args()
  value
}

///|
pub fn Objects::check_from_index_size_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_objects__check_from_index_size_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"checkFromIndexSize", b"(JJJ)J", true,
)

///|
/// Checks if the sub-range from `fromIndex` (inclusive) to `fromIndex + size` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#checkFromIndexSize(long,%20long,%20long)>
pub fn Objects::check_from_index_size_long_long_long(
  from_index : Int64,
  size : Int64,
  length : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_objects__check_from_index_size_long_long_long.borrow_args(3)
  args.set_i64(0, from_index)
  args.set_i64(1, size)
  args.set_i64(2, length)
  let value = m_objects__check_from_index_size_long_long_long.invoke_static_i64(
    args,
  )
  m_objects__check_from_index_size_long_long_long.release_args()
  value
}

///|
pub fn Objects::check_from_index_size_long_long_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_objects__check_from_to_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"checkFromToIndex", b"(III)I", true,
)

///|
/// Checks if the sub-range from `fromIndex` (inclusive) to `toIndex` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#checkFromToIndex(int,%20int,%20int)>
pub fn Objects::check_from_to_index(
  from_index : Int32,
  to_index : Int32,
  length : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_objects__check_from_to_index.borrow_args(3)
  args.set_i32(0, from_index)
  args.set_i32(1, to_index)
  args.set_i32(2, length)
  let value = m_objects__check_from_to_index.invoke_static_i32(args)
  m_objects__check_from_to_index.release_args()
  value
}

///|
pub fn Objects::check_from_to_index_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_objects__check_from_to_index_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"checkFromToIndex", b"(JJJ)J", true,
)

///|
/// Checks if the sub-range from `fromIndex` (inclusive) to `toIndex` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#checkFromToIndex(long,%20long,%20long)>
pub fn Objects::check_from_to_index_long_long_long(
  from_index : Int64,
  to_index : Int64,
  length : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_objects__check_from_to_index_long_long_long.borrow_args(3)
  args.set_i64(0, from_index)
  args.set_i64(1, to_index)
  args.set_i64(2, length)
  let value = m_objects__check_from_to_index_long_long_long.invoke_static_i64(
    args,
  )
  m_objects__check_from_to_index_long_long_long.release_args()
  value
}

///|
pub fn Objects::check_from_to_index_long_long_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_objects__check_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"checkIndex", b"(II)I", true,
)

///|
/// Checks if the `index` is within the bounds of the range from `0` (inclusive) to `length` (exclusive).
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#checkIndex(int,%20int)>
pub fn Objects::check_index(
  index : Int32,
  length : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_objects__check_index.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, length)
  let value = m_objects__check_index.invoke_static_i32(args)
  m_objects__check_index.release_args()
  value
}

///|
pub fn Objects::check_index_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_objects__check_index_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"checkIndex", b"(JJ)J", true,
)

///|
/// Checks if the `index` is within the bounds of the range from `0` (inclusive) to `length` (exclusive).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#checkIndex(long,%20long)>
pub fn Objects::check_index_long_long(
  index : Int64,
  length : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_objects__check_index_long_long.borrow_args(2)
  args.set_i64(0, index)
  args.set_i64(1, length)
  let value = m_objects__check_index_long_long.invoke_static_i64(args)
  m_objects__check_index_long_long.release_args()
  value
}

///|
pub fn Objects::check_index_long_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_objects__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"compare", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)I",
  true,
)

///|
/// Returns 0 if the arguments are identical and c.compare(a, b)} otherwise.
/// signature: <T:Ljava/lang/Object;>(TT;TT;Ljava/util/Comparator<-TT;>;)I
/// Docs: <https://developer.android.com/reference/java/util/Objects#compare(java.lang.Object,%20java.lang.Object,%20java.util.Comparator)>
pub fn[T : @JniRuntime.JavaObject, W : IsComparator] Objects::compare(
  a : T,
  b : T,
  c : W,
) -> Int32 {
  let args = m_objects__compare.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let held2 = c.as_comparator().as_jobject()
  args.set_obj(2, held2)
  let value = m_objects__compare.invoke_static_i32(args)
  m_objects__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_objects__deep_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"deepEquals", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  true,
)

///|
/// Returns `true` if the arguments are deeply equal to each other and `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/util/Objects#deepEquals(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Objects::deep_equals(
  a : T0?,
  b : T1?,
) -> Bool {
  let args = m_objects__deep_equals.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_objects__deep_equals.invoke_static_bool(args)
  m_objects__deep_equals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_objects__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"equals", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", true,
)

///|
/// Returns `true` if the arguments are equal to each other and `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/util/Objects#equals(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Objects::equals(
  a : T0?,
  b : T1?,
) -> Bool {
  let args = m_objects__equals.borrow_args(2)
  let held0 = match a {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match b {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_objects__equals.invoke_static_bool(args)
  m_objects__equals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_objects__hash_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"hash", b"([Ljava/lang/Object;)I", true,
)

///|
/// Generates a hash code for a sequence of input values.
/// Docs: <https://developer.android.com/reference/java/util/Objects#hash(java.lang.Object[])>
pub fn Objects::hash_(
  values : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> Int32 {
  let held0 = match values {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_objects__hash_.invoke_static_i32_obj(held0)
  value
}

///|
let m_objects__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"hashCode", b"(Ljava/lang/Object;)I", true,
)

///|
/// Returns the hash code of a non-`null` argument and 0 for a `null` argument.
/// Docs: <https://developer.android.com/reference/java/util/Objects#hashCode(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Objects::hash_code(o : T?) -> Int32 {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_objects__hash_code.invoke_static_i32_obj(held0)
  value
}

///|
let m_objects__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"isNull", b"(Ljava/lang/Object;)Z", true,
)

///|
/// Returns `true` if the provided reference is `null` otherwise returns `false`.
/// Docs: <https://developer.android.com/reference/java/util/Objects#isNull(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Objects::is_null(obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_objects__is_null.invoke_static_bool_obj(held0)
  value
}

///|
let m_objects__non_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"nonNull", b"(Ljava/lang/Object;)Z", true,
)

///|
/// Returns `true` if the provided reference is non-`null` otherwise returns `false`.
/// Docs: <https://developer.android.com/reference/java/util/Objects#nonNull(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Objects::non_null(obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_objects__non_null.invoke_static_bool_obj(held0)
  value
}

///|
let m_objects__require_non_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"requireNonNull", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  true,
)

///|
/// Checks that the specified object reference is not `null`.
/// signature: <T:Ljava/lang/Object;>(TT;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Objects#requireNonNull(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Objects::require_non_null(obj : T?) -> T {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_objects__require_non_null.invoke_static_obj_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_objects__require_non_null_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"requireNonNullElse", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  true,
)

///|
/// Returns the first argument if it is non-`null` and otherwise returns the non-`null` second argument.
/// signature: <T:Ljava/lang/Object;>(TT;TT;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#requireNonNullElse(java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Objects::require_non_null_else(
  obj : T?,
  default_obj : T,
) -> T raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_objects__require_non_null_else.borrow_args(2)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = default_obj.as_jobject()
  args.set_obj(1, held1)
  let value = m_objects__require_non_null_else.invoke_static_obj(args)
  m_objects__require_non_null_else.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
pub fn Objects::require_non_null_else_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_objects__require_non_null_else_get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"requireNonNullElseGet", b"(Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;",
  true,
)

///|
/// Returns the first argument if it is non-`null` and otherwise returns the non-`null` value of `supplier.get()`.
/// signature: <T:Ljava/lang/Object;>(TT;Ljava/util/function/Supplier<+TT;>;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Objects#requireNonNullElseGet(java.lang.Object,%20java.util.function.Supplier)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtilFunction.IsSupplier] Objects::require_non_null_else_get(
  obj : T?,
  supplier : W,
) -> T raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_objects__require_non_null_else_get.borrow_args(2)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = supplier.as_supplier().as_jobject()
  args.set_obj(1, held1)
  let value = m_objects__require_non_null_else_get.invoke_static_obj(args)
  m_objects__require_non_null_else_get.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
pub fn Objects::require_non_null_else_get_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_objects__require_non_null_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"requireNonNull", b"(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;",
  true,
)

///|
/// Checks that the specified object reference is not `null` and throws a customized `NullPointerException` if it is.
/// signature: <T:Ljava/lang/Object;>(TT;Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Objects#requireNonNull(java.lang.Object,%20java.lang.String)>
pub fn[T : @JniRuntime.JavaObject] Objects::require_non_null_string(
  obj : T?,
  message : String,
) -> T {
  let args = m_objects__require_non_null_string.borrow_args(2)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, message)
  let value = m_objects__require_non_null_string.invoke_static_obj(args)
  args.drop_locals()
  m_objects__require_non_null_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_objects__require_non_null_supplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"requireNonNull", b"(Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;",
  true,
)

///|
/// Checks that the specified object reference is not `null` and throws a customized `NullPointerException` if it is.
/// signature: <T:Ljava/lang/Object;>(TT;Ljava/util/function/Supplier<Ljava/lang/String;>;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Objects#requireNonNull(java.lang.Object,%20java.util.function.Supplier)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtilFunction.IsSupplier] Objects::require_non_null_supplier(
  obj : T?,
  message_supplier : W,
) -> T {
  let args = m_objects__require_non_null_supplier.borrow_args(2)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = message_supplier.as_supplier().as_jobject()
  args.set_obj(1, held1)
  let value = m_objects__require_non_null_supplier.invoke_static_obj(args)
  m_objects__require_non_null_supplier.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_objects__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"toString", b"(Ljava/lang/Object;)Ljava/lang/String;", true,
)

///|
/// Returns the result of calling `toString` for a non- null} argument and `"null"` for a `null` argument.
/// Docs: <https://developer.android.com/reference/java/util/Objects#toString(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Objects::to_string_(o : T?) -> String {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_objects__to_string_.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_objects__to_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Objects", b"toString", b"(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Returns the result of calling `toString` on the first argument if the first argument is not `null` and returns the second argument otherwise.
/// Docs: <https://developer.android.com/reference/java/util/Objects#toString(java.lang.Object,%20java.lang.String)>
pub fn[T : @JavaLang.IsObject] Objects::to_string_string(
  o : T?,
  null_default : String,
) -> String {
  let args = m_objects__to_string_string.borrow_args(2)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, null_default)
  let value = m_objects__to_string_string.invoke_static_string(args)
  args.drop_locals()
  m_objects__to_string_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Objects::cast(obj : T) -> Objects? {
  @JniRuntime.cast(obj.as_jobject())
}
