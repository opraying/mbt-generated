///|
/// Representation of a fixed list of items to be displayed in a RemoteViews collection.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems>
/// java: android.widget.RemoteViews$RemoteCollectionItems
pub struct RemoteViews_RemoteCollectionItems(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteCollectionItems with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteCollectionItems with fn from_jobject(
  obj,
) {
  RemoteViews_RemoteCollectionItems(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteCollectionItems with fn static_class_name() {
  Some(b"android/widget/RemoteViews$RemoteCollectionItems")
}

///|
pub impl Eq for RemoteViews_RemoteCollectionItems with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_RemoteCollectionItems with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_RemoteCollectionItems with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_RemoteCollectionItems with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_RemoteCollectionItems with Eq::{equal, not_equal}

///|
pub extend RemoteViews_RemoteCollectionItems with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_RemoteCollectionItems with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_RemoteCollectionItems with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteViews_RemoteCollectionItems",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_RemoteCollectionItems with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_RemoteCollectionItems {
  fn as_remote_views_remote_collection_items(Self) -> RemoteViews_RemoteCollectionItems
}

///|
pub impl IsRemoteViews_RemoteCollectionItems for RemoteViews_RemoteCollectionItems with fn as_remote_views_remote_collection_items(
  self,
) {
  self
}

///|
pub extend RemoteViews_RemoteCollectionItems with IsRemoteViews_RemoteCollectionItems::{
  as_remote_views_remote_collection_items,
}

///|
pub impl @AndroidOs.IsParcelable for RemoteViews_RemoteCollectionItems with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteCollectionItems with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_RemoteCollectionItems with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteCollectionItems with @JavaLang.IsObject::{
  as_object,
}

///|
let f_remote_views_remote_collection_items__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/widget/RemoteViews$RemoteCollectionItems;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#CREATOR>
pub fn RemoteViews_RemoteCollectionItems::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_remote_views_remote_collection_items__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#describeContents()>
pub fn RemoteViews_RemoteCollectionItems::describe_contents(
  self : RemoteViews_RemoteCollectionItems,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RemoteViews_RemoteCollectionItems::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"getItemId", b"(I)J", false,
)

///|
/// Returns the id for `position`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#getItemId(int)>
pub fn RemoteViews_RemoteCollectionItems::get_item_id(
  self : RemoteViews_RemoteCollectionItems,
  position : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
pub fn RemoteViews_RemoteCollectionItems::get_item_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__get_item_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"getItemView", b"(I)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Returns the `RemoteViews` to display at `position`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#getItemView(int)>
pub fn RemoteViews_RemoteCollectionItems::get_item_view(
  self : RemoteViews_RemoteCollectionItems,
  position : Int32,
) -> RemoteViews raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items__get_item_view.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteViews::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems::get_item_view_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"hasStableIds", b"()Z", false,
)

///|
/// Indicates whether the item ids are stable across changes to the underlying data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#hasStableIds()>
pub fn RemoteViews_RemoteCollectionItems::has_stable_ids(
  self : RemoteViews_RemoteCollectionItems,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items__has_stable_ids.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn RemoteViews_RemoteCollectionItems::has_stable_ids_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"getItemCount", b"()I", false,
)

///|
/// Returns the number of elements in the collection.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#getItemCount()>
pub fn RemoteViews_RemoteCollectionItems::item_count(
  self : RemoteViews_RemoteCollectionItems,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items__item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RemoteViews_RemoteCollectionItems::item_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__view_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"getViewTypeCount", b"()I",
  false,
)

///|
/// Returns the view type count for the collection when used in an adapter
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#getViewTypeCount()>
pub fn RemoteViews_RemoteCollectionItems::view_type_count(
  self : RemoteViews_RemoteCollectionItems,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items__view_type_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RemoteViews_RemoteCollectionItems::view_type_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RemoteViews_RemoteCollectionItems::write_to_parcel(
  self : RemoteViews_RemoteCollectionItems,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_remote_views_remote_collection_items__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RemoteViews_RemoteCollectionItems::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_RemoteCollectionItems::cast(
  obj : T,
) -> RemoteViews_RemoteCollectionItems? {
  @JniRuntime.cast(obj.as_jobject())
}
