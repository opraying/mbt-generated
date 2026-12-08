///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WireSizeAndDimensions>
/// java: androidx.wear.watchface.style.WireSizeAndDimensions
pub struct WireSizeAndDimensions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WireSizeAndDimensions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WireSizeAndDimensions with fn from_jobject(
  obj,
) {
  WireSizeAndDimensions(obj)
}

///|
pub impl @JniRuntime.JavaObject for WireSizeAndDimensions with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/WireSizeAndDimensions")
}

///|
pub impl Eq for WireSizeAndDimensions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WireSizeAndDimensions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WireSizeAndDimensions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WireSizeAndDimensions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WireSizeAndDimensions with Eq::{equal, not_equal}

///|
pub extend WireSizeAndDimensions with Hash::{hash_combine, hash}

///|
pub extend WireSizeAndDimensions with Show::{output, to_string}

///|
pub impl @debug.Debug for WireSizeAndDimensions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WireSizeAndDimensions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WireSizeAndDimensions with @debug.Debug::{to_repr}

///|
pub(open) trait IsWireSizeAndDimensions {
  fn as_wire_size_and_dimensions(Self) -> WireSizeAndDimensions
}

///|
pub impl IsWireSizeAndDimensions for WireSizeAndDimensions with fn as_wire_size_and_dimensions(
  self,
) {
  self
}

///|
pub extend WireSizeAndDimensions with IsWireSizeAndDimensions::{
  as_wire_size_and_dimensions,
}

///|
pub impl @JavaLang.IsObject for WireSizeAndDimensions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WireSizeAndDimensions with @JavaLang.IsObject::{as_object}

///|
let m_wire_size_and_dimensions__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/WireSizeAndDimensions", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WireSizeAndDimensions#getHeight()>
pub fn WireSizeAndDimensions::height(self : WireSizeAndDimensions) -> Int32 {
  let value = m_wire_size_and_dimensions__height.invoke_i32_0(self.0)
  value
}

///|
let m_wire_size_and_dimensions__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/WireSizeAndDimensions", b"<init>", b"(Ljava/lang/Integer;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WireSizeAndDimensions#WireSizeAndDimensions(java.lang.Integer,%20int,%20int)>
pub fn[T : @JavaLang.IsInteger] WireSizeAndDimensions::new(
  wire_size_bytes : T?,
  width : Int32,
  height : Int32,
) -> WireSizeAndDimensions {
  let args = m_wire_size_and_dimensions__new.borrow_args(3)
  let held0 = match wire_size_bytes {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let made = m_wire_size_and_dimensions__new.invoke_new(args)
  m_wire_size_and_dimensions__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => WireSizeAndDimensions::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WireSizeAndDimensions::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_wire_size_and_dimensions__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/WireSizeAndDimensions", b"getWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WireSizeAndDimensions#getWidth()>
pub fn WireSizeAndDimensions::width(self : WireSizeAndDimensions) -> Int32 {
  let value = m_wire_size_and_dimensions__width.invoke_i32_0(self.0)
  value
}

///|
let m_wire_size_and_dimensions__wire_size_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/WireSizeAndDimensions", b"getWireSizeBytes", b"()Ljava/lang/Integer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WireSizeAndDimensions#getWireSizeBytes()>
pub fn WireSizeAndDimensions::wire_size_bytes(
  self : WireSizeAndDimensions,
) -> @JavaLang.Integer? {
  let value = m_wire_size_and_dimensions__wire_size_bytes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WireSizeAndDimensions::cast(
  obj : T,
) -> WireSizeAndDimensions? {
  @JniRuntime.cast(obj.as_jobject())
}
