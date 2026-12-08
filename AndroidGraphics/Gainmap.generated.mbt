///|
/// Gainmap represents a mechanism for augmenting an SDR image to produce an HDR one with variable display adjustment capability.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap>
/// java: android.graphics.Gainmap
pub struct Gainmap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Gainmap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Gainmap with fn from_jobject(obj) {
  Gainmap(obj)
}

///|
pub impl @JniRuntime.JavaObject for Gainmap with fn static_class_name() {
  Some(b"android/graphics/Gainmap")
}

///|
pub impl Eq for Gainmap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Gainmap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Gainmap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Gainmap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Gainmap with Eq::{equal, not_equal}

///|
pub extend Gainmap with Hash::{hash_combine, hash}

///|
pub extend Gainmap with Show::{output, to_string}

///|
pub impl @debug.Debug for Gainmap with fn to_repr(self) {
  @debug.Repr::opaque_("Gainmap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Gainmap with @debug.Debug::{to_repr}

///|
pub(open) trait IsGainmap {
  fn as_gainmap(Self) -> Gainmap
}

///|
pub impl IsGainmap for Gainmap with fn as_gainmap(self) {
  self
}

///|
pub extend Gainmap with IsGainmap::{as_gainmap}

///|
pub impl @AndroidOs.IsParcelable for Gainmap with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Gainmap with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Gainmap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Gainmap with @JavaLang.IsObject::{as_object}

///|
let f_gainmap__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Gainmap", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/Gainmap;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#CREATOR>
pub fn Gainmap::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_gainmap__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Gainmap::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"describeContents", b"()I", false,
)

///|
/// No special parcel contents.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#describeContents()>
pub fn Gainmap::describe_contents(
  self : Gainmap,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Gainmap::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__display_ratio_for_full_hdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getDisplayRatioForFullHdr", b"()F", false,
)

///|
/// Gets the hdr/sdr ratio at which point the gainmap is fully applied.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getDisplayRatioForFullHdr()>
pub fn Gainmap::display_ratio_for_full_hdr(
  self : Gainmap,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__display_ratio_for_full_hdr.invoke_f32_0(self.0)
  value
}

///|
pub fn Gainmap::display_ratio_for_full_hdr_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__epsilon_hdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getEpsilonHdr", b"()[F", false,
)

///|
/// Gets the hdr epsilon.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getEpsilonHdr()>
pub fn Gainmap::epsilon_hdr(
  self : Gainmap,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__epsilon_hdr.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Gainmap::epsilon_hdr_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__epsilon_sdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getEpsilonSdr", b"()[F", false,
)

///|
/// Gets the sdr epsilon.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getEpsilonSdr()>
pub fn Gainmap::epsilon_sdr(
  self : Gainmap,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__epsilon_sdr.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Gainmap::epsilon_sdr_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__gainmap_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getGainmapContents", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getGainmapContents()>
pub fn Gainmap::gainmap_contents(
  self : Gainmap,
) -> Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__gainmap_contents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
pub fn Gainmap::gainmap_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__gamma : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getGamma", b"()[F", false,
)

///|
/// Gets the gainmap gamma.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getGamma()>
pub fn Gainmap::gamma(
  self : Gainmap,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__gamma.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Gainmap::gamma_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__min_display_ratio_for_hdr_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getMinDisplayRatioForHdrTransition", b"()F", false,
)

///|
/// Gets the hdr/sdr ratio below which only the SDR image is displayed.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getMinDisplayRatioForHdrTransition()>
pub fn Gainmap::min_display_ratio_for_hdr_transition(
  self : Gainmap,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__min_display_ratio_for_hdr_transition.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn Gainmap::min_display_ratio_for_hdr_transition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"<init>", b"(Landroid/graphics/Bitmap;)V", false,
)

///|
/// Creates a gainmap from a given Bitmap.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#Gainmap(android.graphics.Bitmap)>
pub fn[T : IsBitmap] Gainmap::new(
  gainmap_contents : T,
) -> Gainmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_gainmap__new.invoke_new_obj(
    gainmap_contents.as_bitmap().as_jobject(),
  )
  match made {
    Some(obj) => Gainmap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gainmap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Gainmap::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__new_gainmap_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"<init>", b"(Landroid/graphics/Gainmap;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Creates a new gainmap using the provided gainmap as the metadata source and the provided bitmap as the replacement for the gainmapContents
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#Gainmap(android.graphics.Gainmap,%20android.graphics.Bitmap)>
pub fn[T0 : IsGainmap, T1 : IsBitmap] Gainmap::new_gainmap_bitmap(
  gainmap : T0,
  gainmap_contents : T1,
) -> Gainmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_gainmap__new_gainmap_bitmap.borrow_args(2)
  let held0 = gainmap.as_gainmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = gainmap_contents.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let made = m_gainmap__new_gainmap_bitmap.invoke_new(args)
  m_gainmap__new_gainmap_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Gainmap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gainmap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Gainmap::new_gainmap_bitmap_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_gainmap__ratio_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getRatioMax", b"()[F", false,
)

///|
/// Gets the gainmap ratio max.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getRatioMax()>
pub fn Gainmap::ratio_max(
  self : Gainmap,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__ratio_max.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Gainmap::ratio_max_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__ratio_min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"getRatioMin", b"()[F", false,
)

///|
/// Gets the gainmap ratio max.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#getRatioMin()>
pub fn Gainmap::ratio_min(
  self : Gainmap,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gainmap__ratio_min.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Gainmap::ratio_min_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_display_ratio_for_full_hdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setDisplayRatioForFullHdr", b"(F)V", false,
)

///|
/// Sets the hdr/sdr ratio at which point the gainmap is fully applied.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setDisplayRatioForFullHdr(float)>
pub fn Gainmap::set_display_ratio_for_full_hdr(
  self : Gainmap,
  max : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_gainmap__set_display_ratio_for_full_hdr.invoke_void_f32(self.0, max)
}

///|
pub fn Gainmap::set_display_ratio_for_full_hdr_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_epsilon_hdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setEpsilonHdr", b"(FFF)V", false,
)

///|
/// Sets the hdr epsilon which is used to avoid numerical instability.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setEpsilonHdr(float,%20float,%20float)>
pub fn Gainmap::set_epsilon_hdr(
  self : Gainmap,
  r : Float,
  g : Float,
  b : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gainmap__set_epsilon_hdr.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  m_gainmap__set_epsilon_hdr.invoke_void(self.0, args)
  m_gainmap__set_epsilon_hdr.release_args()
}

///|
pub fn Gainmap::set_epsilon_hdr_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_epsilon_sdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setEpsilonSdr", b"(FFF)V", false,
)

///|
/// Sets the sdr epsilon which is used to avoid numerical instability.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setEpsilonSdr(float,%20float,%20float)>
pub fn Gainmap::set_epsilon_sdr(
  self : Gainmap,
  r : Float,
  g : Float,
  b : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gainmap__set_epsilon_sdr.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  m_gainmap__set_epsilon_sdr.invoke_void(self.0, args)
  m_gainmap__set_epsilon_sdr.release_args()
}

///|
pub fn Gainmap::set_epsilon_sdr_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_gainmap_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setGainmapContents", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Sets the image data of the gainmap.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setGainmapContents(android.graphics.Bitmap)>
pub fn[T : IsBitmap] Gainmap::set_gainmap_contents(
  self : Gainmap,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_gainmap__set_gainmap_contents.invoke_void_obj(
    self.0,
    bitmap.as_bitmap().as_jobject(),
  )
}

///|
pub fn Gainmap::set_gainmap_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_gamma : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setGamma", b"(FFF)V", false,
)

///|
/// Sets the gainmap gamma.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setGamma(float,%20float,%20float)>
pub fn Gainmap::set_gamma(
  self : Gainmap,
  r : Float,
  g : Float,
  b : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gainmap__set_gamma.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  m_gainmap__set_gamma.invoke_void(self.0, args)
  m_gainmap__set_gamma.release_args()
}

///|
pub fn Gainmap::set_gamma_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_min_display_ratio_for_hdr_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setMinDisplayRatioForHdrTransition", b"(F)V", false,
)

