///|
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Landroid/icu/text/CollationKey;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey>
/// java: android.icu.text.CollationKey
pub struct CollationKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollationKey with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollationKey with fn from_jobject(obj) {
  CollationKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollationKey with fn static_class_name() {
  Some(b"android/icu/text/CollationKey")
}

///|
pub impl Eq for CollationKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CollationKey with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollationKey with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollationKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollationKey with Eq::{equal, not_equal}

///|
pub extend CollationKey with Hash::{hash_combine, hash}

///|
pub extend CollationKey with Show::{output, to_string}

///|
pub impl @debug.Debug for CollationKey with fn to_repr(self) {
  @debug.Repr::opaque_("CollationKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CollationKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollationKey {
  fn as_collation_key(Self) -> CollationKey
}

///|
pub impl IsCollationKey for CollationKey with fn as_collation_key(self) {
  self
}

///|
pub extend CollationKey with IsCollationKey::{as_collation_key}

///|
pub impl @JavaLang.IsComparable for CollationKey with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend CollationKey with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for CollationKey with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollationKey with @JavaLang.IsObject::{as_object}

///|
let m_collation_key__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"compareTo", b"(Landroid/icu/text/CollationKey;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#compareTo(android.icu.text.CollationKey)>
pub fn[T : IsCollationKey] CollationKey::compare_to(
  self : CollationKey,
  target : T,
) -> Int32 {
  let value = m_collation_key__compare_to.invoke_i32_obj(
    self.0,
    target.as_collation_key().as_jobject(),
  )
  value
}

///|
let m_collation_key__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"equals", b"(Landroid/icu/text/CollationKey;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#equals(android.icu.text.CollationKey)>
pub fn[T : IsCollationKey] CollationKey::equals(
  self : CollationKey,
  target : T,
) -> Bool {
  let value = m_collation_key__equals.invoke_bool_obj(
    self.0,
    target.as_collation_key().as_jobject(),
  )
  value
}

///|
let m_collation_key__equals_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CollationKey::equals_object(
  self : CollationKey,
  target : T,
) -> Bool {
  let value = m_collation_key__equals_object.invoke_bool_obj(
    self.0,
    target.as_object().as_jobject(),
  )
  value
}

///|
let m_collation_key__get_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"getBound", b"(II)Landroid/icu/text/CollationKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#getBound(int,%20int)>
pub fn CollationKey::get_bound(
  self : CollationKey,
  bound_type : Int32,
  no_of_levels : Int32,
) -> CollationKey? {
  let value = m_collation_key__get_bound.invoke_obj_i32_i32(
    self.0,
    bound_type,
    no_of_levels,
  )
  match value {
    None => None
    Some(obj) => Some(CollationKey::from_jobject(obj))
  }
}

///|
let m_collation_key__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#hashCode()>
pub fn CollationKey::hash_code(self : CollationKey) -> Int32 {
  let value = m_collation_key__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_collation_key__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"merge", b"(Landroid/icu/text/CollationKey;)Landroid/icu/text/CollationKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#merge(android.icu.text.CollationKey)>
pub fn[T : IsCollationKey] CollationKey::merge(
  self : CollationKey,
  source : T,
) -> CollationKey? {
  let value = m_collation_key__merge.invoke_obj_obj(
    self.0,
    source.as_collation_key().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CollationKey::from_jobject(obj))
  }
}

///|
let m_collation_key__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"<init>", b"(Ljava/lang/String;[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#CollationKey(java.lang.String,%20byte[])>
pub fn CollationKey::new(
  source : String,
  key : @JniRuntime.JByteArray,
) -> CollationKey {
  let args = m_collation_key__new.borrow_args(2)
  args.set_string(0, source)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let made = m_collation_key__new.invoke_new(args)
  args.drop_locals()
  m_collation_key__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CollationKey::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollationKey::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_collation_key__source_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"getSourceString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#getSourceString()>
pub fn CollationKey::source_string(self : CollationKey) -> String? {
  let value = m_collation_key__source_string.invoke_string_0(self.0)
  value
}

///|
let m_collation_key__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationKey", b"toByteArray", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey#toByteArray()>
pub fn CollationKey::to_byte_array(
  self : CollationKey,
) -> @JniRuntime.JByteArray? {
  let value = m_collation_key__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CollationKey::cast(obj : T) -> CollationKey? {
  @JniRuntime.cast(obj.as_jobject())
}
