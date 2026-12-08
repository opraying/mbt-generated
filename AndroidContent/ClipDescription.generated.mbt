///|
/// Meta-data describing the contents of a `ClipData`.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription>
/// java: android.content.ClipDescription
pub struct ClipDescription(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipDescription with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipDescription with fn from_jobject(obj) {
  ClipDescription(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipDescription with fn static_class_name() {
  Some(b"android/content/ClipDescription")
}

///|
pub impl Eq for ClipDescription with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClipDescription with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipDescription with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipDescription with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipDescription with Eq::{equal, not_equal}

///|
pub extend ClipDescription with Hash::{hash_combine, hash}

///|
pub extend ClipDescription with Show::{output, to_string}

///|
pub impl @debug.Debug for ClipDescription with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClipDescription",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClipDescription with @debug.Debug::{to_repr}

///|
pub(open) trait IsClipDescription {
  fn as_clip_description(Self) -> ClipDescription
}

///|
pub impl IsClipDescription for ClipDescription with fn as_clip_description(self) {
  self
}

///|
pub extend ClipDescription with IsClipDescription::{as_clip_description}

///|
pub impl @AndroidOs.IsParcelable for ClipDescription with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ClipDescription with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ClipDescription with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipDescription with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#CLASSIFICATION_COMPLETE>
pub const ClipDescription_CLASSIFICATION_COMPLETE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#CLASSIFICATION_NOT_COMPLETE>
pub const ClipDescription_CLASSIFICATION_NOT_COMPLETE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#CLASSIFICATION_NOT_PERFORMED>
pub const ClipDescription_CLASSIFICATION_NOT_PERFORMED : Int32 = 2

///|
let f_clip_description__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ClipDescription", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/ClipDescription;>;
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#CREATOR>
pub fn ClipDescription::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_clip_description__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#EXTRA_IS_REMOTE_DEVICE>
pub const ClipDescription_EXTRA_IS_REMOTE_DEVICE : String = "android.content.extra.IS_REMOTE_DEVICE"

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#EXTRA_IS_SENSITIVE>
pub const ClipDescription_EXTRA_IS_SENSITIVE : String = "android.content.extra.IS_SENSITIVE"

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#MIMETYPE_TEXT_HTML>
pub const ClipDescription_MIMETYPE_TEXT_HTML : String = "text/html"

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#MIMETYPE_TEXT_INTENT>
pub const ClipDescription_MIMETYPE_TEXT_INTENT : String = "text/vnd.android.intent"

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#MIMETYPE_TEXT_PLAIN>
pub const ClipDescription_MIMETYPE_TEXT_PLAIN : String = "text/plain"

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#MIMETYPE_TEXT_URILIST>
pub const ClipDescription_MIMETYPE_TEXT_URILIST : String = "text/uri-list"

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#MIMETYPE_UNKNOWN>
pub const ClipDescription_MIMETYPE_UNKNOWN : String = "application/octet-stream"

///|
let m_clip_description__classification_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getClassificationStatus", b"()I", false,
)

///|
/// Returns `#CLASSIFICATION_COMPLETE` if text classification has been performed on the associated `ClipData`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getClassificationStatus()>
pub fn ClipDescription::classification_status(
  self : ClipDescription,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_clip_description__classification_status.invoke_i32_0(self.0)
  value
}

///|
pub fn ClipDescription::classification_status_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_clip_description__compare_mime_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"compareMimeTypes", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Helper to compare two MIME types, where one may be a pattern.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#compareMimeTypes(java.lang.String,%20java.lang.String)>
pub fn ClipDescription::compare_mime_types(
  concrete_type : String,
  desired_type : String,
) -> Bool {
  let args = m_clip_description__compare_mime_types.borrow_args(2)
  args.set_string(0, concrete_type)
  args.set_string(1, desired_type)
  let value = m_clip_description__compare_mime_types.invoke_static_bool(args)
  args.drop_locals()
  m_clip_description__compare_mime_types.release_args()
  value
}

///|
let m_clip_description__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#describeContents()>
pub fn ClipDescription::describe_contents(self : ClipDescription) -> Int32 {
  let value = m_clip_description__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_clip_description__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getExtras", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Retrieve extended data from the clip description.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getExtras()>
pub fn ClipDescription::extras(
  self : ClipDescription,
) -> @AndroidOs.PersistableBundle? {
  let value = m_clip_description__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_clip_description__filter_mime_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"filterMimeTypes", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Filter the clip description MIME types by the given MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#filterMimeTypes(java.lang.String)>
pub fn ClipDescription::filter_mime_types(
  self : ClipDescription,
  mime_type : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_clip_description__filter_mime_types.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_clip_description__filter_mime_types.invoke_obj(self.0, args)
  args.drop_locals()
  m_clip_description__filter_mime_types.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_clip_description__get_confidence_score : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getConfidenceScore", b"(Ljava/lang/String;)F",
  false,
)

///|
/// Returns a score indicating confidence that an instance of the given entity is present in the first item of the clip data, if that item is plain text and text classification has been performed.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getConfidenceScore(java.lang.String)>
pub fn ClipDescription::get_confidence_score(
  self : ClipDescription,
  entity : String,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_clip_description__get_confidence_score.borrow_args(1)
  args.set_string(0, entity)
  let value = m_clip_description__get_confidence_score.invoke_f32(self.0, args)
  args.drop_locals()
  m_clip_description__get_confidence_score.release_args()
  value
}

///|
pub fn ClipDescription::get_confidence_score_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_clip_description__get_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getMimeType", b"(I)Ljava/lang/String;", false,
)

///|
/// Return one of the possible clip MIME types.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getMimeType(int)>
pub fn ClipDescription::get_mime_type(
  self : ClipDescription,
  index : Int32,
) -> String? {
  let value = m_clip_description__get_mime_type.invoke_string_i32(self.0, index)
  value
}

///|
let m_clip_description__has_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"hasMimeType", b"(Ljava/lang/String;)Z", false,
)

///|
/// Check whether the clip description contains the given MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#hasMimeType(java.lang.String)>
pub fn ClipDescription::has_mime_type(
  self : ClipDescription,
  mime_type : String,
) -> Bool {
  let args = m_clip_description__has_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_clip_description__has_mime_type.invoke_bool(self.0, args)
  args.drop_locals()
  m_clip_description__has_mime_type.release_args()
  value
}

///|
let m_clip_description__is_styled_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"isStyledText", b"()Z", false,
)

///|
/// Returns true if the first item of the associated `ClipData` contains styled text, i.e.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#isStyledText()>
pub fn ClipDescription::is_styled_text(
  self : ClipDescription,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_clip_description__is_styled_text.invoke_bool_0(self.0)
  value
}

///|
pub fn ClipDescription::is_styled_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_clip_description__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the label for this clip.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getLabel()>
pub fn ClipDescription::label(
  self : ClipDescription,
) -> @JavaLang.CharSequence? {
  let value = m_clip_description__label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_clip_description__mime_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getMimeTypeCount", b"()I", false,
)

///|
/// Return the number of MIME types the clip is available in.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getMimeTypeCount()>
pub fn ClipDescription::mime_type_count(self : ClipDescription) -> Int32 {
  let value = m_clip_description__mime_type_count.invoke_i32_0(self.0)
  value
}

///|
let m_clip_description__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"<init>", b"(Landroid/content/ClipDescription;)V",
  false,
)

