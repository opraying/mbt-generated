///|
/// Docs: <https://developer.android.com/reference/android/nfc/Tag>
/// java: android.nfc.Tag
pub struct Tag(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Tag with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Tag with fn from_jobject(obj) {
  Tag(obj)
}

///|
pub impl @JniRuntime.JavaObject for Tag with fn static_class_name() {
  Some(b"android/nfc/Tag")
}

///|
pub impl Eq for Tag with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Tag with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Tag with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Tag with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Tag with Eq::{equal, not_equal}

///|
pub extend Tag with Hash::{hash_combine, hash}

///|
pub extend Tag with Show::{output, to_string}

///|
pub impl @debug.Debug for Tag with fn to_repr(self) {
  @debug.Repr::opaque_("Tag", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Tag with @debug.Debug::{to_repr}

///|
pub(open) trait IsTag {
  fn as_tag(Self) -> Tag
}

///|
pub impl IsTag for Tag with fn as_tag(self) {
  self
}

///|
pub extend Tag with IsTag::{as_tag}

///|
pub impl @AndroidOs.IsParcelable for Tag with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Tag with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Tag with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Tag with @JavaLang.IsObject::{as_object}

///|
let f_tag__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/Tag", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/nfc/Tag;>;
/// Docs: <https://developer.android.com/reference/android/nfc/Tag#CREATOR>
pub fn Tag::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_tag__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_tag__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/Tag", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/Tag#describeContents()>
pub fn Tag::describe_contents(self : Tag) -> Int32 {
  let value = m_tag__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_tag__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/Tag", b"getId", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/Tag#getId()>
pub fn Tag::id(self : Tag) -> @JniRuntime.JByteArray? {
  let value = m_tag__id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_tag__tech_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/Tag", b"getTechList", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/Tag#getTechList()>
pub fn Tag::tech_list(
  self : Tag,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_tag__tech_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_tag__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/Tag", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/Tag#toString()>
pub fn Tag::to_string_(self : Tag) -> String? {
  let value = m_tag__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_tag__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/Tag", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/Tag#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Tag::write_to_parcel(
  self : Tag,
  dest : T,
  flags : Int32,
) -> Unit {
  m_tag__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Tag::cast(obj : T) -> Tag? {
  @JniRuntime.cast(obj.as_jobject())
}
