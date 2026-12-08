///|
/// Immutable class for describing the range of two numeric values.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/util/Range>
/// java: android.util.Range
pub struct Range[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Range[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Range[T] with fn from_jobject(obj) {
  Range(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Range[T] with fn static_class_name() {
  Some(b"android/util/Range")
}

///|
pub impl[T] Eq for Range[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Range[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Range[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Range with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Range with Eq::{equal, not_equal}

///|
pub extend Range with Hash::{hash_combine, hash}

///|
pub extend Range with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Range[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Range", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Range with @debug.Debug::{to_repr}

///|
pub(open) trait IsRange {
  fn as_range(Self) -> Range[@JniRuntime.JObject]
}

///|
pub impl[T] IsRange for Range[T] with fn as_range(self) {
  Range::from_jobject(self.0)
}

///|
pub extend Range with IsRange::{as_range}

///|
pub impl[T] @JavaLang.IsObject for Range[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Range with @JavaLang.IsObject::{as_object}

///|
let m_range__clamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"clamp", b"(Ljava/lang/Comparable;)Ljava/lang/Comparable;",
  false,
)

///|
/// Clamps `value` to this range.
/// signature: (TT;)TT;
/// Docs: <https://developer.android.com/reference/android/util/Range#clamp(java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::clamp(
  self : Range[T],
  value : T,
) -> T? {
  let value = m_range__clamp.invoke_obj_obj(self.0, value.as_jobject())
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_range__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"contains", b"(Landroid/util/Range;)Z", false,
)

///|
/// Checks if another `range` is within the bounds of this range.
/// signature: (Landroid/util/Range<TT;>;)Z
/// Docs: <https://developer.android.com/reference/android/util/Range#contains(android.util.Range)>
pub fn[T, W : IsRange] Range::contains(self : Range[T], range : W) -> Bool {
  let value = m_range__contains.invoke_bool_obj(
    self.0,
    range.as_range().as_jobject(),
  )
  value
}

///|
let m_range__contains_comparable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"contains", b"(Ljava/lang/Comparable;)Z", false,
)

///|
/// Checks if the `value` is within the bounds of this range.
/// signature: (TT;)Z
/// Docs: <https://developer.android.com/reference/android/util/Range#contains(java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::contains_comparable(
  self : Range[T],
  value : T,
) -> Bool {
  let value = m_range__contains_comparable.invoke_bool_obj(
    self.0,
    value.as_jobject(),
  )
  value
}

///|
let m_range__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"create", b"(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;",
  true,
)

///|
/// Create a new immutable range, with the argument types inferred.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>(TT;TT;)Landroid/util/Range<TT;>;
/// Docs: <https://developer.android.com/reference/android/util/Range#create(java.lang.Comparable,%20java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::create(
  lower : T,
  upper : T,
) -> Range[T]? {
  let args = m_range__create.borrow_args(2)
  let held0 = lower.as_jobject()
  args.set_obj(0, held0)
  let held1 = upper.as_jobject()
  args.set_obj(1, held1)
  let value = m_range__create.invoke_static_obj(args)
  m_range__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Range::from_jobject(obj))
  }
}

///|
let m_range__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compare two ranges for equality.
/// Docs: <https://developer.android.com/reference/android/util/Range#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] Range::equals(
  self : Range[T],
  obj : W?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_range__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_range__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"extend", b"(Landroid/util/Range;)Landroid/util/Range;",
  false,
)

///|
/// Returns the smallest range that includes this range and another `range`.
/// signature: (Landroid/util/Range<TT;>;)Landroid/util/Range<TT;>;
/// Docs: <https://developer.android.com/reference/android/util/Range#extend(android.util.Range)>
pub fn[T, W : IsRange] Range::extend_(self : Range[T], range : W) -> Range[T]? {
  let value = m_range__extend_.invoke_obj_obj(
    self.0,
    range.as_range().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Range::from_jobject(obj))
  }
}

///|
let m_range__extend_comparable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"extend", b"(Ljava/lang/Comparable;)Landroid/util/Range;",
  false,
)

