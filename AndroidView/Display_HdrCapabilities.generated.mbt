///|
/// Encapsulates the HDR capabilities of a given display.
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities>
/// java: android.view.Display$HdrCapabilities
pub struct Display_HdrCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Display_HdrCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Display_HdrCapabilities with fn from_jobject(
  obj,
) {
  Display_HdrCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for Display_HdrCapabilities with fn static_class_name() {
  Some(b"android/view/Display$HdrCapabilities")
}

///|
pub impl Eq for Display_HdrCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Display_HdrCapabilities with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Display_HdrCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Display_HdrCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Display_HdrCapabilities with Eq::{equal, not_equal}

///|
pub extend Display_HdrCapabilities with Hash::{hash_combine, hash}

///|
pub extend Display_HdrCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for Display_HdrCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Display_HdrCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Display_HdrCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplay_HdrCapabilities {
  fn as_display_hdr_capabilities(Self) -> Display_HdrCapabilities
}

///|
pub impl IsDisplay_HdrCapabilities for Display_HdrCapabilities with fn as_display_hdr_capabilities(
  self,
) {
  self
}

///|
pub extend Display_HdrCapabilities with IsDisplay_HdrCapabilities::{
  as_display_hdr_capabilities,
}

///|
pub impl @AndroidOs.IsParcelable for Display_HdrCapabilities with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Display_HdrCapabilities with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Display_HdrCapabilities with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Display_HdrCapabilities with @JavaLang.IsObject::{as_object}

///|
let f_display_hdr_capabilities__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/Display$HdrCapabilities", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/Display$HdrCapabilities;>;
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#CREATOR>
pub fn Display_HdrCapabilities::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_display_hdr_capabilities__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#HDR_TYPE_DOLBY_VISION>
pub const Display_HdrCapabilities_HDR_TYPE_DOLBY_VISION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#HDR_TYPE_HDR10>
pub const Display_HdrCapabilities_HDR_TYPE_HDR10 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#HDR_TYPE_HDR10_PLUS>
pub const Display_HdrCapabilities_HDR_TYPE_HDR10_PLUS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#HDR_TYPE_HLG>
pub const Display_HdrCapabilities_HDR_TYPE_HLG : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#HDR_TYPE_INVALID>
pub const Display_HdrCapabilities_HDR_TYPE_INVALID : Int32 = -1

///|
let f_display_hdr_capabilities__invalid_luminance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/Display$HdrCapabilities", b"INVALID_LUMINANCE", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#INVALID_LUMINANCE>
pub fn Display_HdrCapabilities::get_invalid_luminance() -> Float {
  f_display_hdr_capabilities__invalid_luminance.get_static_f32()
}

///|
let m_display_hdr_capabilities__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#describeContents()>
pub fn Display_HdrCapabilities::describe_contents(
  self : Display_HdrCapabilities,
) -> Int32 {
  let value = m_display_hdr_capabilities__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_display_hdr_capabilities__desired_max_average_luminance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"getDesiredMaxAverageLuminance", b"()F",
  false,
)

///|
/// Returns the desired content max frame-average luminance data in cd/m2 for this display.
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#getDesiredMaxAverageLuminance()>
pub fn Display_HdrCapabilities::desired_max_average_luminance(
  self : Display_HdrCapabilities,
) -> Float {
  let value = m_display_hdr_capabilities__desired_max_average_luminance.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_display_hdr_capabilities__desired_max_luminance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"getDesiredMaxLuminance", b"()F", false,
)

///|
/// Returns the desired content max luminance data in cd/m2 for this display.
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#getDesiredMaxLuminance()>
pub fn Display_HdrCapabilities::desired_max_luminance(
  self : Display_HdrCapabilities,
) -> Float {
  let value = m_display_hdr_capabilities__desired_max_luminance.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_display_hdr_capabilities__desired_min_luminance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"getDesiredMinLuminance", b"()F", false,
)

///|
/// Returns the desired content min luminance data in cd/m2 for this display.
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#getDesiredMinLuminance()>
pub fn Display_HdrCapabilities::desired_min_luminance(
  self : Display_HdrCapabilities,
) -> Float {
  let value = m_display_hdr_capabilities__desired_min_luminance.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_display_hdr_capabilities__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Display_HdrCapabilities::equals(
  self : Display_HdrCapabilities,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_display_hdr_capabilities__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_display_hdr_capabilities__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#hashCode()>
pub fn Display_HdrCapabilities::hash_code(
  self : Display_HdrCapabilities,
) -> Int32 {
  let value = m_display_hdr_capabilities__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_display_hdr_capabilities__supported_hdr_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"getSupportedHdrTypes", b"()[I", false,
)

///|
/// Gets the supported HDR types of this display.
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#getSupportedHdrTypes()>
pub fn Display_HdrCapabilities::supported_hdr_types(
  self : Display_HdrCapabilities,
) -> @JniRuntime.JIntArray? {
  let value = m_display_hdr_capabilities__supported_hdr_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_display_hdr_capabilities__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#toString()>
pub fn Display_HdrCapabilities::to_string_(
  self : Display_HdrCapabilities,
) -> String? {
  let value = m_display_hdr_capabilities__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_display_hdr_capabilities__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$HdrCapabilities", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.HdrCapabilities#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Display_HdrCapabilities::write_to_parcel(
  self : Display_HdrCapabilities,
  dest : T,
  flags : Int32,
) -> Unit {
  m_display_hdr_capabilities__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Display_HdrCapabilities::cast(
  obj : T,
) -> Display_HdrCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
