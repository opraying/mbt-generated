///|
/// A class allowing apps handling the `ConnectivityManager#ACTION_CAPTIVE_PORTAL_SIGN_IN` activity to indicate to the system different outcomes of captive portal sign in.
/// Docs: <https://developer.android.com/reference/android/net/CaptivePortal>
/// java: android.net.CaptivePortal
pub struct CaptivePortal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptivePortal with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptivePortal with fn from_jobject(obj) {
  CaptivePortal(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptivePortal with fn static_class_name() {
  Some(b"android/net/CaptivePortal")
}

///|
pub impl Eq for CaptivePortal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptivePortal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptivePortal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptivePortal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptivePortal with Eq::{equal, not_equal}

///|
pub extend CaptivePortal with Hash::{hash_combine, hash}

///|
pub extend CaptivePortal with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptivePortal with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptivePortal",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptivePortal with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptivePortal {
  fn as_captive_portal(Self) -> CaptivePortal
}

///|
pub impl IsCaptivePortal for CaptivePortal with fn as_captive_portal(self) {
  self
}

///|
pub extend CaptivePortal with IsCaptivePortal::{as_captive_portal}

///|
pub impl @AndroidOs.IsParcelable for CaptivePortal with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CaptivePortal with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CaptivePortal with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptivePortal with @JavaLang.IsObject::{as_object}

///|
let f_captive_portal__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/CaptivePortal", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/CaptivePortal;>;
/// Docs: <https://developer.android.com/reference/android/net/CaptivePortal#CREATOR>
pub fn CaptivePortal::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_captive_portal__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_captive_portal__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/CaptivePortal", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/CaptivePortal#describeContents()>
pub fn CaptivePortal::describe_contents(self : CaptivePortal) -> Int32 {
  let value = m_captive_portal__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_captive_portal__ignore_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/CaptivePortal", b"ignoreNetwork", b"()V", false,
)

///|
/// Indicate to the system that the user does not want to pursue signing in to the captive portal and the system should continue to prefer other networks without captive portals for use
/// Docs: <https://developer.android.com/reference/android/net/CaptivePortal#ignoreNetwork()>
pub fn CaptivePortal::ignore_network(self : CaptivePortal) -> Unit {
  m_captive_portal__ignore_network.invoke_void_0(self.0)
}

///|
let m_captive_portal__report_captive_portal_dismissed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/CaptivePortal", b"reportCaptivePortalDismissed", b"()V", false,
)

///|
/// Indicate to the system that the captive portal has been dismissed.
/// Docs: <https://developer.android.com/reference/android/net/CaptivePortal#reportCaptivePortalDismissed()>
pub fn CaptivePortal::report_captive_portal_dismissed(
  self : CaptivePortal,
) -> Unit {
  m_captive_portal__report_captive_portal_dismissed.invoke_void_0(self.0)
}

///|
let m_captive_portal__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/CaptivePortal", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/CaptivePortal#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CaptivePortal::write_to_parcel(
  self : CaptivePortal,
  out : T,
  flags : Int32,
) -> Unit {
  m_captive_portal__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptivePortal::cast(
  obj : T,
) -> CaptivePortal? {
  @JniRuntime.cast(obj.as_jobject())
}
