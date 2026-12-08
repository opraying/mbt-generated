///|
/// Factory used by TextView to create new `Spannable Spannables`.
/// Docs: <https://developer.android.com/reference/android/text/Spannable.Factory>
/// java: android.text.Spannable$Factory
pub struct Spannable_Factory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spannable_Factory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spannable_Factory with fn from_jobject(obj) {
  Spannable_Factory(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spannable_Factory with fn static_class_name() {
  Some(b"android/text/Spannable$Factory")
}

///|
pub impl Eq for Spannable_Factory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spannable_Factory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spannable_Factory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spannable_Factory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spannable_Factory with Eq::{equal, not_equal}

///|
pub extend Spannable_Factory with Hash::{hash_combine, hash}

///|
pub extend Spannable_Factory with Show::{output, to_string}

///|
pub impl @debug.Debug for Spannable_Factory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Spannable_Factory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spannable_Factory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpannable_Factory {
  fn as_spannable_factory(Self) -> Spannable_Factory
}

///|
pub impl IsSpannable_Factory for Spannable_Factory with fn as_spannable_factory(
  self,
) {
  self
}

///|
pub extend Spannable_Factory with IsSpannable_Factory::{as_spannable_factory}

///|
pub impl @JavaLang.IsObject for Spannable_Factory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spannable_Factory with @JavaLang.IsObject::{as_object}

///|
let m_spannable_factory__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spannable$Factory", b"getInstance", b"()Landroid/text/Spannable$Factory;",
  true,
)

///|
/// Returns the standard Spannable Factory.
/// Docs: <https://developer.android.com/reference/android/text/Spannable.Factory#getInstance()>
pub fn Spannable_Factory::instance() -> Spannable_Factory? {
  let value = m_spannable_factory__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Spannable_Factory::from_jobject(obj))
  }
}

///|
let m_spannable_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spannable$Factory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Spannable.Factory#Factory()>
pub fn Spannable_Factory::new() -> Spannable_Factory {
  let made = m_spannable_factory__new.invoke_new_0()
  match made {
    Some(obj) => Spannable_Factory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Spannable_Factory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spannable_factory__new_spannable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spannable$Factory", b"newSpannable", b"(Ljava/lang/CharSequence;)Landroid/text/Spannable;",
  false,
)

///|
/// Returns a new SpannableString from the specified CharSequence.
/// Docs: <https://developer.android.com/reference/android/text/Spannable.Factory#newSpannable(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Spannable_Factory::new_spannable(
  self : Spannable_Factory,
  source : T,
) -> Spannable? {
  let value = m_spannable_factory__new_spannable.invoke_obj_obj(
    self.0,
    source.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Spannable::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spannable_Factory::cast(
  obj : T,
) -> Spannable_Factory? {
  @JniRuntime.cast(obj.as_jobject())
}
