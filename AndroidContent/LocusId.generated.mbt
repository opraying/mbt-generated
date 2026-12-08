///|
/// An identifier for an unique state (locus) in the application.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId>
/// java: android.content.LocusId
pub struct LocusId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocusId with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocusId with fn from_jobject(obj) {
  LocusId(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocusId with fn static_class_name() {
  Some(b"android/content/LocusId")
}

///|
pub impl Eq for LocusId with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocusId with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocusId with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocusId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocusId with Eq::{equal, not_equal}

///|
pub extend LocusId with Hash::{hash_combine, hash}

///|
pub extend LocusId with Show::{output, to_string}

///|
pub impl @debug.Debug for LocusId with fn to_repr(self) {
  @debug.Repr::opaque_("LocusId", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocusId with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocusId {
  fn as_locus_id(Self) -> LocusId
}

///|
pub impl IsLocusId for LocusId with fn as_locus_id(self) {
  self
}

///|
pub extend LocusId with IsLocusId::{as_locus_id}

///|
pub impl @AndroidOs.IsParcelable for LocusId with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LocusId with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LocusId with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocusId with @JavaLang.IsObject::{as_object}

///|
let f_locus_id__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/LocusId", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/LocusId;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#CREATOR>
pub fn LocusId::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_locus_id__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn LocusId::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#describeContents()>
pub fn LocusId::describe_contents(
  self : LocusId,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_locus_id__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn LocusId::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocusId::equals(
  self : LocusId,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_locus_id__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn LocusId::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#hashCode()>
pub fn LocusId::hash_code(self : LocusId) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_locus_id__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn LocusId::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Gets the canonical `id` associated with the locus.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#getId()>
pub fn LocusId::id(self : LocusId) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_locus_id__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn LocusId::id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Default constructor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#LocusId(java.lang.String)>
pub fn LocusId::new(id : String) -> LocusId raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_locus_id__new.borrow_args(1)
  args.set_string(0, id)
  let made = m_locus_id__new.invoke_new(args)
  args.drop_locals()
  m_locus_id__new.release_args()
  match made {
    Some(obj) => LocusId::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocusId::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LocusId::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#toString()>
pub fn LocusId::to_string_(
  self : LocusId,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_locus_id__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn LocusId::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locus_id__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/LocusId", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/LocusId#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LocusId::write_to_parcel(
  self : LocusId,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_locus_id__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn LocusId::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocusId::cast(obj : T) -> LocusId? {
  @JniRuntime.cast(obj.as_jobject())
}
