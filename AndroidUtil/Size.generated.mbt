///|
/// Immutable class for describing width and height dimensions in pixels.
/// Docs: <https://developer.android.com/reference/android/util/Size>
/// java: android.util.Size
pub struct Size(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Size with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Size with fn from_jobject(obj) {
  Size(obj)
}

///|
pub impl @JniRuntime.JavaObject for Size with fn static_class_name() {
  Some(b"android/util/Size")
}

///|
pub impl Eq for Size with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Size with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Size with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Size with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Size with Eq::{equal, not_equal}

///|
pub extend Size with Hash::{hash_combine, hash}

///|
pub extend Size with Show::{output, to_string}

///|
pub impl @debug.Debug for Size with fn to_repr(self) {
  @debug.Repr::opaque_("Size", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Size with @debug.Debug::{to_repr}

///|
pub(open) trait IsSize {
  fn as_size(Self) -> Size
}

///|
pub impl IsSize for Size with fn as_size(self) {
  self
}

///|
pub extend Size with IsSize::{as_size}

///|
pub impl @JavaLang.IsObject for Size with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Size with @JavaLang.IsObject::{as_object}

///|
let m_size__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Check if this size is equal to another size.
/// Docs: <https://developer.android.com/reference/android/util/Size#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Size::equals(self : Size, obj : T) -> Bool {
  let value = m_size__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_size__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Size#hashCode()>
pub fn Size::hash_code(self : Size) -> Int32 {
  let value = m_size__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_size__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"getHeight", b"()I", false,
)

///|
/// Get the height of the size (in pixels).
/// Docs: <https://developer.android.com/reference/android/util/Size#getHeight()>
pub fn Size::height(self : Size) -> Int32 {
  let value = m_size__height.invoke_i32_0(self.0)
  value
}

///|
let m_size__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"<init>", b"(II)V", false,
)

///|
/// Create a new immutable Size instance.
/// Docs: <https://developer.android.com/reference/android/util/Size#Size(int,%20int)>
pub fn Size::new(width : Int32, height : Int32) -> Size {
  let args = m_size__new.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_size__new.invoke_new(args)
  m_size__new.release_args()
  match made {
    Some(obj) => Size::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Size::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_size__parse_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"parseSize", b"(Ljava/lang/String;)Landroid/util/Size;",
  true,
)

///|
/// Parses the specified string as a size value.
/// Docs: <https://developer.android.com/reference/android/util/Size#parseSize(java.lang.String)>
pub fn Size::parse_size(string : String) -> Size? {
  let args = m_size__parse_size.borrow_args(1)
  args.set_string(0, string)
  let value = m_size__parse_size.invoke_static_obj(args)
  args.drop_locals()
  m_size__parse_size.release_args()
  match value {
    None => None
    Some(obj) => Some(Size::from_jobject(obj))
  }
}

///|
let m_size__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Return the size represented as a string with the format `"WxH"`
/// Docs: <https://developer.android.com/reference/android/util/Size#toString()>
pub fn Size::to_string_(self : Size) -> String? {
  let value = m_size__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_size__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Size", b"getWidth", b"()I", false,
)

///|
/// Get the width of the size (in pixels).
/// Docs: <https://developer.android.com/reference/android/util/Size#getWidth()>
pub fn Size::width(self : Size) -> Int32 {
  let value = m_size__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Size::cast(obj : T) -> Size? {
  @JniRuntime.cast(obj.as_jobject())
}
