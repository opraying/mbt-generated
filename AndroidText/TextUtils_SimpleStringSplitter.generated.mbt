///|
/// A simple string splitter.
/// signature: Ljava/lang/Object;Landroid/text/TextUtils$StringSplitter;Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter>
/// java: android.text.TextUtils$SimpleStringSplitter
pub struct TextUtils_SimpleStringSplitter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextUtils_SimpleStringSplitter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_SimpleStringSplitter with fn from_jobject(
  obj,
) {
  TextUtils_SimpleStringSplitter(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_SimpleStringSplitter with fn static_class_name() {
  Some(b"android/text/TextUtils$SimpleStringSplitter")
}

///|
pub impl Eq for TextUtils_SimpleStringSplitter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextUtils_SimpleStringSplitter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextUtils_SimpleStringSplitter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextUtils_SimpleStringSplitter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextUtils_SimpleStringSplitter with Eq::{equal, not_equal}

///|
pub extend TextUtils_SimpleStringSplitter with Hash::{hash_combine, hash}

///|
pub extend TextUtils_SimpleStringSplitter with Show::{output, to_string}

///|
pub impl @debug.Debug for TextUtils_SimpleStringSplitter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextUtils_SimpleStringSplitter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextUtils_SimpleStringSplitter with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextUtils_SimpleStringSplitter {
  fn as_text_utils_simple_string_splitter(Self) -> TextUtils_SimpleStringSplitter
}

///|
pub impl IsTextUtils_SimpleStringSplitter for TextUtils_SimpleStringSplitter with fn as_text_utils_simple_string_splitter(
  self,
) {
  self
}

///|
pub extend TextUtils_SimpleStringSplitter with IsTextUtils_SimpleStringSplitter::{
  as_text_utils_simple_string_splitter,
}

///|
pub impl IsTextUtils_StringSplitter for TextUtils_SimpleStringSplitter with fn as_text_utils_string_splitter(
  self,
) {
  TextUtils_StringSplitter::from_jobject(self.0)
}

///|
pub extend TextUtils_SimpleStringSplitter with IsTextUtils_StringSplitter::{
  as_text_utils_string_splitter,
}

///|
pub impl @JavaLang.IsIterable for TextUtils_SimpleStringSplitter with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend TextUtils_SimpleStringSplitter with @JavaLang.IsIterable::{
  as_iterable,
}

///|
pub impl @JavaLang.IsObject for TextUtils_SimpleStringSplitter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextUtils_SimpleStringSplitter with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsIterator for TextUtils_SimpleStringSplitter with fn as_iterator(
  self,
) {
  @JavaUtil.Iterator::from_jobject(self.0)
}

///|
pub extend TextUtils_SimpleStringSplitter with @JavaUtil.IsIterator::{
  as_iterator,
}

///|
let m_text_utils_simple_string_splitter__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$SimpleStringSplitter", b"hasNext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter#hasNext()>
pub fn TextUtils_SimpleStringSplitter::has_next(
  self : TextUtils_SimpleStringSplitter,
) -> Bool {
  let value = m_text_utils_simple_string_splitter__has_next.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_text_utils_simple_string_splitter__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$SimpleStringSplitter", b"iterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter#iterator()>
pub fn TextUtils_SimpleStringSplitter::iterator(
  self : TextUtils_SimpleStringSplitter,
) -> @JavaUtil.Iterator[@JavaLang.JString]? {
  let value = m_text_utils_simple_string_splitter__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_text_utils_simple_string_splitter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$SimpleStringSplitter", b"<init>", b"(C)V", false,
)

///|
/// Initializes the splitter.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter#SimpleStringSplitter(char)>
pub fn TextUtils_SimpleStringSplitter::new(
  delimiter : UInt16,
) -> TextUtils_SimpleStringSplitter {
  let args = m_text_utils_simple_string_splitter__new.borrow_args(1)
  args.set_u16(0, delimiter)
  let made = m_text_utils_simple_string_splitter__new.invoke_new(args)
  m_text_utils_simple_string_splitter__new.release_args()
  match made {
    Some(obj) => TextUtils_SimpleStringSplitter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextUtils_SimpleStringSplitter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_utils_simple_string_splitter__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$SimpleStringSplitter", b"next", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter#next()>
pub fn TextUtils_SimpleStringSplitter::next(
  self : TextUtils_SimpleStringSplitter,
) -> String? {
  let value = m_text_utils_simple_string_splitter__next.invoke_string_0(self.0)
  value
}

///|
let m_text_utils_simple_string_splitter__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$SimpleStringSplitter", b"remove", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter#remove()>
pub fn TextUtils_SimpleStringSplitter::remove(
  self : TextUtils_SimpleStringSplitter,
) -> Unit {
  m_text_utils_simple_string_splitter__remove.invoke_void_0(self.0)
}

///|
let m_text_utils_simple_string_splitter__set_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$SimpleStringSplitter", b"setString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the string to split
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.SimpleStringSplitter#setString(java.lang.String)>
pub fn TextUtils_SimpleStringSplitter::set_string(
  self : TextUtils_SimpleStringSplitter,
  string : String,
) -> Unit {
  let args = m_text_utils_simple_string_splitter__set_string.borrow_args(1)
  args.set_string(0, string)
  m_text_utils_simple_string_splitter__set_string.invoke_void(self.0, args)
  args.drop_locals()
  m_text_utils_simple_string_splitter__set_string.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] TextUtils_SimpleStringSplitter::cast(
  obj : T,
) -> TextUtils_SimpleStringSplitter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] TextUtils_SimpleStringSplitter::for_each(
  self : TextUtils_SimpleStringSplitter,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[@JavaLang.JString] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] TextUtils_SimpleStringSplitter::for_each_remaining(
  self : TextUtils_SimpleStringSplitter,
  action : T,
) -> Unit {
  let super_ : @JavaUtil.Iterator[@JavaLang.JString] = @JavaUtil.Iterator::from_jobject(
    self.0,
  )
  super_.for_each_remaining(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.JString?` (`None` for Java `null`).
pub fn TextUtils_SimpleStringSplitter::iter(
  self : TextUtils_SimpleStringSplitter,
) -> Iter[@JavaLang.JString?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.JString::from_jobject(x))
    }
  })
}
