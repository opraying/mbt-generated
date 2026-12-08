///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType>
/// java: android.location.GnssSignalType
pub struct GnssSignalType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssSignalType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssSignalType with fn from_jobject(obj) {
  GnssSignalType(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssSignalType with fn static_class_name() {
  Some(b"android/location/GnssSignalType")
}

///|
pub impl Eq for GnssSignalType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssSignalType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssSignalType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssSignalType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssSignalType with Eq::{equal, not_equal}

///|
pub extend GnssSignalType with Hash::{hash_combine, hash}

///|
pub extend GnssSignalType with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssSignalType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssSignalType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssSignalType with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssSignalType {
  fn as_gnss_signal_type(Self) -> GnssSignalType
}

///|
pub impl IsGnssSignalType for GnssSignalType with fn as_gnss_signal_type(self) {
  self
}

///|
pub extend GnssSignalType with IsGnssSignalType::{as_gnss_signal_type}

///|
pub impl @AndroidOs.IsParcelable for GnssSignalType with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssSignalType with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssSignalType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssSignalType with @JavaLang.IsObject::{as_object}

///|
let f_gnss_signal_type__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssSignalType", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssSignalType;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#CREATOR>
pub fn GnssSignalType::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_gnss_signal_type__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssSignalType::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"getCarrierFrequencyHz", b"()D", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#getCarrierFrequencyHz()>
pub fn GnssSignalType::carrier_frequency_hz(
  self : GnssSignalType,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_signal_type__carrier_frequency_hz.invoke_f64_0(self.0)
  value
}

///|
pub fn GnssSignalType::carrier_frequency_hz_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__code_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"getCodeType", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#getCodeType()>
pub fn GnssSignalType::code_type(
  self : GnssSignalType,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_signal_type__code_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn GnssSignalType::code_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__constellation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"getConstellationType", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#getConstellationType()>
pub fn GnssSignalType::constellation_type(
  self : GnssSignalType,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_signal_type__constellation_type.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssSignalType::constellation_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"create", b"(IDLjava/lang/String;)Landroid/location/GnssSignalType;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#create(int,%20double,%20java.lang.String)>
pub fn GnssSignalType::create(
  constellation_type : Int32,
  carrier_frequency_hz : Double,
  code_type : String,
) -> GnssSignalType raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_signal_type__create.borrow_args(3)
  args.set_i32(0, constellation_type)
  args.set_f64(1, carrier_frequency_hz)
  args.set_string(2, code_type)
  let value = m_gnss_signal_type__create.invoke_static_obj(args)
  args.drop_locals()
  m_gnss_signal_type__create.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssSignalType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssSignalType::from_jobject(obj)
  }
}

///|
pub fn GnssSignalType::create_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#describeContents()>
pub fn GnssSignalType::describe_contents(
  self : GnssSignalType,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_signal_type__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssSignalType::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssSignalType::equals(
  self : GnssSignalType,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_gnss_signal_type__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn GnssSignalType::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#hashCode()>
pub fn GnssSignalType::hash_code(
  self : GnssSignalType,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_signal_type__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssSignalType::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#toString()>
pub fn GnssSignalType::to_string_(
  self : GnssSignalType,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_signal_type__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn GnssSignalType::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_signal_type__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssSignalType", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssSignalType#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssSignalType::write_to_parcel(
  self : GnssSignalType,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_gnss_signal_type__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssSignalType::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssSignalType::cast(
  obj : T,
) -> GnssSignalType? {
  @JniRuntime.cast(obj.as_jobject())
}
