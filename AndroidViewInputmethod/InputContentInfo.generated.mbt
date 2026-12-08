///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo>
/// java: android.view.inputmethod.InputContentInfo
pub struct InputContentInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputContentInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputContentInfo with fn from_jobject(obj) {
  InputContentInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputContentInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/InputContentInfo")
}

///|
pub impl Eq for InputContentInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputContentInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputContentInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputContentInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputContentInfo with Eq::{equal, not_equal}

///|
pub extend InputContentInfo with Hash::{hash_combine, hash}

///|
pub extend InputContentInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for InputContentInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputContentInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputContentInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputContentInfo {
  fn as_input_content_info(Self) -> InputContentInfo
}

///|
pub impl IsInputContentInfo for InputContentInfo with fn as_input_content_info(
  self,
) {
  self
}

///|
pub extend InputContentInfo with IsInputContentInfo::{as_input_content_info}

///|
pub impl @AndroidOs.IsParcelable for InputContentInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputContentInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputContentInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputContentInfo with @JavaLang.IsObject::{as_object}

///|
let f_input_content_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InputContentInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InputContentInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#CREATOR>
pub fn InputContentInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_input_content_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_input_content_info__content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"getContentUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#getContentUri()>
pub fn InputContentInfo::content_uri(
  self : InputContentInfo,
) -> @AndroidNet.Uri {
  let value = m_input_content_info__content_uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
let m_input_content_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#describeContents()>
pub fn InputContentInfo::describe_contents(self : InputContentInfo) -> Int32 {
  let value = m_input_content_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_input_content_info__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"getDescription", b"()Landroid/content/ClipDescription;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#getDescription()>
pub fn InputContentInfo::description(
  self : InputContentInfo,
) -> @AndroidContent.ClipDescription {
  let value = m_input_content_info__description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ClipDescription::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ClipDescription::from_jobject(obj)
  }
}

///|
let m_input_content_info__link_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"getLinkUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#getLinkUri()>
pub fn InputContentInfo::link_uri(self : InputContentInfo) -> @AndroidNet.Uri? {
  let value = m_input_content_info__link_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_input_content_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"<init>", b"(Landroid/net/Uri;Landroid/content/ClipDescription;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#InputContentInfo(android.net.Uri,%20android.content.ClipDescription)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsClipDescription] InputContentInfo::new(
  content_uri : T0,
  description : T1,
) -> InputContentInfo {
  let args = m_input_content_info__new.borrow_args(2)
  let held0 = content_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = description.as_clip_description().as_jobject()
  args.set_obj(1, held1)
  let made = m_input_content_info__new.invoke_new(args)
  m_input_content_info__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InputContentInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputContentInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_content_info__new_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"<init>", b"(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#InputContentInfo(android.net.Uri,%20android.content.ClipDescription,%20android.net.Uri)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidContent.IsClipDescription,
  T2 : @AndroidNet.IsUri,
] InputContentInfo::new_uri(
  content_uri : T0,
  description : T1,
  link_uri : T2?,
) -> InputContentInfo {
  let args = m_input_content_info__new_uri.borrow_args(3)
  let held0 = content_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = description.as_clip_description().as_jobject()
  args.set_obj(1, held1)
  let held2 = match link_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_input_content_info__new_uri.invoke_new(args)
  m_input_content_info__new_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => InputContentInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputContentInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_content_info__release_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"releasePermission", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#releasePermission()>
pub fn InputContentInfo::release_permission(self : InputContentInfo) -> Unit {
  m_input_content_info__release_permission.invoke_void_0(self.0)
}

///|
let m_input_content_info__request_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"requestPermission", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#requestPermission()>
pub fn InputContentInfo::request_permission(self : InputContentInfo) -> Unit {
  m_input_content_info__request_permission.invoke_void_0(self.0)
}

///|
let m_input_content_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputContentInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputContentInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputContentInfo::write_to_parcel(
  self : InputContentInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_input_content_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputContentInfo::cast(
  obj : T,
) -> InputContentInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
