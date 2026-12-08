///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails>
/// java: android.content.pm.PackageInstaller$PreapprovalDetails
pub struct PackageInstaller_PreapprovalDetails(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_PreapprovalDetails with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_PreapprovalDetails with fn from_jobject(
  obj,
) {
  PackageInstaller_PreapprovalDetails(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_PreapprovalDetails with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$PreapprovalDetails")
}

///|
pub impl Eq for PackageInstaller_PreapprovalDetails with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_PreapprovalDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_PreapprovalDetails with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_PreapprovalDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_PreapprovalDetails with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_PreapprovalDetails with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_PreapprovalDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_PreapprovalDetails with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageInstaller_PreapprovalDetails",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_PreapprovalDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_PreapprovalDetails {
  fn as_package_installer_preapproval_details(Self) -> PackageInstaller_PreapprovalDetails
}

///|
pub impl IsPackageInstaller_PreapprovalDetails for PackageInstaller_PreapprovalDetails with fn as_package_installer_preapproval_details(
  self,
) {
  self
}

///|
pub extend PackageInstaller_PreapprovalDetails with IsPackageInstaller_PreapprovalDetails::{
  as_package_installer_preapproval_details,
}

///|
pub impl @AndroidOs.IsParcelable for PackageInstaller_PreapprovalDetails with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_PreapprovalDetails with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_PreapprovalDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_PreapprovalDetails with @JavaLang.IsObject::{
  as_object,
}

///|
let f_package_installer_preapproval_details__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageInstaller$PreapprovalDetails;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#CREATOR>
pub fn PackageInstaller_PreapprovalDetails::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_package_installer_preapproval_details__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#describeContents()>
pub fn PackageInstaller_PreapprovalDetails::describe_contents(
  self : PackageInstaller_PreapprovalDetails,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_PreapprovalDetails::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"getIcon", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#getIcon()>
pub fn PackageInstaller_PreapprovalDetails::icon(
  self : PackageInstaller_PreapprovalDetails,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails::icon_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#getLabel()>
pub fn PackageInstaller_PreapprovalDetails::label(
  self : PackageInstaller_PreapprovalDetails,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details__label.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails::label_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"getLocale", b"()Landroid/icu/util/ULocale;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#getLocale()>
pub fn PackageInstaller_PreapprovalDetails::locale(
  self : PackageInstaller_PreapprovalDetails,
) -> @AndroidIcuUtil.ULocale raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details__locale.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidIcuUtil.ULocale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidIcuUtil.ULocale::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails::locale_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#getPackageName()>
pub fn PackageInstaller_PreapprovalDetails::package_name(
  self : PackageInstaller_PreapprovalDetails,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details__package_name.invoke_string_0(
    self.0,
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
pub fn PackageInstaller_PreapprovalDetails::package_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#toString()>
pub fn PackageInstaller_PreapprovalDetails::to_string_(
  self : PackageInstaller_PreapprovalDetails,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_PreapprovalDetails::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageInstaller_PreapprovalDetails::write_to_parcel(
  self : PackageInstaller_PreapprovalDetails,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_preapproval_details__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PackageInstaller_PreapprovalDetails::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_PreapprovalDetails::cast(
  obj : T,
) -> PackageInstaller_PreapprovalDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