///|
/// Returns the smallest range that includes this range and the `value`.
/// signature: (TT;)Landroid/util/Range<TT;>;
/// Docs: <https://developer.android.com/reference/android/util/Range#extend(java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::extend_comparable(
  self : Range[T],
  value : T,
) -> Range[T]? {
  let value = m_range__extend_comparable.invoke_obj_obj(
    self.0,
    value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Range::from_jobject(obj))
  }
}

///|
let m_range__extend_comparable_comparable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"extend", b"(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;",
  false,
)

///|
/// Returns the smallest range that includes this range and the inclusive range specified by `[lower, upper]`.
/// signature: (TT;TT;)Landroid/util/Range<TT;>;
/// Docs: <https://developer.android.com/reference/android/util/Range#extend(java.lang.Comparable,%20java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::extend_comparable_comparable(
  self : Range[T],
  lower : T,
  upper : T,
) -> Range[T]? {
  let value = m_range__extend_comparable_comparable.invoke_obj_obj_obj(
    self.0,
    lower.as_jobject(),
    upper.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Range::from_jobject(obj))
  }
}

///|
let m_range__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Range#hashCode()>
pub fn[T] Range::hash_code(self : Range[T]) -> Int32 {
  let value = m_range__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_range__intersect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"intersect", b"(Landroid/util/Range;)Landroid/util/Range;",
  false,
)

///|
/// Returns the intersection of this range and another `range`.
/// signature: (Landroid/util/Range<TT;>;)Landroid/util/Range<TT;>;
/// Docs: <https://developer.android.com/reference/android/util/Range#intersect(android.util.Range)>
pub fn[T, W : IsRange] Range::intersect(
  self : Range[T],
  range : W,
) -> Range[T]? {
  let value = m_range__intersect.invoke_obj_obj(
    self.0,
    range.as_range().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Range::from_jobject(obj))
  }
}

///|
let m_range__intersect_comparable_comparable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"intersect", b"(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;",
  false,
)

///|
/// Returns the intersection of this range and the inclusive range specified by `[lower, upper]`.
/// signature: (TT;TT;)Landroid/util/Range<TT;>;
/// Docs: <https://developer.android.com/reference/android/util/Range#intersect(java.lang.Comparable,%20java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::intersect_comparable_comparable(
  self : Range[T],
  lower : T,
  upper : T,
) -> Range[T]? {
  let value = m_range__intersect_comparable_comparable.invoke_obj_obj_obj(
    self.0,
    lower.as_jobject(),
    upper.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Range::from_jobject(obj))
  }
}

///|
let m_range__lower : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"getLower", b"()Ljava/lang/Comparable;", false,
)

///|
/// Get the lower endpoint.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/android/util/Range#getLower()>
pub fn[T : @JniRuntime.JavaObject] Range::lower(self : Range[T]) -> T? {
  let value = m_range__lower.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_range__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"<init>", b"(Ljava/lang/Comparable;Ljava/lang/Comparable;)V",
  false,
)

///|
/// Create a new immutable range.
/// signature: (TT;TT;)V
/// Docs: <https://developer.android.com/reference/android/util/Range#Range(java.lang.Comparable,%20java.lang.Comparable)>
pub fn[T : @JniRuntime.JavaObject] Range::new(lower : T, upper : T) -> Range[T] {
  let args = m_range__new.borrow_args(2)
  let held0 = lower.as_jobject()
  args.set_obj(0, held0)
  let held1 = upper.as_jobject()
  args.set_obj(1, held1)
  let made = m_range__new.invoke_new(args)
  m_range__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Range::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Range::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_range__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Return the range as a string representation `"[lower, upper]"`.
/// Docs: <https://developer.android.com/reference/android/util/Range#toString()>
pub fn[T] Range::to_string_(self : Range[T]) -> String? {
  let value = m_range__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_range__upper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Range", b"getUpper", b"()Ljava/lang/Comparable;", false,
)

///|
/// Get the upper endpoint.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/android/util/Range#getUpper()>
pub fn[T : @JniRuntime.JavaObject] Range::upper(self : Range[T]) -> T? {
  let value = m_range__upper.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Range::cast(obj : W) -> Range[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
