///|
/// Factory used by TextView to create new `Editable Editables`.
/// Docs: <https://developer.android.com/reference/android/text/Editable.Factory>
/// java: android.text.Editable$Factory
pub struct Editable_Factory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Editable_Factory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Editable_Factory with fn from_jobject(obj) {
  Editable_Factory(obj)
}

///|
pub impl @JniRuntime.JavaObject for Editable_Factory with fn static_class_name() {
  Some(b"android/text/Editable$Factory")
}

///|
pub impl Eq for Editable_Factory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Editable_Factory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Editable_Factory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Editable_Factory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Editable_Factory with Eq::{equal, not_equal}

///|
pub extend Editable_Factory with Hash::{hash_combine, hash}

///|
pub extend Editable_Factory with Show::{output, to_string}

///|
pub impl @debug.Debug for Editable_Factory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Editable_Factory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Editable_Factory with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditable_Factory {
  fn as_editable_factory(Self) -> Editable_Factory
}

///|
pub impl IsEditable_Factory for Editable_Factory with fn as_editable_factory(
  self,
) {
  self
}

///|
pub extend Editable_Factory with IsEditable_Factory::{as_editable_factory}

///|
pub impl @JavaLang.IsObject for Editable_Factory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Editable_Factory with @JavaLang.IsObject::{as_object}

///|
let m_editable_factory__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable$Factory", b"getInstance", b"()Landroid/text/Editable$Factory;",
  true,
)

///|
/// Returns the standard Editable Factory.
/// Docs: <https://developer.android.com/reference/android/text/Editable.Factory#getInstance()>
pub fn Editable_Factory::instance() -> Editable_Factory? {
  let value = m_editable_factory__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Editable_Factory::from_jobject(obj))
  }
}

///|
let m_editable_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable$Factory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Editable.Factory#Factory()>
pub fn Editable_Factory::new() -> Editable_Factory {
  let made = m_editable_factory__new.invoke_new_0()
  match made {
    Some(obj) => Editable_Factory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Editable_Factory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_editable_factory__new_editable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable$Factory", b"newEditable", b"(Ljava/lang/CharSequence;)Landroid/text/Editable;",
  false,
)

///|
/// Returns a new SpannableStringBuilder from the specified CharSequence.
/// Docs: <https://developer.android.com/reference/android/text/Editable.Factory#newEditable(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Editable_Factory::new_editable(
  self : Editable_Factory,
  source : T,
) -> Editable? {
  let value = m_editable_factory__new_editable.invoke_obj_obj(
    self.0,
    source.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Editable_Factory::cast(
  obj : T,
) -> Editable_Factory? {
  @JniRuntime.cast(obj.as_jobject())
}
