///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna>
/// java: android.nfc.AvailableNfcAntenna
pub struct AvailableNfcAntenna(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AvailableNfcAntenna with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AvailableNfcAntenna with fn from_jobject(
  obj,
) {
  AvailableNfcAntenna(obj)
}

///|
pub impl @JniRuntime.JavaObject for AvailableNfcAntenna with fn static_class_name() {
  Some(b"android/nfc/AvailableNfcAntenna")
}

///|
pub impl Eq for AvailableNfcAntenna with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AvailableNfcAntenna with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AvailableNfcAntenna with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AvailableNfcAntenna with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AvailableNfcAntenna with Eq::{equal, not_equal}

///|
pub extend AvailableNfcAntenna with Hash::{hash_combine, hash}

///|
pub extend AvailableNfcAntenna with Show::{output, to_string}

///|
pub impl @debug.Debug for AvailableNfcAntenna with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AvailableNfcAntenna",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AvailableNfcAntenna with @debug.Debug::{to_repr}

///|
pub(open) trait IsAvailableNfcAntenna {
  fn as_available_nfc_antenna(Self) -> AvailableNfcAntenna
}

///|
pub impl IsAvailableNfcAntenna for AvailableNfcAntenna with fn as_available_nfc_antenna(
  self,
) {
  self
}

///|
pub extend AvailableNfcAntenna with IsAvailableNfcAntenna::{
  as_available_nfc_antenna,
}

///|
pub impl @AndroidOs.IsParcelable for AvailableNfcAntenna with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AvailableNfcAntenna with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AvailableNfcAntenna with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AvailableNfcAntenna with @JavaLang.IsObject::{as_object}

///|
let f_available_nfc_antenna__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/AvailableNfcAntenna", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/nfc/AvailableNfcAntenna;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#CREATOR>
pub fn AvailableNfcAntenna::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_available_nfc_antenna__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AvailableNfcAntenna::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#describeContents()>
pub fn AvailableNfcAntenna::describe_contents(
  self : AvailableNfcAntenna,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_available_nfc_antenna__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AvailableNfcAntenna::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AvailableNfcAntenna::equals(
  self : AvailableNfcAntenna,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_available_nfc_antenna__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn AvailableNfcAntenna::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#hashCode()>
pub fn AvailableNfcAntenna::hash_code(
  self : AvailableNfcAntenna,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_available_nfc_antenna__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AvailableNfcAntenna::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__location_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"getLocationX", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#getLocationX()>
pub fn AvailableNfcAntenna::location_x(
  self : AvailableNfcAntenna,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_available_nfc_antenna__location_x.invoke_i32_0(self.0)
  value
}

///|
pub fn AvailableNfcAntenna::location_x_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__location_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"getLocationY", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#getLocationY()>
pub fn AvailableNfcAntenna::location_y(
  self : AvailableNfcAntenna,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_available_nfc_antenna__location_y.invoke_i32_0(self.0)
  value
}

///|
pub fn AvailableNfcAntenna::location_y_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"<init>", b"(II)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#AvailableNfcAntenna(int,%20int)>
pub fn AvailableNfcAntenna::new(
  location_x : Int32,
  location_y : Int32,
) -> AvailableNfcAntenna raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_available_nfc_antenna__new.borrow_args(2)
  args.set_i32(0, location_x)
  args.set_i32(1, location_y)
  let made = m_available_nfc_antenna__new.invoke_new(args)
  m_available_nfc_antenna__new.release_args()
  match made {
    Some(obj) => AvailableNfcAntenna::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AvailableNfcAntenna::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AvailableNfcAntenna::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#toString()>
pub fn AvailableNfcAntenna::to_string_(
  self : AvailableNfcAntenna,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_available_nfc_antenna__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AvailableNfcAntenna::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_available_nfc_antenna__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/AvailableNfcAntenna", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/AvailableNfcAntenna#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AvailableNfcAntenna::write_to_parcel(
  self : AvailableNfcAntenna,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_available_nfc_antenna__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AvailableNfcAntenna::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AvailableNfcAntenna::cast(
  obj : T,
) -> AvailableNfcAntenna? {
  @JniRuntime.cast(obj.as_jobject())
}
