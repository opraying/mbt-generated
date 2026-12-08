///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/InputTransferToken>
/// java: android.window.InputTransferToken
pub struct InputTransferToken(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputTransferToken with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputTransferToken with fn from_jobject(obj) {
  InputTransferToken(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputTransferToken with fn static_class_name() {
  Some(b"android/window/InputTransferToken")
}

///|
pub impl Eq for InputTransferToken with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputTransferToken with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputTransferToken with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputTransferToken with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputTransferToken with Eq::{equal, not_equal}

///|
pub extend InputTransferToken with Hash::{hash_combine, hash}

///|
pub extend InputTransferToken with Show::{output, to_string}

///|
pub impl @debug.Debug for InputTransferToken with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputTransferToken",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputTransferToken with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputTransferToken {
  fn as_input_transfer_token(Self) -> InputTransferToken
}

///|
pub impl IsInputTransferToken for InputTransferToken with fn as_input_transfer_token(
  self,
) {
  self
}

///|
pub extend InputTransferToken with IsInputTransferToken::{
  as_input_transfer_token,
}

///|
pub impl @AndroidOs.IsParcelable for InputTransferToken with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputTransferToken with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputTransferToken with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputTransferToken with @JavaLang.IsObject::{as_object}

///|
let f_input_transfer_token__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/window/InputTransferToken", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/window/InputTransferToken;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/InputTransferToken#CREATOR>
pub fn InputTransferToken::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_input_transfer_token__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InputTransferToken::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_transfer_token__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/InputTransferToken", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/InputTransferToken#describeContents()>
pub fn InputTransferToken::describe_contents(
  self : InputTransferToken,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_input_transfer_token__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn InputTransferToken::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_transfer_token__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/InputTransferToken", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/InputTransferToken#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InputTransferToken::equals(
  self : InputTransferToken,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_input_transfer_token__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn InputTransferToken::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_transfer_token__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/InputTransferToken", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/InputTransferToken#hashCode()>
pub fn InputTransferToken::hash_code(
  self : InputTransferToken,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_input_transfer_token__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InputTransferToken::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_transfer_token__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/InputTransferToken", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/InputTransferToken#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputTransferToken::write_to_parcel(
  self : InputTransferToken,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_input_transfer_token__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InputTransferToken::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputTransferToken::cast(
  obj : T,
) -> InputTransferToken? {
  @JniRuntime.cast(obj.as_jobject())
}
