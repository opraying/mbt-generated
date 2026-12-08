///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat>
/// java: androidx.core.os.BuildCompat
pub struct BuildCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BuildCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BuildCompat with fn from_jobject(obj) {
  BuildCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BuildCompat with fn static_class_name() {
  Some(b"androidx/core/os/BuildCompat")
}

///|
pub impl Eq for BuildCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BuildCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BuildCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BuildCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BuildCompat with Eq::{equal, not_equal}

///|
pub extend BuildCompat with Hash::{hash_combine, hash}

///|
pub extend BuildCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for BuildCompat with fn to_repr(self) {
  @debug.Repr::opaque_("BuildCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BuildCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuildCompat {
  fn as_build_compat(Self) -> BuildCompat
}

///|
pub impl IsBuildCompat for BuildCompat with fn as_build_compat(self) {
  self
}

///|
pub extend BuildCompat with IsBuildCompat::{as_build_compat}

///|
pub impl @JavaLang.IsObject for BuildCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BuildCompat with @JavaLang.IsObject::{as_object}

///|
let f_build_compat__ad_services_extension_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BuildCompat", b"AD_SERVICES_EXTENSION_INT", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#AD_SERVICES_EXTENSION_INT>
pub fn BuildCompat::get_ad_services_extension_int() -> Int32 {
  f_build_compat__ad_services_extension_int.get_static_i32()
}

///|
let f_build_compat__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BuildCompat", b"INSTANCE", b"Landroidx/core/os/BuildCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#INSTANCE>
pub fn BuildCompat::get_instance() -> BuildCompat {
  match f_build_compat__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BuildCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BuildCompat::from_jobject(obj)
  }
}

///|
let f_build_compat__r_extension_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BuildCompat", b"R_EXTENSION_INT", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#R_EXTENSION_INT>
pub fn BuildCompat::get_r_extension_int() -> Int32 {
  f_build_compat__r_extension_int.get_static_i32()
}

///|
let f_build_compat__s_extension_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BuildCompat", b"S_EXTENSION_INT", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#S_EXTENSION_INT>
pub fn BuildCompat::get_s_extension_int() -> Int32 {
  f_build_compat__s_extension_int.get_static_i32()
}

///|
let f_build_compat__t_extension_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BuildCompat", b"T_EXTENSION_INT", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#T_EXTENSION_INT>
pub fn BuildCompat::get_t_extension_int() -> Int32 {
  f_build_compat__t_extension_int.get_static_i32()
}

///|
let m_build_compat__is_at_least_b : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastB", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastB()>
pub fn BuildCompat::is_at_least_b() -> Bool {
  let value = m_build_compat__is_at_least_b.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_b_1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastB_1", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastB_1()>
pub fn BuildCompat::is_at_least_b_1() -> Bool {
  let value = m_build_compat__is_at_least_b_1.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastN", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastN()>
pub fn BuildCompat::is_at_least_n() -> Bool {
  let value = m_build_compat__is_at_least_n.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_nmr1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastNMR1", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastNMR1()>
pub fn BuildCompat::is_at_least_nmr1() -> Bool {
  let value = m_build_compat__is_at_least_nmr1.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_o : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastO", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastO()>
pub fn BuildCompat::is_at_least_o() -> Bool {
  let value = m_build_compat__is_at_least_o.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_omr1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastOMR1", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastOMR1()>
pub fn BuildCompat::is_at_least_omr1() -> Bool {
  let value = m_build_compat__is_at_least_omr1.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_p : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastP", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastP()>
pub fn BuildCompat::is_at_least_p() -> Bool {
  let value = m_build_compat__is_at_least_p.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_pre_release_codename : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastPreReleaseCodename", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastPreReleaseCodename(java.lang.String,%20java.lang.String)>
pub fn BuildCompat::is_at_least_pre_release_codename(
  codename : String,
  build_codename : String,
) -> Bool {
  let args = m_build_compat__is_at_least_pre_release_codename.borrow_args(2)
  args.set_string(0, codename)
  args.set_string(1, build_codename)
  let value = m_build_compat__is_at_least_pre_release_codename.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_build_compat__is_at_least_pre_release_codename.release_args()
  value
}

///|
let m_build_compat__is_at_least_q : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastQ", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastQ()>
pub fn BuildCompat::is_at_least_q() -> Bool {
  let value = m_build_compat__is_at_least_q.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_r : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastR", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastR()>
pub fn BuildCompat::is_at_least_r() -> Bool {
  let value = m_build_compat__is_at_least_r.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_s : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastS", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastS()>
pub fn BuildCompat::is_at_least_s() -> Bool {
  let value = m_build_compat__is_at_least_s.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_sv2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastSv2", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastSv2()>
pub fn BuildCompat::is_at_least_sv2() -> Bool {
  let value = m_build_compat__is_at_least_sv2.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_t : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastT", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastT()>
pub fn BuildCompat::is_at_least_t() -> Bool {
  let value = m_build_compat__is_at_least_t.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_u : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastU", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastU()>
pub fn BuildCompat::is_at_least_u() -> Bool {
  let value = m_build_compat__is_at_least_u.invoke_static_bool_0()
  value
}

///|
let m_build_compat__is_at_least_v : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BuildCompat", b"isAtLeastV", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat#isAtLeastV()>
pub fn BuildCompat::is_at_least_v() -> Bool {
  let value = m_build_compat__is_at_least_v.invoke_static_bool_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BuildCompat::cast(obj : T) -> BuildCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
