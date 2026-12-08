///|
/// An interface for splitting strings according to rules that are opaque to the user of this interface.
/// signature: Ljava/lang/Object;Ljava/lang/Iterable<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.StringSplitter>
/// java: android.text.TextUtils$StringSplitter
pub struct TextUtils_StringSplitter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextUtils_StringSplitter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_StringSplitter with fn from_jobject(
  obj,
) {
  TextUtils_StringSplitter(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_StringSplitter with fn static_class_name() {
  Some(b"android/text/TextUtils$StringSplitter")
}

///|
pub impl Eq for TextUtils_StringSplitter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextUtils_StringSplitter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextUtils_StringSplitter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextUtils_StringSplitter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextUtils_StringSplitter with Eq::{equal, not_equal}

///|
pub extend TextUtils_StringSplitter with Hash::{hash_combine, hash}

///|
pub extend TextUtils_StringSplitter with Show::{output, to_string}

///|
pub impl @debug.Debug for TextUtils_StringSplitter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextUtils_StringSplitter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextUtils_StringSplitter with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextUtils_StringSplitter {
  fn as_text_utils_string_splitter(Self) -> TextUtils_StringSplitter
}

///|
pub impl IsTextUtils_StringSplitter for TextUtils_StringSplitter with fn as_text_utils_string_splitter(
  self,
) {
  self
}

///|
pub extend TextUtils_StringSplitter with IsTextUtils_StringSplitter::{
  as_text_utils_string_splitter,
}

///|
pub impl @JavaLang.IsIterable for TextUtils_StringSplitter with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend TextUtils_StringSplitter with @JavaLang.IsIterable::{as_iterable}

///|
pub impl @JavaLang.IsObject for TextUtils_StringSplitter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextUtils_StringSplitter with @JavaLang.IsObject::{as_object}

///|
let m_text_utils_string_splitter__set_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$StringSplitter", b"setString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.StringSplitter#setString(java.lang.String)>
pub fn TextUtils_StringSplitter::set_string(
  self : TextUtils_StringSplitter,
  string : String,
) -> Unit {
  let args = m_text_utils_string_splitter__set_string.borrow_args(1)
  args.set_string(0, string)
  m_text_utils_string_splitter__set_string.invoke_void(self.0, args)
  args.drop_locals()
  m_text_utils_string_splitter__set_string.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] TextUtils_StringSplitter::cast(
  obj : T,
) -> TextUtils_StringSplitter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] TextUtils_StringSplitter::for_each(
  self : TextUtils_StringSplitter,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[@JavaLang.JString] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.JString?` (`None` for Java `null`).
pub fn TextUtils_StringSplitter::iter(
  self : TextUtils_StringSplitter,
) -> Iter[@JavaLang.JString?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.JString::from_jobject(x))
    }
  })
}
