/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2>
/// java: android.icu.text.Normalizer2
pub struct Normalizer2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Normalizer2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Normalizer2 with from_jobject(obj) {
  Normalizer2(obj)
}

pub impl @JniRuntime.JavaObject for Normalizer2 with static_class_name() {
  Some(b"android/icu/text/Normalizer2")
}

pub impl Eq for Normalizer2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Normalizer2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Normalizer2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Normalizer2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Normalizer2 with Eq::{equal, not_equal}

pub extend Normalizer2 with Hash::{hash_combine, hash}

pub extend Normalizer2 with Show::{output, to_string}

pub impl @debug.Debug for Normalizer2 with to_repr(self) {
  @debug.Repr::opaque_("Normalizer2", @debug.Repr::literal(self.0.to_string()))
}

pub extend Normalizer2 with @debug.Debug::{to_repr}

pub(open) trait IsNormalizer2 {
  as_normalizer2(Self) -> Normalizer2
}

pub impl IsNormalizer2 for Normalizer2 with as_normalizer2(self) {
  self
}

pub extend Normalizer2 with IsNormalizer2::{as_normalizer2}

pub impl @JavaLang.IsObject for Normalizer2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Normalizer2 with @JavaLang.IsObject::{as_object}

let m_normalizer2__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"append", b"(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#append(java.lang.StringBuilder,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.IsStringBuilder, T1 : @JavaLang.ToCharSequence] Normalizer2::append(self : Normalizer2, arg0 : T0, arg1 : T1) -> @JavaLang.StringBuilder? {
  let args = m_normalizer2__append.borrow_args(2)
  let held0 = arg0.as_string_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_normalizer2__append.invoke_obj(self.0, args)
  m_normalizer2__append.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

let m_normalizer2__compose_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"composePair", b"(II)I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#composePair(int,%20int)>
pub fn Normalizer2::compose_pair(self : Normalizer2, a : Int, b : Int) -> Int {
  let args = m_normalizer2__compose_pair.borrow_args(2)
  args.set_i32(0, a)
  args.set_i32(1, b)
  let value = m_normalizer2__compose_pair.invoke_i32(self.0, args)
  m_normalizer2__compose_pair.release_args()
  value
}

let m_normalizer2__get_combining_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getCombiningClass", b"(I)I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getCombiningClass(int)>
pub fn Normalizer2::get_combining_class(self : Normalizer2, c : Int) -> Int {
  let value = m_normalizer2__get_combining_class.invoke_i32_i32(self.0, c)
  value
}

let m_normalizer2__get_decomposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getDecomposition", b"(I)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getDecomposition(int)>
pub fn Normalizer2::get_decomposition(self : Normalizer2, arg0 : Int) -> String? {
  let value = m_normalizer2__get_decomposition.invoke_string_i32(self.0, arg0)
  value
}

let m_normalizer2__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getInstance", b"(Ljava/io/InputStream;Ljava/lang/String;Landroid/icu/text/Normalizer2$Mode;)Landroid/icu/text/Normalizer2;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getInstance(java.io.InputStream,%20java.lang.String,%20android.icu.text.Normalizer2.Mode)>
pub fn[T0 : @JavaIo.IsInputStream, T2 : IsNormalizer2_Mode] Normalizer2::get_instance(data : T0, name : String, mode : T2) -> Normalizer2? {
  let args = m_normalizer2__get_instance.borrow_args(3)
  let held0 = data.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = mode.as_normalizer2_mode().as_jobject()
  args.set_obj(2, held2)
  let value = m_normalizer2__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_normalizer2__get_instance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Normalizer2::from_jobject(obj))
  }
}

let m_normalizer2__get_raw_decomposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getRawDecomposition", b"(I)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getRawDecomposition(int)>
pub fn Normalizer2::get_raw_decomposition(self : Normalizer2, c : Int) -> String? {
  let value = m_normalizer2__get_raw_decomposition.invoke_string_i32(self.0, c)
  value
}

let m_normalizer2__has_boundary_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"hasBoundaryAfter", b"(I)Z", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#hasBoundaryAfter(int)>
pub fn Normalizer2::has_boundary_after(self : Normalizer2, arg0 : Int) -> Bool {
  let value = m_normalizer2__has_boundary_after.invoke_bool_i32(self.0, arg0)
  value
}

let m_normalizer2__has_boundary_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"hasBoundaryBefore", b"(I)Z", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#hasBoundaryBefore(int)>
pub fn Normalizer2::has_boundary_before(self : Normalizer2, arg0 : Int) -> Bool {
  let value = m_normalizer2__has_boundary_before.invoke_bool_i32(self.0, arg0)
  value
}

let m_normalizer2__is_inert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"isInert", b"(I)Z", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#isInert(int)>
pub fn Normalizer2::is_inert(self : Normalizer2, arg0 : Int) -> Bool {
  let value = m_normalizer2__is_inert.invoke_bool_i32(self.0, arg0)
  value
}

