///|
/// Representation of a clipped data on the clipboard.
/// Docs: <https://developer.android.com/reference/android/content/ClipData>
/// java: android.content.ClipData
pub struct ClipData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipData with fn from_jobject(obj) {
  ClipData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipData with fn static_class_name() {
  Some(b"android/content/ClipData")
}

///|
pub impl Eq for ClipData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClipData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipData with Eq::{equal, not_equal}

///|
pub extend ClipData with Hash::{hash_combine, hash}

///|
pub extend ClipData with Show::{output, to_string}

///|
pub impl @debug.Debug for ClipData with fn to_repr(self) {
  @debug.Repr::opaque_("ClipData", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ClipData with @debug.Debug::{to_repr}

///|
pub(open) trait IsClipData {
  fn as_clip_data(Self) -> ClipData
}

///|
pub impl IsClipData for ClipData with fn as_clip_data(self) {
  self
}

///|
pub extend ClipData with IsClipData::{as_clip_data}

///|
pub impl @AndroidOs.IsParcelable for ClipData with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ClipData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ClipData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipData with @JavaLang.IsObject::{as_object}

///|
let f_clip_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ClipData", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/ClipData;>;
/// Docs: <https://developer.android.com/reference/android/content/ClipData#CREATOR>
pub fn ClipData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_clip_data__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_clip_data__add_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"addItem", b"(Landroid/content/ClipData$Item;)V",
  false,
)

///|
/// Add a new Item to the overall ClipData container.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#addItem(android.content.ClipData.Item)>
pub fn[T : IsClipData_Item] ClipData::add_item(
  self : ClipData,
  item : T,
) -> Unit {
  m_clip_data__add_item.invoke_void_obj(
    self.0,
    item.as_clip_data_item().as_jobject(),
  )
}

///|
let m_clip_data__add_item_content_resolver_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"addItem", b"(Landroid/content/ContentResolver;Landroid/content/ClipData$Item;)V",
  false,
)

///|
/// Add a new Item to the overall ClipData container.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#addItem(android.content.ContentResolver,%20android.content.ClipData.Item)>
pub fn[T0 : IsContentResolver, T1 : IsClipData_Item] ClipData::add_item_content_resolver_item(
  self : ClipData,
  resolver : T0,
  item : T1,
) -> Unit {
  m_clip_data__add_item_content_resolver_item.invoke_void_obj_obj(
    self.0,
    resolver.as_content_resolver().as_jobject(),
    item.as_clip_data_item().as_jobject(),
  )
}

///|
let m_clip_data__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipData#describeContents()>
pub fn ClipData::describe_contents(self : ClipData) -> Int32 {
  let value = m_clip_data__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_clip_data__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"getDescription", b"()Landroid/content/ClipDescription;",
  false,
)

///|
/// Return the `ClipDescription` associated with this data, describing what it contains.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#getDescription()>
pub fn ClipData::description(self : ClipData) -> ClipDescription? {
  let value = m_clip_data__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClipDescription::from_jobject(obj))
  }
}

///|
let m_clip_data__get_item_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"getItemAt", b"(I)Landroid/content/ClipData$Item;",
  false,
)

///|
/// Return a single item inside of the clip data.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#getItemAt(int)>
pub fn ClipData::get_item_at(self : ClipData, index : Int32) -> ClipData_Item? {
  let value = m_clip_data__get_item_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(ClipData_Item::from_jobject(obj))
  }
}

///|
let m_clip_data__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"getItemCount", b"()I", false,
)

///|
/// Return the number of items in the clip data.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#getItemCount()>
pub fn ClipData::item_count(self : ClipData) -> Int32 {
  let value = m_clip_data__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_clip_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"<init>", b"(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V",
  false,
)

///|
/// Create a new clip.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#ClipData(android.content.ClipDescription,%20android.content.ClipData.Item)>
pub fn[T0 : IsClipDescription, T1 : IsClipData_Item] ClipData::new(
  description : T0,
  item : T1,
) -> ClipData {
  let args = m_clip_data__new.borrow_args(2)
  let held0 = description.as_clip_description().as_jobject()
  args.set_obj(0, held0)
  let held1 = item.as_clip_data_item().as_jobject()
  args.set_obj(1, held1)
  let made = m_clip_data__new.invoke_new(args)
  m_clip_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ClipData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data__new_char_sequence_array_string_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"<init>", b"(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V",
  false,
)

