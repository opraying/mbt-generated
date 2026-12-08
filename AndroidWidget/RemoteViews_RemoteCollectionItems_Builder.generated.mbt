///|
/// Builder class for `RemoteCollectionItems` objects.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems.Builder>
/// java: android.widget.RemoteViews$RemoteCollectionItems$Builder
pub struct RemoteViews_RemoteCollectionItems_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteCollectionItems_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteCollectionItems_Builder with fn from_jobject(
  obj,
) {
  RemoteViews_RemoteCollectionItems_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteCollectionItems_Builder with fn static_class_name() {
  Some(b"android/widget/RemoteViews$RemoteCollectionItems$Builder")
}

///|
pub impl Eq for RemoteViews_RemoteCollectionItems_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_RemoteCollectionItems_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_RemoteCollectionItems_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with Eq::{equal, not_equal}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RemoteViews_RemoteCollectionItems_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteViews_RemoteCollectionItems_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRemoteViews_RemoteCollectionItems_Builder {
  fn as_remote_views_remote_collection_items_builder(Self) -> RemoteViews_RemoteCollectionItems_Builder
}

///|
pub impl IsRemoteViews_RemoteCollectionItems_Builder for RemoteViews_RemoteCollectionItems_Builder with fn as_remote_views_remote_collection_items_builder(
  self,
) {
  self
}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with IsRemoteViews_RemoteCollectionItems_Builder::{
  as_remote_views_remote_collection_items_builder,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_RemoteCollectionItems_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteCollectionItems_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_views_remote_collection_items_builder__add_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems$Builder", b"addItem", b"(JLandroid/widget/RemoteViews;)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;",
  false,
)

///|
/// Adds a `RemoteViews` to the collection.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems.Builder#addItem(long,%20android.widget.RemoteViews)>
pub fn[T : IsRemoteViews] RemoteViews_RemoteCollectionItems_Builder::add_item(
  self : RemoteViews_RemoteCollectionItems_Builder,
  id : Int64,
  view : T,
) -> RemoteViews_RemoteCollectionItems_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views_remote_collection_items_builder__add_item.borrow_args(
    2,
  )
  args.set_i64(0, id)
  let held1 = view.as_remote_views().as_jobject()
  args.set_obj(1, held1)
  let value = m_remote_views_remote_collection_items_builder__add_item.invoke_obj(
    self.0,
    args,
  )
  m_remote_views_remote_collection_items_builder__add_item.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteCollectionItems_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteViews_RemoteCollectionItems_Builder::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems_Builder::add_item_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems$Builder", b"build", b"()Landroid/widget/RemoteViews$RemoteCollectionItems;",
  false,
)

///|
/// Creates the `RemoteCollectionItems` defined by this builder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems.Builder#build()>
pub fn RemoteViews_RemoteCollectionItems_Builder::build(
  self : RemoteViews_RemoteCollectionItems_Builder,
) -> RemoteViews_RemoteCollectionItems raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteCollectionItems::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteViews_RemoteCollectionItems::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems$Builder", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems.Builder#Builder()>
pub fn RemoteViews_RemoteCollectionItems_Builder::new() -> RemoteViews_RemoteCollectionItems_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_remote_views_remote_collection_items_builder__new.invoke_new_0()
  match made {
    Some(obj) => RemoteViews_RemoteCollectionItems_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteCollectionItems_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items_builder__set_has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems$Builder", b"setHasStableIds",
  b"(Z)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;", false,
)

///|
/// Sets whether the item ids are stable across changes to the underlying data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems.Builder#setHasStableIds(boolean)>
pub fn RemoteViews_RemoteCollectionItems_Builder::set_has_stable_ids(
  self : RemoteViews_RemoteCollectionItems_Builder,
  has_stable_ids : Bool,
) -> RemoteViews_RemoteCollectionItems_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views_remote_collection_items_builder__set_has_stable_ids.borrow_args(
    1,
  )
  args.set_bool(0, has_stable_ids)
  let value = m_remote_views_remote_collection_items_builder__set_has_stable_ids.invoke_obj(
    self.0,
    args,
  )
  m_remote_views_remote_collection_items_builder__set_has_stable_ids.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteCollectionItems_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteViews_RemoteCollectionItems_Builder::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems_Builder::set_has_stable_ids_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_collection_items_builder__set_view_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteCollectionItems$Builder", b"setViewTypeCount",
  b"(I)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;", false,
)

///|
/// Sets the view type count for the collection when used in an adapter.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteCollectionItems.Builder#setViewTypeCount(int)>
pub fn RemoteViews_RemoteCollectionItems_Builder::set_view_type_count(
  self : RemoteViews_RemoteCollectionItems_Builder,
  view_type_count : Int32,
) -> RemoteViews_RemoteCollectionItems_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_collection_items_builder__set_view_type_count.invoke_obj_i32(
    self.0,
    view_type_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteCollectionItems_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteViews_RemoteCollectionItems_Builder::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteCollectionItems_Builder::set_view_type_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_RemoteCollectionItems_Builder::cast(
  obj : T,
) -> RemoteViews_RemoteCollectionItems_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
