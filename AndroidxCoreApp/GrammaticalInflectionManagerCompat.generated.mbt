///|
/// Helper for accessing features in `android.app.GrammaticalInflectionManager`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat>
/// java: androidx.core.app.GrammaticalInflectionManagerCompat
pub struct GrammaticalInflectionManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManagerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManagerCompat with fn from_jobject(
  obj,
) {
  GrammaticalInflectionManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManagerCompat with fn static_class_name() {
  Some(b"androidx/core/app/GrammaticalInflectionManagerCompat")
}

///|
pub impl Eq for GrammaticalInflectionManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GrammaticalInflectionManagerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GrammaticalInflectionManagerCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GrammaticalInflectionManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GrammaticalInflectionManagerCompat with Eq::{equal, not_equal}

///|
pub extend GrammaticalInflectionManagerCompat with Hash::{hash_combine, hash}

///|
pub extend GrammaticalInflectionManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for GrammaticalInflectionManagerCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GrammaticalInflectionManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GrammaticalInflectionManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsGrammaticalInflectionManagerCompat {
  fn as_grammatical_inflection_manager_compat(Self) -> GrammaticalInflectionManagerCompat
}

///|
pub impl IsGrammaticalInflectionManagerCompat for GrammaticalInflectionManagerCompat with fn as_grammatical_inflection_manager_compat(
  self,
) {
  self
}

///|
pub extend GrammaticalInflectionManagerCompat with IsGrammaticalInflectionManagerCompat::{
  as_grammatical_inflection_manager_compat,
}

///|
pub impl @JavaLang.IsObject for GrammaticalInflectionManagerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GrammaticalInflectionManagerCompat with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat#GRAMMATICAL_GENDER_FEMININE>
pub const GrammaticalInflectionManagerCompat_GRAMMATICAL_GENDER_FEMININE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat#GRAMMATICAL_GENDER_MASCULINE>
pub const GrammaticalInflectionManagerCompat_GRAMMATICAL_GENDER_MASCULINE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat#GRAMMATICAL_GENDER_NEUTRAL>
pub const GrammaticalInflectionManagerCompat_GRAMMATICAL_GENDER_NEUTRAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat#GRAMMATICAL_GENDER_NOT_SPECIFIED>
pub const GrammaticalInflectionManagerCompat_GRAMMATICAL_GENDER_NOT_SPECIFIED : Int32 = 0

///|
let m_grammatical_inflection_manager_compat__get_application_grammatical_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/GrammaticalInflectionManagerCompat", b"getApplicationGrammaticalGender",
  b"(Landroid/content/Context;)I", true,
)

///|
/// Returns the current grammatical gender.
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat#getApplicationGrammaticalGender(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] GrammaticalInflectionManagerCompat::get_application_grammatical_gender(
  context : T,
) -> Int32 {
  let value = m_grammatical_inflection_manager_compat__get_application_grammatical_gender.invoke_static_i32_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_grammatical_inflection_manager_compat__set_requested_application_grammatical_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/GrammaticalInflectionManagerCompat", b"setRequestedApplicationGrammaticalGender",
  b"(Landroid/content/Context;I)V", true,
)

///|
/// Sets the current grammatical gender.
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat#setRequestedApplicationGrammaticalGender(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] GrammaticalInflectionManagerCompat::set_requested_application_grammatical_gender(
  context : T,
  grammatical_gender : Int32,
) -> Unit {
  let args = m_grammatical_inflection_manager_compat__set_requested_application_grammatical_gender.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, grammatical_gender)
  m_grammatical_inflection_manager_compat__set_requested_application_grammatical_gender.invoke_static_void(
    args,
  )
  m_grammatical_inflection_manager_compat__set_requested_application_grammatical_gender.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] GrammaticalInflectionManagerCompat::cast(
  obj : T,
) -> GrammaticalInflectionManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
