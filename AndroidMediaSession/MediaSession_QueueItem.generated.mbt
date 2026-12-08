///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem>
/// java: android.media.session.MediaSession$QueueItem
pub struct MediaSession_QueueItem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession_QueueItem with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession_QueueItem with fn from_jobject(
  obj,
) {
  MediaSession_QueueItem(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession_QueueItem with fn static_class_name() {
  Some(b"android/media/session/MediaSession$QueueItem")
}

///|
pub impl Eq for MediaSession_QueueItem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession_QueueItem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession_QueueItem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession_QueueItem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession_QueueItem with Eq::{equal, not_equal}

///|
pub extend MediaSession_QueueItem with Hash::{hash_combine, hash}

///|
pub extend MediaSession_QueueItem with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession_QueueItem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSession_QueueItem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSession_QueueItem with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession_QueueItem {
  fn as_media_session_queue_item(Self) -> MediaSession_QueueItem
}

///|
pub impl IsMediaSession_QueueItem for MediaSession_QueueItem with fn as_media_session_queue_item(
  self,
) {
  self
}

///|
pub extend MediaSession_QueueItem with IsMediaSession_QueueItem::{
  as_media_session_queue_item,
}

///|
pub impl @AndroidOs.IsParcelable for MediaSession_QueueItem with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaSession_QueueItem with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaSession_QueueItem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession_QueueItem with @JavaLang.IsObject::{as_object}

///|
let f_media_session_queue_item__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/session/MediaSession$QueueItem", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/session/MediaSession$QueueItem;>;
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#CREATOR>
pub fn MediaSession_QueueItem::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_media_session_queue_item__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#UNKNOWN_ID>
pub const MediaSession_QueueItem_UNKNOWN_ID : Int32 = -1

///|
let m_media_session_queue_item__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#describeContents()>
pub fn MediaSession_QueueItem::describe_contents(
  self : MediaSession_QueueItem,
) -> Int32 {
  let value = m_media_session_queue_item__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_media_session_queue_item__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"getDescription", b"()Landroid/media/MediaDescription;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#getDescription()>
pub fn MediaSession_QueueItem::description(
  self : MediaSession_QueueItem,
) -> @JniRuntime.JObject? {
  let value = m_media_session_queue_item__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_media_session_queue_item__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaSession_QueueItem::equals(
  self : MediaSession_QueueItem,
  o : T,
) -> Bool {
  let value = m_media_session_queue_item__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_media_session_queue_item__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"<init>", b"(Landroid/media/MediaDescription;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#QueueItem(android.media.MediaDescription,%20long)>
pub fn MediaSession_QueueItem::new(
  description : @JniRuntime.JObject,
  id : Int64,
) -> MediaSession_QueueItem {
  let args = m_media_session_queue_item__new.borrow_args(2)
  let held0 = description.as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, id)
  let made = m_media_session_queue_item__new.invoke_new(args)
  m_media_session_queue_item__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MediaSession_QueueItem::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession_QueueItem::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_session_queue_item__queue_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"getQueueId", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#getQueueId()>
pub fn MediaSession_QueueItem::queue_id(self : MediaSession_QueueItem) -> Int64 {
  let value = m_media_session_queue_item__queue_id.invoke_i64_0(self.0)
  value
}

///|
let m_media_session_queue_item__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#toString()>
pub fn MediaSession_QueueItem::to_string_(
  self : MediaSession_QueueItem,
) -> String? {
  let value = m_media_session_queue_item__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_media_session_queue_item__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$QueueItem", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.QueueItem#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaSession_QueueItem::write_to_parcel(
  self : MediaSession_QueueItem,
  dest : T,
  flags : Int32,
) -> Unit {
  m_media_session_queue_item__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession_QueueItem::cast(
  obj : T,
) -> MediaSession_QueueItem? {
  @JniRuntime.cast(obj.as_jobject())
}
