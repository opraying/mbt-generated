///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA>
/// java: android.icu.text.IDNA
pub struct IDNA(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IDNA with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IDNA with fn from_jobject(obj) {
  IDNA(obj)
}

///|
pub impl @JniRuntime.JavaObject for IDNA with fn static_class_name() {
  Some(b"android/icu/text/IDNA")
}

///|
pub impl Eq for IDNA with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IDNA with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IDNA with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IDNA with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IDNA with Eq::{equal, not_equal}

///|
pub extend IDNA with Hash::{hash_combine, hash}

///|
pub extend IDNA with Show::{output, to_string}

///|
pub impl @debug.Debug for IDNA with fn to_repr(self) {
  @debug.Repr::opaque_("IDNA", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IDNA with @debug.Debug::{to_repr}

///|
pub(open) trait IsIDNA {
  fn as_idna(Self) -> IDNA
}

///|
pub impl IsIDNA for IDNA with fn as_idna(self) {
  self
}

///|
pub extend IDNA with IsIDNA::{as_idna}

///|
pub impl @JavaLang.IsObject for IDNA with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IDNA with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#CHECK_BIDI>
pub const IDNA_CHECK_BIDI : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#CHECK_CONTEXTJ>
pub const IDNA_CHECK_CONTEXTJ : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#CHECK_CONTEXTO>
pub const IDNA_CHECK_CONTEXTO : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#DEFAULT>
pub const IDNA_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#NONTRANSITIONAL_TO_ASCII>
pub const IDNA_NONTRANSITIONAL_TO_ASCII : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#NONTRANSITIONAL_TO_UNICODE>
pub const IDNA_NONTRANSITIONAL_TO_UNICODE : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#USE_STD3_RULES>
pub const IDNA_USE_STD3_RULES : Int32 = 2

///|
let m_idna__get_uts46instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA", b"getUTS46Instance", b"(I)Landroid/icu/text/IDNA;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#getUTS46Instance(int)>
pub fn IDNA::get_uts46instance(options : Int32) -> IDNA? {
  let value = m_idna__get_uts46instance.invoke_static_obj_i32(options)
  match value {
    None => None
    Some(obj) => Some(IDNA::from_jobject(obj))
  }
}

///|
let m_idna__label_to_ascii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA", b"labelToASCII", b"(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#labelToASCII(java.lang.CharSequence,%20java.lang.StringBuilder,%20android.icu.text.IDNA.Info)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @JavaLang.IsStringBuilder,
  T2 : IsIDNA_Info,
] IDNA::label_to_ascii(
  self : IDNA,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuilder? {
  let args = m_idna__label_to_ascii.borrow_args(3)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_idna_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_idna__label_to_ascii.invoke_obj(self.0, args)
  m_idna__label_to_ascii.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

///|
let m_idna__label_to_unicode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA", b"labelToUnicode", b"(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#labelToUnicode(java.lang.CharSequence,%20java.lang.StringBuilder,%20android.icu.text.IDNA.Info)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @JavaLang.IsStringBuilder,
  T2 : IsIDNA_Info,
] IDNA::label_to_unicode(
  self : IDNA,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuilder? {
  let args = m_idna__label_to_unicode.borrow_args(3)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_idna_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_idna__label_to_unicode.invoke_obj(self.0, args)
  m_idna__label_to_unicode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

///|
let m_idna__name_to_ascii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA", b"nameToASCII", b"(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#nameToASCII(java.lang.CharSequence,%20java.lang.StringBuilder,%20android.icu.text.IDNA.Info)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @JavaLang.IsStringBuilder,
  T2 : IsIDNA_Info,
] IDNA::name_to_ascii(
  self : IDNA,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuilder? {
  let args = m_idna__name_to_ascii.borrow_args(3)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_idna_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_idna__name_to_ascii.invoke_obj(self.0, args)
  m_idna__name_to_ascii.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

///|
let m_idna__name_to_unicode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA", b"nameToUnicode", b"(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA#nameToUnicode(java.lang.CharSequence,%20java.lang.StringBuilder,%20android.icu.text.IDNA.Info)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @JavaLang.IsStringBuilder,
  T2 : IsIDNA_Info,
] IDNA::name_to_unicode(
  self : IDNA,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuilder? {
  let args = m_idna__name_to_unicode.borrow_args(3)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_idna_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_idna__name_to_unicode.invoke_obj(self.0, args)
  m_idna__name_to_unicode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IDNA::cast(obj : T) -> IDNA? {
  @JniRuntime.cast(obj.as_jobject())
}
