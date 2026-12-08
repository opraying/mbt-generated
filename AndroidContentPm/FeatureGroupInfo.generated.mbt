///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo>
/// java: android.content.pm.FeatureGroupInfo
pub struct FeatureGroupInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FeatureGroupInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FeatureGroupInfo with fn from_jobject(obj) {
  FeatureGroupInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for FeatureGroupInfo with fn static_class_name() {
  Some(b"android/content/pm/FeatureGroupInfo")
}

///|
pub impl Eq for FeatureGroupInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FeatureGroupInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FeatureGroupInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FeatureGroupInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FeatureGroupInfo with Eq::{equal, not_equal}

///|
pub extend FeatureGroupInfo with Hash::{hash_combine, hash}

///|
pub extend FeatureGroupInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for FeatureGroupInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FeatureGroupInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FeatureGroupInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsFeatureGroupInfo {
  fn as_feature_group_info(Self) -> FeatureGroupInfo
}

///|
pub impl IsFeatureGroupInfo for FeatureGroupInfo with fn as_feature_group_info(
  self,
) {
  self
}

///|
pub extend FeatureGroupInfo with IsFeatureGroupInfo::{as_feature_group_info}

///|
pub impl @AndroidOs.IsParcelable for FeatureGroupInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend FeatureGroupInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for FeatureGroupInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FeatureGroupInfo with @JavaLang.IsObject::{as_object}

///|
let f_feature_group_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureGroupInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/FeatureGroupInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo#CREATOR>
pub fn FeatureGroupInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_feature_group_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_feature_group_info__features : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureGroupInfo", b"features", b"[Landroid/content/pm/FeatureInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo#features>
pub fn FeatureGroupInfo::get_features(
  self : FeatureGroupInfo,
) -> @JniRuntime.JObjectArray[FeatureInfo]? {
  match f_feature_group_info__features.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn FeatureGroupInfo::set_features(
  self : FeatureGroupInfo,
  value : @JniRuntime.JObjectArray[FeatureInfo],
) -> Unit {
  f_feature_group_info__features.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_feature_group_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureGroupInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo#describeContents()>
pub fn FeatureGroupInfo::describe_contents(self : FeatureGroupInfo) -> Int32 {
  let value = m_feature_group_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_feature_group_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureGroupInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo#FeatureGroupInfo()>
pub fn FeatureGroupInfo::new() -> FeatureGroupInfo {
  let made = m_feature_group_info__new.invoke_new_0()
  match made {
    Some(obj) => FeatureGroupInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FeatureGroupInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_feature_group_info__new_feature_group_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureGroupInfo", b"<init>", b"(Landroid/content/pm/FeatureGroupInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo#FeatureGroupInfo(android.content.pm.FeatureGroupInfo)>
pub fn[T : IsFeatureGroupInfo] FeatureGroupInfo::new_feature_group_info(
  other : T,
) -> FeatureGroupInfo {
  let made = m_feature_group_info__new_feature_group_info.invoke_new_obj(
    other.as_feature_group_info().as_jobject(),
  )
  match made {
    Some(obj) => FeatureGroupInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FeatureGroupInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_feature_group_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureGroupInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureGroupInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] FeatureGroupInfo::write_to_parcel(
  self : FeatureGroupInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_feature_group_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FeatureGroupInfo::cast(
  obj : T,
) -> FeatureGroupInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
