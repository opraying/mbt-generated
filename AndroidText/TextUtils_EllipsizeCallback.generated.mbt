///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.EllipsizeCallback>
/// java: android.text.TextUtils$EllipsizeCallback
pub struct TextUtils_EllipsizeCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextUtils_EllipsizeCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_EllipsizeCallback with fn from_jobject(
  obj,
) {
  TextUtils_EllipsizeCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_EllipsizeCallback with fn static_class_name() {
  Some(b"android/text/TextUtils$EllipsizeCallback")
}

///|
pub impl Eq for TextUtils_EllipsizeCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextUtils_EllipsizeCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextUtils_EllipsizeCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextUtils_EllipsizeCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextUtils_EllipsizeCallback with Eq::{equal, not_equal}

///|
pub extend TextUtils_EllipsizeCallback with Hash::{hash_combine, hash}

///|
pub extend TextUtils_EllipsizeCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for TextUtils_EllipsizeCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextUtils_EllipsizeCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextUtils_EllipsizeCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextUtils_EllipsizeCallback {
  fn as_text_utils_ellipsize_callback(Self) -> TextUtils_EllipsizeCallback
}

///|
pub impl IsTextUtils_EllipsizeCallback for TextUtils_EllipsizeCallback with fn as_text_utils_ellipsize_callback(
  self,
) {
  self
}

///|
pub extend TextUtils_EllipsizeCallback with IsTextUtils_EllipsizeCallback::{
  as_text_utils_ellipsize_callback,
}

///|
pub impl @JavaLang.IsObject for TextUtils_EllipsizeCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextUtils_EllipsizeCallback with @JavaLang.IsObject::{as_object}

///|
let m_text_utils_ellipsize_callback__ellipsized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$EllipsizeCallback", b"ellipsized", b"(II)V", false,
)

///|
/// This method is called to report that the specified region of text was ellipsized away by a call to `#ellipsize`.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.EllipsizeCallback#ellipsized(int,%20int)>
pub fn TextUtils_EllipsizeCallback::ellipsized(
  self : TextUtils_EllipsizeCallback,
  start : Int32,
  end : Int32,
) -> Unit {
  m_text_utils_ellipsize_callback__ellipsized.invoke_void_i32_i32(
    self.0,
    start,
    end,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextUtils_EllipsizeCallback::cast(
  obj : T,
) -> TextUtils_EllipsizeCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.TextUtils$EllipsizeCallback.ellipsized`.
pub fn TextUtils_EllipsizeCallback::implement(
  ellipsized : (Int32, Int32) -> Unit raise?,
) -> TextUtils_EllipsizeCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/TextUtils$EllipsizeCallback"],
    (__sig, __args) => {
      if __sig == "ellipsized(II)V" && __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        ellipsized(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  TextUtils_EllipsizeCallback::from_jobject(__proxy)
}
