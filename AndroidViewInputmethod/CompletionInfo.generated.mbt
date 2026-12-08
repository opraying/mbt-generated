///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo>
/// java: android.view.inputmethod.CompletionInfo
pub struct CompletionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompletionInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompletionInfo with fn from_jobject(obj) {
  CompletionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompletionInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/CompletionInfo")
}

///|
pub impl Eq for CompletionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CompletionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompletionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompletionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompletionInfo with Eq::{equal, not_equal}

///|
pub extend CompletionInfo with Hash::{hash_combine, hash}

///|
pub extend CompletionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for CompletionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CompletionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompletionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompletionInfo {
  fn as_completion_info(Self) -> CompletionInfo
}

///|
pub impl IsCompletionInfo for CompletionInfo with fn as_completion_info(self) {
  self
}

///|
pub extend CompletionInfo with IsCompletionInfo::{as_completion_info}

///|
pub impl @AndroidOs.IsParcelable for CompletionInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CompletionInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CompletionInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompletionInfo with @JavaLang.IsObject::{as_object}

///|
let f_completion_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/CompletionInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/CompletionInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#CREATOR>
pub fn CompletionInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_completion_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_completion_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#describeContents()>
pub fn CompletionInfo::describe_contents(self : CompletionInfo) -> Int32 {
  let value = m_completion_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_completion_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"getId", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#getId()>
pub fn CompletionInfo::id(self : CompletionInfo) -> Int64 {
  let value = m_completion_info__id.invoke_i64_0(self.0)
  value
}

///|
let m_completion_info__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#getLabel()>
pub fn CompletionInfo::label(self : CompletionInfo) -> @JavaLang.CharSequence? {
  let value = m_completion_info__label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_completion_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"<init>", b"(JILjava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#CompletionInfo(long,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CompletionInfo::new(
  id : Int64,
  index : Int32,
  text : T,
) -> CompletionInfo {
  let args = m_completion_info__new.borrow_args(3)
  args.set_i64(0, id)
  args.set_i32(1, index)
  let held2 = text.to_char_sequence()
  args.set_obj(2, held2)
  let made = m_completion_info__new.invoke_new(args)
  m_completion_info__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => CompletionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CompletionInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_completion_info__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"<init>", b"(JILjava/lang/CharSequence;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#CompletionInfo(long,%20int,%20java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T2 : @JavaLang.ToCharSequence, T3 : @JavaLang.ToCharSequence] CompletionInfo::new_char_sequence(
  id : Int64,
  index : Int32,
  text : T2,
  label : T3,
) -> CompletionInfo {
  let args = m_completion_info__new_char_sequence.borrow_args(4)
  args.set_i64(0, id)
  args.set_i32(1, index)
  let held2 = text.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = label.to_char_sequence()
  args.set_obj(3, held3)
  let made = m_completion_info__new_char_sequence.invoke_new(args)
  m_completion_info__new_char_sequence.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => CompletionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CompletionInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_completion_info__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"getPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#getPosition()>
pub fn CompletionInfo::position(self : CompletionInfo) -> Int32 {
  let value = m_completion_info__position.invoke_i32_0(self.0)
  value
}

///|
let m_completion_info__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#getText()>
pub fn CompletionInfo::text(self : CompletionInfo) -> @JavaLang.CharSequence? {
  let value = m_completion_info__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_completion_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#toString()>
pub fn CompletionInfo::to_string_(self : CompletionInfo) -> String? {
  let value = m_completion_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_completion_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CompletionInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CompletionInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CompletionInfo::write_to_parcel(
  self : CompletionInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_completion_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CompletionInfo::cast(
  obj : T,
) -> CompletionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