let m_normalizer2__is_normalized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"isNormalized", b"(Ljava/lang/CharSequence;)Z", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#isNormalized(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Normalizer2::is_normalized(self : Normalizer2, arg0 : T) -> Bool {
  let value = m_normalizer2__is_normalized.invoke_bool_obj(self.0, arg0.to_char_sequence())
  value
}

let m_normalizer2__nfc_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getNFCInstance", b"()Landroid/icu/text/Normalizer2;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getNFCInstance()>
pub fn Normalizer2::nfc_instance() -> Normalizer2? {
  let value = m_normalizer2__nfc_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Normalizer2::from_jobject(obj))
  }
}

let m_normalizer2__nfd_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getNFDInstance", b"()Landroid/icu/text/Normalizer2;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getNFDInstance()>
pub fn Normalizer2::nfd_instance() -> Normalizer2? {
  let value = m_normalizer2__nfd_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Normalizer2::from_jobject(obj))
  }
}

let m_normalizer2__nfkc_casefold_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getNFKCCasefoldInstance", b"()Landroid/icu/text/Normalizer2;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getNFKCCasefoldInstance()>
pub fn Normalizer2::nfkc_casefold_instance() -> Normalizer2? {
  let value = m_normalizer2__nfkc_casefold_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Normalizer2::from_jobject(obj))
  }
}

let m_normalizer2__nfkc_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getNFKCInstance", b"()Landroid/icu/text/Normalizer2;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getNFKCInstance()>
pub fn Normalizer2::nfkc_instance() -> Normalizer2? {
  let value = m_normalizer2__nfkc_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Normalizer2::from_jobject(obj))
  }
}

let m_normalizer2__nfkd_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"getNFKDInstance", b"()Landroid/icu/text/Normalizer2;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#getNFKDInstance()>
pub fn Normalizer2::nfkd_instance() -> Normalizer2? {
  let value = m_normalizer2__nfkd_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Normalizer2::from_jobject(obj))
  }
}

let m_normalizer2__normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"normalize", b"(Ljava/lang/CharSequence;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#normalize(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Normalizer2::normalize(self : Normalizer2, src : T) -> String? {
  let value = m_normalizer2__normalize.invoke_string_obj(self.0, src.to_char_sequence())
  value
}

let m_normalizer2__normalize_appendable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"normalize", b"(Ljava/lang/CharSequence;Ljava/lang/Appendable;)Ljava/lang/Appendable;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#normalize(java.lang.CharSequence,%20java.lang.Appendable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.IsAppendable] Normalizer2::normalize_appendable(self : Normalizer2, arg0 : T0, arg1 : T1) -> @JavaLang.Appendable? {
  let args = m_normalizer2__normalize_appendable.borrow_args(2)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = arg1.as_appendable().as_jobject()
  args.set_obj(1, held1)
  let value = m_normalizer2__normalize_appendable.invoke_obj(self.0, args)
  m_normalizer2__normalize_appendable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Appendable::from_jobject(obj))
  }
}

let m_normalizer2__normalize_second_and_append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"normalizeSecondAndAppend", b"(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#normalizeSecondAndAppend(java.lang.StringBuilder,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.IsStringBuilder, T1 : @JavaLang.ToCharSequence] Normalizer2::normalize_second_and_append(self : Normalizer2, arg0 : T0, arg1 : T1) -> @JavaLang.StringBuilder? {
  let args = m_normalizer2__normalize_second_and_append.borrow_args(2)
  let held0 = arg0.as_string_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_normalizer2__normalize_second_and_append.invoke_obj(self.0, args)
  m_normalizer2__normalize_second_and_append.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

let m_normalizer2__normalize_string_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"normalize", b"(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#normalize(java.lang.CharSequence,%20java.lang.StringBuilder)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.IsStringBuilder] Normalizer2::normalize_string_builder(self : Normalizer2, arg0 : T0, arg1 : T1) -> @JavaLang.StringBuilder? {
  let args = m_normalizer2__normalize_string_builder.borrow_args(2)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  let value = m_normalizer2__normalize_string_builder.invoke_obj(self.0, args)
  m_normalizer2__normalize_string_builder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

let m_normalizer2__quick_check : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"quickCheck", b"(Ljava/lang/CharSequence;)Landroid/icu/text/Normalizer$QuickCheckResult;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#quickCheck(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Normalizer2::quick_check(self : Normalizer2, arg0 : T) -> Normalizer_QuickCheckResult? {
  let value = m_normalizer2__quick_check.invoke_obj_obj(self.0, arg0.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(Normalizer_QuickCheckResult::from_jobject(obj))
  }
}

let m_normalizer2__span_quick_check_yes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/Normalizer2", b"spanQuickCheckYes", b"(Ljava/lang/CharSequence;)I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2#spanQuickCheckYes(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Normalizer2::span_quick_check_yes(self : Normalizer2, arg0 : T) -> Int {
  let value = m_normalizer2__span_quick_check_yes.invoke_i32_obj(self.0, arg0.to_char_sequence())
  value
}

pub fn[T : @JniRuntime.JavaObject] Normalizer2::cast(obj : T) -> Normalizer2? {
  @JniRuntime.cast(obj.as_jobject())
}