///|
/// Create a copy of a ClipDescription.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#ClipDescription(android.content.ClipDescription)>
pub fn[T : IsClipDescription] ClipDescription::new(o : T) -> ClipDescription {
  let made = m_clip_description__new.invoke_new_obj(
    o.as_clip_description().as_jobject(),
  )
  match made {
    Some(obj) => ClipDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_description__new_char_sequence_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"<init>", b"(Ljava/lang/CharSequence;[Ljava/lang/String;)V",
  false,
)

///|
/// Create a new clip.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#ClipDescription(java.lang.CharSequence,%20java.lang.String[])>
pub fn[T : @JavaLang.ToCharSequence] ClipDescription::new_char_sequence_array_string(
  label : T,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> ClipDescription {
  let args = m_clip_description__new_char_sequence_array_string.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = mime_types.as_jobject()
  args.set_obj(1, held1)
  let made = m_clip_description__new_char_sequence_array_string.invoke_new(args)
  m_clip_description__new_char_sequence_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ClipDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_description__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"setExtras", b"(Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Add extended data to the clip description.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#setExtras(android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] ClipDescription::set_extras(
  self : ClipDescription,
  extras : T,
) -> Unit {
  m_clip_description__set_extras.invoke_void_obj(
    self.0,
    extras.as_persistable_bundle().as_jobject(),
  )
}

///|
let m_clip_description__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"getTimestamp", b"()J", false,
)

///|
/// Return the timestamp at which the associated `ClipData` is copied to global clipboard in the `System#currentTimeMillis()` time base.
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#getTimestamp()>
pub fn ClipDescription::timestamp(self : ClipDescription) -> Int64 {
  let value = m_clip_description__timestamp.invoke_i64_0(self.0)
  value
}

///|
let m_clip_description__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#toString()>
pub fn ClipDescription::to_string_(self : ClipDescription) -> String? {
  let value = m_clip_description__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_clip_description__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipDescription", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipDescription#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ClipDescription::write_to_parcel(
  self : ClipDescription,
  dest : T,
  flags : Int32,
) -> Unit {
  m_clip_description__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipDescription::cast(
  obj : T,
) -> ClipDescription? {
  @JniRuntime.cast(obj.as_jobject())
}