///|
/// Sets the hdr/sdr ratio below which only the SDR image is displayed.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setMinDisplayRatioForHdrTransition(float)>
pub fn Gainmap::set_min_display_ratio_for_hdr_transition(
  self : Gainmap,
  min : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_gainmap__set_min_display_ratio_for_hdr_transition.invoke_void_f32(
    self.0,
    min,
  )
}

///|
pub fn Gainmap::set_min_display_ratio_for_hdr_transition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_ratio_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setRatioMax", b"(FFF)V", false,
)

///|
/// Sets the gainmap ratio max.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setRatioMax(float,%20float,%20float)>
pub fn Gainmap::set_ratio_max(
  self : Gainmap,
  r : Float,
  g : Float,
  b : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gainmap__set_ratio_max.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  m_gainmap__set_ratio_max.invoke_void(self.0, args)
  m_gainmap__set_ratio_max.release_args()
}

///|
pub fn Gainmap::set_ratio_max_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__set_ratio_min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"setRatioMin", b"(FFF)V", false,
)

///|
/// Sets the gainmap ratio min.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#setRatioMin(float,%20float,%20float)>
pub fn Gainmap::set_ratio_min(
  self : Gainmap,
  r : Float,
  g : Float,
  b : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gainmap__set_ratio_min.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  m_gainmap__set_ratio_min.invoke_void(self.0, args)
  m_gainmap__set_ratio_min.release_args()
}

///|
pub fn Gainmap::set_ratio_min_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gainmap__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Gainmap", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write the gainmap to the parcel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Gainmap#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Gainmap::write_to_parcel(
  self : Gainmap,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_gainmap__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Gainmap::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Gainmap::cast(obj : T) -> Gainmap? {
  @JniRuntime.cast(obj.as_jobject())
}
