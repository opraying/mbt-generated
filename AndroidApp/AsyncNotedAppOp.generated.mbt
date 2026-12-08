///|
/// When an `AppOpsManager#noteOp(String, int, String, String, String) app-op is noted` and the app the app-op is noted for has a `AppOpsManager.OnOpNotedCallback` registered the note-event
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp>
/// java: android.app.AsyncNotedAppOp
pub struct AsyncNotedAppOp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncNotedAppOp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncNotedAppOp with fn from_jobject(obj) {
  AsyncNotedAppOp(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncNotedAppOp with fn static_class_name() {
  Some(b"android/app/AsyncNotedAppOp")
}

///|
pub impl Eq for AsyncNotedAppOp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncNotedAppOp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncNotedAppOp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncNotedAppOp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncNotedAppOp with Eq::{equal, not_equal}

///|
pub extend AsyncNotedAppOp with Hash::{hash_combine, hash}

///|
pub extend AsyncNotedAppOp with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncNotedAppOp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncNotedAppOp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncNotedAppOp with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncNotedAppOp {
  fn as_async_noted_app_op(Self) -> AsyncNotedAppOp
}

///|
pub impl IsAsyncNotedAppOp for AsyncNotedAppOp with fn as_async_noted_app_op(
  self,
) {
  self
}

///|
pub extend AsyncNotedAppOp with IsAsyncNotedAppOp::{as_async_noted_app_op}

///|
pub impl @AndroidOs.IsParcelable for AsyncNotedAppOp with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AsyncNotedAppOp with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AsyncNotedAppOp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncNotedAppOp with @JavaLang.IsObject::{as_object}

///|
let f_async_noted_app_op__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/AsyncNotedAppOp", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/AsyncNotedAppOp;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#CREATOR>
pub fn AsyncNotedAppOp::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_async_noted_app_op__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AsyncNotedAppOp::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"getAttributionTag", b"()Ljava/lang/String;",
  false,
)

///|
/// `android.content.Context#createAttributionContext attribution tag`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#getAttributionTag()>
pub fn AsyncNotedAppOp::attribution_tag(
  self : AsyncNotedAppOp,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__attribution_tag.invoke_string_0(self.0)
  value
}

///|
pub fn AsyncNotedAppOp::attribution_tag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#describeContents()>
pub fn AsyncNotedAppOp::describe_contents(
  self : AsyncNotedAppOp,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AsyncNotedAppOp::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncNotedAppOp::equals(
  self : AsyncNotedAppOp,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_async_noted_app_op__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn AsyncNotedAppOp::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#hashCode()>
pub fn AsyncNotedAppOp::hash_code(
  self : AsyncNotedAppOp,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AsyncNotedAppOp::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Message associated with the noteOp.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#getMessage()>
pub fn AsyncNotedAppOp::message(
  self : AsyncNotedAppOp,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__message.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn AsyncNotedAppOp::message_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__noting_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"getNotingUid", b"()I", false,
)

///|
/// Uid that noted the op
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#getNotingUid()>
pub fn AsyncNotedAppOp::noting_uid(
  self : AsyncNotedAppOp,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__noting_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn AsyncNotedAppOp::noting_uid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"getOp", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#getOp()>
pub fn AsyncNotedAppOp::op(
  self : AsyncNotedAppOp,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__op.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn AsyncNotedAppOp::op_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"getTime", b"()J", false,
)

///|
/// Milliseconds since epoch when the op was noted
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#getTime()>
pub fn AsyncNotedAppOp::time(
  self : AsyncNotedAppOp,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__time.invoke_i64_0(self.0)
  value
}

///|
pub fn AsyncNotedAppOp::time_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#toString()>
pub fn AsyncNotedAppOp::to_string_(
  self : AsyncNotedAppOp,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_async_noted_app_op__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AsyncNotedAppOp::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_async_noted_app_op__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AsyncNotedAppOp", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AsyncNotedAppOp#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AsyncNotedAppOp::write_to_parcel(
  self : AsyncNotedAppOp,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_async_noted_app_op__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AsyncNotedAppOp::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncNotedAppOp::cast(
  obj : T,
) -> AsyncNotedAppOp? {
  @JniRuntime.cast(obj.as_jobject())
}
