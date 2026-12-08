///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo>
/// java: android.view.inputmethod.CorrectionInfo
pub struct CorrectionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CorrectionInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CorrectionInfo with fn from_jobject(obj) {
  CorrectionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for CorrectionInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/CorrectionInfo")
}

///|
pub impl Eq for CorrectionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CorrectionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CorrectionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CorrectionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CorrectionInfo with Eq::{equal, not_equal}

///|
pub extend CorrectionInfo with Hash::{hash_combine, hash}

///|
pub extend CorrectionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for CorrectionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CorrectionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CorrectionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsCorrectionInfo {
  fn as_correction_info(Self) -> CorrectionInfo
}

///|
pub impl IsCorrectionInfo for CorrectionInfo with fn as_correction_info(self) {
  self
}

///|
pub extend CorrectionInfo with IsCorrectionInfo::{as_correction_info}

///|
pub impl @AndroidOs.IsParcelable for CorrectionInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CorrectionInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CorrectionInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CorrectionInfo with @JavaLang.IsObject::{as_object}

///|
let f_correction_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/CorrectionInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#CREATOR>
pub fn CorrectionInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_correction_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_correction_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#describeContents()>
pub fn CorrectionInfo::describe_contents(self : CorrectionInfo) -> Int32 {
  let value = m_correction_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_correction_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"<init>", b"(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#CorrectionInfo(int,%20java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @JavaLang.ToCharSequence] CorrectionInfo::new(
  offset : Int32,
  old_text : T1,
  new_text : T2,
) -> CorrectionInfo {
  let args = m_correction_info__new.borrow_args(3)
  args.set_i32(0, offset)
  let held1 = old_text.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = new_text.to_char_sequence()
  args.set_obj(2, held2)
  let made = m_correction_info__new.invoke_new(args)
  m_correction_info__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => CorrectionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CorrectionInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_correction_info__new_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"getNewText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#getNewText()>
pub fn CorrectionInfo::new_text(
  self : CorrectionInfo,
) -> @JavaLang.CharSequence? {
  let value = m_correction_info__new_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_correction_info__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"getOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#getOffset()>
pub fn CorrectionInfo::offset(self : CorrectionInfo) -> Int32 {
  let value = m_correction_info__offset.invoke_i32_0(self.0)
  value
}

///|
let m_correction_info__old_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"getOldText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#getOldText()>
pub fn CorrectionInfo::old_text(
  self : CorrectionInfo,
) -> @JavaLang.CharSequence? {
  let value = m_correction_info__old_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_correction_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#toString()>
pub fn CorrectionInfo::to_string_(self : CorrectionInfo) -> String? {
  let value = m_correction_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_correction_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CorrectionInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CorrectionInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CorrectionInfo::write_to_parcel(
  self : CorrectionInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_correction_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CorrectionInfo::cast(
  obj : T,
) -> CorrectionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
