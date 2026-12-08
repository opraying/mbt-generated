///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder>
/// java: android.content.pm.PackageInstaller$PreapprovalDetails$Builder
pub struct PackageInstaller_PreapprovalDetails_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_PreapprovalDetails_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_PreapprovalDetails_Builder with fn from_jobject(
  obj,
) {
  PackageInstaller_PreapprovalDetails_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_PreapprovalDetails_Builder with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder")
}

///|
pub impl Eq for PackageInstaller_PreapprovalDetails_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_PreapprovalDetails_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_PreapprovalDetails_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PackageInstaller_PreapprovalDetails_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageInstaller_PreapprovalDetails_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPackageInstaller_PreapprovalDetails_Builder {
  fn as_package_installer_preapproval_details_builder(Self) -> PackageInstaller_PreapprovalDetails_Builder
}

///|
pub impl IsPackageInstaller_PreapprovalDetails_Builder for PackageInstaller_PreapprovalDetails_Builder with fn as_package_installer_preapproval_details_builder(
  self,
) {
  self
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with IsPackageInstaller_PreapprovalDetails_Builder::{
  as_package_installer_preapproval_details_builder,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_PreapprovalDetails_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_PreapprovalDetails_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_package_installer_preapproval_details_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder", b"build", b"()Landroid/content/pm/PackageInstaller$PreapprovalDetails;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder#build()>
pub fn PackageInstaller_PreapprovalDetails_Builder::build(
  self : PackageInstaller_PreapprovalDetails_Builder,
) -> PackageInstaller_PreapprovalDetails raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_PreapprovalDetails::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_PreapprovalDetails::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder#Builder()>
pub fn PackageInstaller_PreapprovalDetails_Builder::new() -> PackageInstaller_PreapprovalDetails_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_package_installer_preapproval_details_builder__new.invoke_new_0()
  match made {
    Some(obj) => PackageInstaller_PreapprovalDetails_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_PreapprovalDetails_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder", b"setIcon",
  b"(Landroid/graphics/Bitmap;)Landroid/content/pm/PackageInstaller$PreapprovalDetails$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder#setIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] PackageInstaller_PreapprovalDetails_Builder::set_icon(
  self : PackageInstaller_PreapprovalDetails_Builder,
  value : T,
) -> PackageInstaller_PreapprovalDetails_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details_builder__set_icon.invoke_obj_obj(
    self.0,
    value.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_PreapprovalDetails_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_PreapprovalDetails_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails_Builder::set_icon_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details_builder__set_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder", b"setLabel",
  b"(Ljava/lang/CharSequence;)Landroid/content/pm/PackageInstaller$PreapprovalDetails$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder#setLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PackageInstaller_PreapprovalDetails_Builder::set_label(
  self : PackageInstaller_PreapprovalDetails_Builder,
  value : T,
) -> PackageInstaller_PreapprovalDetails_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details_builder__set_label.invoke_obj_obj(
    self.0,
    value.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_PreapprovalDetails_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_PreapprovalDetails_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails_Builder::set_label_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details_builder__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder", b"setLocale",
  b"(Landroid/icu/util/ULocale;)Landroid/content/pm/PackageInstaller$PreapprovalDetails$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder#setLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] PackageInstaller_PreapprovalDetails_Builder::set_locale(
  self : PackageInstaller_PreapprovalDetails_Builder,
  value : T,
) -> PackageInstaller_PreapprovalDetails_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_preapproval_details_builder__set_locale.invoke_obj_obj(
    self.0,
    value.as_u_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_PreapprovalDetails_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_PreapprovalDetails_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails_Builder::set_locale_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_preapproval_details_builder__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$PreapprovalDetails$Builder", b"setPackageName",
  b"(Ljava/lang/String;)Landroid/content/pm/PackageInstaller$PreapprovalDetails$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.PreapprovalDetails.Builder#setPackageName(java.lang.String)>
pub fn PackageInstaller_PreapprovalDetails_Builder::set_package_name(
  self : PackageInstaller_PreapprovalDetails_Builder,
  value : String,
) -> PackageInstaller_PreapprovalDetails_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer_preapproval_details_builder__set_package_name.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_package_installer_preapproval_details_builder__set_package_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_installer_preapproval_details_builder__set_package_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_PreapprovalDetails_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_PreapprovalDetails_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_PreapprovalDetails_Builder::set_package_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_PreapprovalDetails_Builder::cast(
  obj : T,
) -> PackageInstaller_PreapprovalDetails_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
