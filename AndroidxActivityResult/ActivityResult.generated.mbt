///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult>
/// java: androidx.activity.result.ActivityResult
pub struct ActivityResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResult with fn from_jobject(obj) {
  ActivityResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResult with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResult")
}

///|
pub impl Eq for ActivityResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResult with Eq::{equal, not_equal}

///|
pub extend ActivityResult with Hash::{hash_combine, hash}

///|
pub extend ActivityResult with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResult {
  fn as_activity_result(Self) -> ActivityResult
}

///|
pub impl IsActivityResult for ActivityResult with fn as_activity_result(self) {
  self
}

///|
pub extend ActivityResult with IsActivityResult::{as_activity_result}

///|
pub impl @AndroidOs.IsParcelable for ActivityResult with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityResult with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ActivityResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResult with @JavaLang.IsObject::{as_object}

///|
let f_activity_result__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/ActivityResult", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/activity/result/ActivityResult;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#CREATOR>
pub fn ActivityResult::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_result__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_activity_result__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/ActivityResult", b"Companion", b"Landroidx/activity/result/ActivityResult$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#Companion>
pub fn ActivityResult::get_companion() -> ActivityResult_Companion {
  match f_activity_result__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResult_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResult_Companion::from_jobject(obj)
  }
}

///|
let m_activity_result__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"getData", b"()Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#getData()>
pub fn ActivityResult::data(self : ActivityResult) -> @AndroidContent.Intent? {
  let value = m_activity_result__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_activity_result__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#describeContents()>
pub fn ActivityResult::describe_contents(self : ActivityResult) -> Int32 {
  let value = m_activity_result__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_activity_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#ActivityResult(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityResult::new(
  parcel : T,
) -> ActivityResult {
  let made = m_activity_result__new.invoke_new_obj(
    parcel.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ActivityResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_result__new_int_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"<init>", b"(ILandroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#ActivityResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResult::new_int_intent(
  result_code : Int32,
  data : T?,
) -> ActivityResult {
  let args = m_activity_result__new_int_intent.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_activity_result__new_int_intent.invoke_new(args)
  m_activity_result__new_int_intent.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActivityResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_result__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"getResultCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#getResultCode()>
pub fn ActivityResult::result_code(self : ActivityResult) -> Int32 {
  let value = m_activity_result__result_code.invoke_i32_0(self.0)
  value
}

///|
let m_activity_result__result_code_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"resultCodeToString", b"(I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#resultCodeToString(int)>
pub fn ActivityResult::result_code_to_string(result_code : Int32) -> String {
  let value = m_activity_result__result_code_to_string.invoke_static_string_i32(
    result_code,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_activity_result__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#toString()>
pub fn ActivityResult::to_string_(self : ActivityResult) -> String {
  let value = m_activity_result__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_activity_result__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResult", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityResult::write_to_parcel(
  self : ActivityResult,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_result__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResult::cast(
  obj : T,
) -> ActivityResult? {
  @JniRuntime.cast(obj.as_jobject())
}
