///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Info>
/// java: android.icu.text.IDNA$Info
pub struct IDNA_Info(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IDNA_Info with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IDNA_Info with fn from_jobject(obj) {
  IDNA_Info(obj)
}

///|
pub impl @JniRuntime.JavaObject for IDNA_Info with fn static_class_name() {
  Some(b"android/icu/text/IDNA$Info")
}

///|
pub impl Eq for IDNA_Info with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IDNA_Info with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IDNA_Info with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IDNA_Info with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IDNA_Info with Eq::{equal, not_equal}

///|
pub extend IDNA_Info with Hash::{hash_combine, hash}

///|
pub extend IDNA_Info with Show::{output, to_string}

///|
pub impl @debug.Debug for IDNA_Info with fn to_repr(self) {
  @debug.Repr::opaque_("IDNA_Info", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IDNA_Info with @debug.Debug::{to_repr}

///|
pub(open) trait IsIDNA_Info {
  fn as_idna_info(Self) -> IDNA_Info
}

///|
pub impl IsIDNA_Info for IDNA_Info with fn as_idna_info(self) {
  self
}

///|
pub extend IDNA_Info with IsIDNA_Info::{as_idna_info}

///|
pub impl @JavaLang.IsObject for IDNA_Info with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IDNA_Info with @JavaLang.IsObject::{as_object}

///|
let m_idna_info__errors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA$Info", b"getErrors", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Landroid/icu/text/IDNA$Error;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Info#getErrors()>
pub fn IDNA_Info::errors(self : IDNA_Info) -> @JavaUtil.Set[IDNA_Error]? {
  let value = m_idna_info__errors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_idna_info__has_errors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA$Info", b"hasErrors", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Info#hasErrors()>
pub fn IDNA_Info::has_errors(self : IDNA_Info) -> Bool {
  let value = m_idna_info__has_errors.invoke_bool_0(self.0)
  value
}

///|
let m_idna_info__is_transitional_different : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA$Info", b"isTransitionalDifferent", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Info#isTransitionalDifferent()>
pub fn IDNA_Info::is_transitional_different(self : IDNA_Info) -> Bool {
  let value = m_idna_info__is_transitional_different.invoke_bool_0(self.0)
  value
}

///|
let m_idna_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA$Info", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Info#Info()>
pub fn IDNA_Info::new() -> IDNA_Info {
  let made = m_idna_info__new.invoke_new_0()
  match made {
    Some(obj) => IDNA_Info::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IDNA_Info::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IDNA_Info::cast(obj : T) -> IDNA_Info? {
  @JniRuntime.cast(obj.as_jobject())
}
