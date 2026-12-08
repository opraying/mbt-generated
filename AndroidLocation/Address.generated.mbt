///|
/// Docs: <https://developer.android.com/reference/android/location/Address>
/// java: android.location.Address
pub struct Address(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Address with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Address with fn from_jobject(obj) {
  Address(obj)
}

///|
pub impl @JniRuntime.JavaObject for Address with fn static_class_name() {
  Some(b"android/location/Address")
}

///|
pub impl Eq for Address with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Address with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Address with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Address with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Address with Eq::{equal, not_equal}

///|
pub extend Address with Hash::{hash_combine, hash}

///|
pub extend Address with Show::{output, to_string}

///|
pub impl @debug.Debug for Address with fn to_repr(self) {
  @debug.Repr::opaque_("Address", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Address with @debug.Debug::{to_repr}

///|
pub(open) trait IsAddress {
  fn as_address(Self) -> Address
}

///|
pub impl IsAddress for Address with fn as_address(self) {
  self
}

///|
pub extend Address with IsAddress::{as_address}

///|
pub impl @AndroidOs.IsParcelable for Address with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Address with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Address with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Address with @JavaLang.IsObject::{as_object}

///|
let f_address__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/Address", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/Address;>;
/// Docs: <https://developer.android.com/reference/android/location/Address#CREATOR>
pub fn Address::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_address__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_address__admin_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getAdminArea", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getAdminArea()>
pub fn Address::admin_area(self : Address) -> String? {
  let value = m_address__admin_area.invoke_string_0(self.0)
  value
}

///|
let m_address__clear_latitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"clearLatitude", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#clearLatitude()>
pub fn Address::clear_latitude(self : Address) -> Unit {
  m_address__clear_latitude.invoke_void_0(self.0)
}

///|
let m_address__clear_longitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"clearLongitude", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#clearLongitude()>
pub fn Address::clear_longitude(self : Address) -> Unit {
  m_address__clear_longitude.invoke_void_0(self.0)
}

///|
let m_address__country_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getCountryCode", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getCountryCode()>
pub fn Address::country_code(self : Address) -> String? {
  let value = m_address__country_code.invoke_string_0(self.0)
  value
}

///|
let m_address__country_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getCountryName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getCountryName()>
pub fn Address::country_name(self : Address) -> String? {
  let value = m_address__country_name.invoke_string_0(self.0)
  value
}

///|
let m_address__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#describeContents()>
pub fn Address::describe_contents(self : Address) -> Int32 {
  let value = m_address__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_address__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getExtras()>
pub fn Address::extras(self : Address) -> @AndroidOs.Bundle? {
  let value = m_address__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_address__feature_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getFeatureName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getFeatureName()>
pub fn Address::feature_name(self : Address) -> String? {
  let value = m_address__feature_name.invoke_string_0(self.0)
  value
}

///|
let m_address__get_address_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getAddressLine", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getAddressLine(int)>
pub fn Address::get_address_line(self : Address, index : Int32) -> String? {
  let value = m_address__get_address_line.invoke_string_i32(self.0, index)
  value
}

///|
let m_address__has_latitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"hasLatitude", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#hasLatitude()>
pub fn Address::has_latitude(self : Address) -> Bool {
  let value = m_address__has_latitude.invoke_bool_0(self.0)
  value
}

///|
let m_address__has_longitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"hasLongitude", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#hasLongitude()>
pub fn Address::has_longitude(self : Address) -> Bool {
  let value = m_address__has_longitude.invoke_bool_0(self.0)
  value
}

///|
let m_address__latitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getLatitude", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getLatitude()>
pub fn Address::latitude(self : Address) -> Double {
  let value = m_address__latitude.invoke_f64_0(self.0)
  value
}

///|
let m_address__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getLocale()>
pub fn Address::locale(self : Address) -> @JavaUtil.Locale? {
  let value = m_address__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_address__locality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getLocality", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getLocality()>
pub fn Address::locality(self : Address) -> String? {
  let value = m_address__locality.invoke_string_0(self.0)
  value
}

///|
let m_address__longitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getLongitude", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getLongitude()>
pub fn Address::longitude(self : Address) -> Double {
  let value = m_address__longitude.invoke_f64_0(self.0)
  value
}

///|
let m_address__max_address_line_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getMaxAddressLineIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getMaxAddressLineIndex()>
pub fn Address::max_address_line_index(self : Address) -> Int32 {
  let value = m_address__max_address_line_index.invoke_i32_0(self.0)
  value
}

///|
let m_address__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#Address(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Address::new(locale : T) -> Address {
  let made = m_address__new.invoke_new_obj(locale.as_locale().as_jobject())
  match made {
    Some(obj) => Address::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Address::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_address__phone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getPhone", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getPhone()>
pub fn Address::phone(self : Address) -> String? {
  let value = m_address__phone.invoke_string_0(self.0)
  value
}

///|
let m_address__postal_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getPostalCode", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getPostalCode()>
pub fn Address::postal_code(self : Address) -> String? {
  let value = m_address__postal_code.invoke_string_0(self.0)
  value
}

///|
let m_address__premises : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getPremises", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getPremises()>
pub fn Address::premises(self : Address) -> String? {
  let value = m_address__premises.invoke_string_0(self.0)
  value
}

///|
let m_address__set_address_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setAddressLine", b"(ILjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setAddressLine(int,%20java.lang.String)>
pub fn Address::set_address_line(
  self : Address,
  index : Int32,
  line : String,
) -> Unit {
  let args = m_address__set_address_line.borrow_args(2)
  args.set_i32(0, index)
  args.set_string(1, line)
  m_address__set_address_line.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_address_line.release_args()
}

///|
let m_address__set_admin_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setAdminArea", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setAdminArea(java.lang.String)>
pub fn Address::set_admin_area(self : Address, admin_area : String) -> Unit {
  let args = m_address__set_admin_area.borrow_args(1)
  args.set_string(0, admin_area)
  m_address__set_admin_area.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_admin_area.release_args()
}

///|
let m_address__set_country_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setCountryCode", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setCountryCode(java.lang.String)>
pub fn Address::set_country_code(self : Address, country_code : String) -> Unit {
  let args = m_address__set_country_code.borrow_args(1)
  args.set_string(0, country_code)
  m_address__set_country_code.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_country_code.release_args()
}

///|
let m_address__set_country_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setCountryName", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setCountryName(java.lang.String)>
pub fn Address::set_country_name(self : Address, country_name : String) -> Unit {
  let args = m_address__set_country_name.borrow_args(1)
  args.set_string(0, country_name)
  m_address__set_country_name.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_country_name.release_args()
}

///|
let m_address__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setExtras", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Address::set_extras(
  self : Address,
  extras : T,
) -> Unit {
  m_address__set_extras.invoke_void_obj(self.0, extras.as_bundle().as_jobject())
}

///|
let m_address__set_feature_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setFeatureName", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setFeatureName(java.lang.String)>
pub fn Address::set_feature_name(self : Address, feature_name : String) -> Unit {
  let args = m_address__set_feature_name.borrow_args(1)
  args.set_string(0, feature_name)
  m_address__set_feature_name.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_feature_name.release_args()
}

///|
let m_address__set_latitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setLatitude", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setLatitude(double)>
pub fn Address::set_latitude(self : Address, latitude : Double) -> Unit {
  m_address__set_latitude.invoke_void_f64(self.0, latitude)
}

///|
let m_address__set_locality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setLocality", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setLocality(java.lang.String)>
pub fn Address::set_locality(self : Address, locality : String) -> Unit {
  let args = m_address__set_locality.borrow_args(1)
  args.set_string(0, locality)
  m_address__set_locality.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_locality.release_args()
}

///|
let m_address__set_longitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setLongitude", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setLongitude(double)>
pub fn Address::set_longitude(self : Address, longitude : Double) -> Unit {
  m_address__set_longitude.invoke_void_f64(self.0, longitude)
}

///|
let m_address__set_phone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setPhone", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setPhone(java.lang.String)>
pub fn Address::set_phone(self : Address, phone : String) -> Unit {
  let args = m_address__set_phone.borrow_args(1)
  args.set_string(0, phone)
  m_address__set_phone.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_phone.release_args()
}

///|
let m_address__set_postal_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setPostalCode", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setPostalCode(java.lang.String)>
pub fn Address::set_postal_code(self : Address, postal_code : String) -> Unit {
  let args = m_address__set_postal_code.borrow_args(1)
  args.set_string(0, postal_code)
  m_address__set_postal_code.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_postal_code.release_args()
}

///|
let m_address__set_premises : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setPremises", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setPremises(java.lang.String)>
pub fn Address::set_premises(self : Address, premises : String) -> Unit {
  let args = m_address__set_premises.borrow_args(1)
  args.set_string(0, premises)
  m_address__set_premises.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_premises.release_args()
}

///|
let m_address__set_sub_admin_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setSubAdminArea", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setSubAdminArea(java.lang.String)>
pub fn Address::set_sub_admin_area(
  self : Address,
  sub_admin_area : String,
) -> Unit {
  let args = m_address__set_sub_admin_area.borrow_args(1)
  args.set_string(0, sub_admin_area)
  m_address__set_sub_admin_area.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_sub_admin_area.release_args()
}

///|
let m_address__set_sub_locality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setSubLocality", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setSubLocality(java.lang.String)>
pub fn Address::set_sub_locality(self : Address, sublocality : String) -> Unit {
  let args = m_address__set_sub_locality.borrow_args(1)
  args.set_string(0, sublocality)
  m_address__set_sub_locality.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_sub_locality.release_args()
}

///|
let m_address__set_sub_thoroughfare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setSubThoroughfare", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setSubThoroughfare(java.lang.String)>
pub fn Address::set_sub_thoroughfare(
  self : Address,
  subthoroughfare : String,
) -> Unit {
  let args = m_address__set_sub_thoroughfare.borrow_args(1)
  args.set_string(0, subthoroughfare)
  m_address__set_sub_thoroughfare.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_sub_thoroughfare.release_args()
}

///|
let m_address__set_thoroughfare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setThoroughfare", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setThoroughfare(java.lang.String)>
pub fn Address::set_thoroughfare(self : Address, thoroughfare : String) -> Unit {
  let args = m_address__set_thoroughfare.borrow_args(1)
  args.set_string(0, thoroughfare)
  m_address__set_thoroughfare.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_thoroughfare.release_args()
}

///|
let m_address__set_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"setUrl", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#setUrl(java.lang.String)>
pub fn Address::set_url(self : Address, url : String) -> Unit {
  let args = m_address__set_url.borrow_args(1)
  args.set_string(0, url)
  m_address__set_url.invoke_void(self.0, args)
  args.drop_locals()
  m_address__set_url.release_args()
}

///|
let m_address__sub_admin_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getSubAdminArea", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getSubAdminArea()>
pub fn Address::sub_admin_area(self : Address) -> String? {
  let value = m_address__sub_admin_area.invoke_string_0(self.0)
  value
}

///|
let m_address__sub_locality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getSubLocality", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getSubLocality()>
pub fn Address::sub_locality(self : Address) -> String? {
  let value = m_address__sub_locality.invoke_string_0(self.0)
  value
}

///|
let m_address__sub_thoroughfare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getSubThoroughfare", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getSubThoroughfare()>
pub fn Address::sub_thoroughfare(self : Address) -> String? {
  let value = m_address__sub_thoroughfare.invoke_string_0(self.0)
  value
}

///|
let m_address__thoroughfare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getThoroughfare", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getThoroughfare()>
pub fn Address::thoroughfare(self : Address) -> String? {
  let value = m_address__thoroughfare.invoke_string_0(self.0)
  value
}

///|
let m_address__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#toString()>
pub fn Address::to_string_(self : Address) -> String? {
  let value = m_address__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_address__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"getUrl", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#getUrl()>
pub fn Address::url(self : Address) -> String? {
  let value = m_address__url.invoke_string_0(self.0)
  value
}

///|
let m_address__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Address", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Address#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Address::write_to_parcel(
  self : Address,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_address__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Address::cast(obj : T) -> Address? {
  @JniRuntime.cast(obj.as_jobject())
}