///|
/// Create a new clip.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#ClipData(java.lang.CharSequence,%20java.lang.String[],%20android.content.ClipData.Item)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsClipData_Item] ClipData::new_char_sequence_array_string_item(
  label : T0,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString],
  item : T2,
) -> ClipData {
  let args = m_clip_data__new_char_sequence_array_string_item.borrow_args(3)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = mime_types.as_jobject()
  args.set_obj(1, held1)
  let held2 = item.as_clip_data_item().as_jobject()
  args.set_obj(2, held2)
  let made = m_clip_data__new_char_sequence_array_string_item.invoke_new(args)
  m_clip_data__new_char_sequence_array_string_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ClipData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data__new_clip_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"<init>", b"(Landroid/content/ClipData;)V", false,
)

///|
/// Create a new clip that is a copy of another clip.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#ClipData(android.content.ClipData)>
pub fn[T : IsClipData] ClipData::new_clip_data(other : T) -> ClipData {
  let made = m_clip_data__new_clip_data.invoke_new_obj(
    other.as_clip_data().as_jobject(),
  )
  match made {
    Some(obj) => ClipData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data__new_html_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"newHtmlText", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/content/ClipData;",
  true,
)

///|
/// Create a new ClipData holding data of the type `ClipDescription#MIMETYPE_TEXT_HTML`.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#newHtmlText(java.lang.CharSequence,%20java.lang.CharSequence,%20java.lang.String)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] ClipData::new_html_text(
  label : T0,
  text : T1,
  html_text : String,
) -> ClipData? {
  let args = m_clip_data__new_html_text.borrow_args(3)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_string(2, html_text)
  let value = m_clip_data__new_html_text.invoke_static_obj(args)
  args.drop_locals()
  m_clip_data__new_html_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_clip_data__new_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"newIntent", b"(Ljava/lang/CharSequence;Landroid/content/Intent;)Landroid/content/ClipData;",
  true,
)

///|
/// Create a new ClipData holding an Intent with MIME type `ClipDescription#MIMETYPE_TEXT_INTENT`.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#newIntent(java.lang.CharSequence,%20android.content.Intent)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsIntent] ClipData::new_intent(
  label : T0,
  intent : T1,
) -> ClipData? {
  let args = m_clip_data__new_intent.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_clip_data__new_intent.invoke_static_obj(args)
  m_clip_data__new_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_clip_data__new_plain_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"newPlainText", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;",
  true,
)

///|
/// Create a new ClipData holding data of the type `ClipDescription#MIMETYPE_TEXT_PLAIN`.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#newPlainText(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] ClipData::new_plain_text(
  label : T0,
  text : T1,
) -> ClipData? {
  let args = m_clip_data__new_plain_text.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_clip_data__new_plain_text.invoke_static_obj(args)
  m_clip_data__new_plain_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_clip_data__new_raw_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"newRawUri", b"(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;",
  true,
)

///|
/// Create a new ClipData holding an URI with MIME type `ClipDescription#MIMETYPE_TEXT_URILIST`.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#newRawUri(java.lang.CharSequence,%20android.net.Uri)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidNet.IsUri] ClipData::new_raw_uri(
  label : T0,
  uri : T1,
) -> ClipData? {
  let args = m_clip_data__new_raw_uri.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_clip_data__new_raw_uri.invoke_static_obj(args)
  m_clip_data__new_raw_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_clip_data__new_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"newUri", b"(Landroid/content/ContentResolver;Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;",
  true,
)

///|
/// Create a new ClipData holding a URI.
/// Docs: <https://developer.android.com/reference/android/content/ClipData#newUri(android.content.ContentResolver,%20java.lang.CharSequence,%20android.net.Uri)>
pub fn[
  T0 : IsContentResolver,
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidNet.IsUri,
] ClipData::new_uri(
  resolver : T0,
  label : T1,
  uri : T2,
) -> ClipData? {
  let args = m_clip_data__new_uri.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = label.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let value = m_clip_data__new_uri.invoke_static_obj(args)
  m_clip_data__new_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_clip_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipData#toString()>
pub fn ClipData::to_string_(self : ClipData) -> String? {
  let value = m_clip_data__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_clip_data__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipData#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ClipData::write_to_parcel(
  self : ClipData,
  dest : T,
  flags : Int32,
) -> Unit {
  m_clip_data__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipData::cast(obj : T) -> ClipData? {
  @JniRuntime.cast(obj.as_jobject())
}
