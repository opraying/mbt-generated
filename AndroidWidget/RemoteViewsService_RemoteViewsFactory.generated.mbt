///|
/// An interface for an adapter between a remote collection view (ListView, GridView, etc) and the underlying data for that view.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory>
/// java: android.widget.RemoteViewsService$RemoteViewsFactory
pub struct RemoteViewsService_RemoteViewsFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViewsService_RemoteViewsFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViewsService_RemoteViewsFactory with fn from_jobject(
  obj,
) {
  RemoteViewsService_RemoteViewsFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViewsService_RemoteViewsFactory with fn static_class_name() {
  Some(b"android/widget/RemoteViewsService$RemoteViewsFactory")
}

///|
pub impl Eq for RemoteViewsService_RemoteViewsFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViewsService_RemoteViewsFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViewsService_RemoteViewsFactory with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViewsService_RemoteViewsFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViewsService_RemoteViewsFactory with Eq::{equal, not_equal}

///|
pub extend RemoteViewsService_RemoteViewsFactory with Hash::{hash_combine, hash}

///|
pub extend RemoteViewsService_RemoteViewsFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViewsService_RemoteViewsFactory with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteViewsService_RemoteViewsFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViewsService_RemoteViewsFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViewsService_RemoteViewsFactory {
  fn as_remote_views_service_remote_views_factory(Self) -> RemoteViewsService_RemoteViewsFactory
}

///|
pub impl IsRemoteViewsService_RemoteViewsFactory for RemoteViewsService_RemoteViewsFactory with fn as_remote_views_service_remote_views_factory(
  self,
) {
  self
}

///|
pub extend RemoteViewsService_RemoteViewsFactory with IsRemoteViewsService_RemoteViewsFactory::{
  as_remote_views_service_remote_views_factory,
}

///|
pub impl @JavaLang.IsObject for RemoteViewsService_RemoteViewsFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViewsService_RemoteViewsFactory with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_views_service_remote_views_factory__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"getCount", b"()I", false,
)

///|
/// See `Adapter#getCount()`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#getCount()>
pub fn RemoteViewsService_RemoteViewsFactory::count(
  self : RemoteViewsService_RemoteViewsFactory,
) -> Int32 {
  let value = m_remote_views_service_remote_views_factory__count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_remote_views_service_remote_views_factory__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"getItemId", b"(I)J",
  false,
)

///|
/// See `Adapter#getItemId(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#getItemId(int)>
pub fn RemoteViewsService_RemoteViewsFactory::get_item_id(
  self : RemoteViewsService_RemoteViewsFactory,
  position : Int32,
) -> Int64 {
  let value = m_remote_views_service_remote_views_factory__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
let m_remote_views_service_remote_views_factory__get_view_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"getViewAt", b"(I)Landroid/widget/RemoteViews;",
  false,
)

///|
/// See `Adapter#getView(int, android.view.View, android.view.ViewGroup)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#getViewAt(int)>
pub fn RemoteViewsService_RemoteViewsFactory::get_view_at(
  self : RemoteViewsService_RemoteViewsFactory,
  position : Int32,
) -> RemoteViews? {
  let value = m_remote_views_service_remote_views_factory__get_view_at.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(RemoteViews::from_jobject(obj))
  }
}

///|
let m_remote_views_service_remote_views_factory__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"hasStableIds", b"()Z",
  false,
)

///|
/// See `Adapter#hasStableIds()`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#hasStableIds()>
pub fn RemoteViewsService_RemoteViewsFactory::has_stable_ids(
  self : RemoteViewsService_RemoteViewsFactory,
) -> Bool {
  let value = m_remote_views_service_remote_views_factory__has_stable_ids.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_remote_views_service_remote_views_factory__loading_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"getLoadingView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// This allows for the use of a custom loading view which appears between the time that `#getViewAt(int)` is called and returns.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#getLoadingView()>
pub fn RemoteViewsService_RemoteViewsFactory::loading_view(
  self : RemoteViewsService_RemoteViewsFactory,
) -> RemoteViews? {
  let value = m_remote_views_service_remote_views_factory__loading_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RemoteViews::from_jobject(obj))
  }
}

///|
let m_remote_views_service_remote_views_factory__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"onCreate", b"()V", false,
)

///|
/// Called when your factory is first constructed.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#onCreate()>
pub fn RemoteViewsService_RemoteViewsFactory::on_create(
  self : RemoteViewsService_RemoteViewsFactory,
) -> Unit {
  m_remote_views_service_remote_views_factory__on_create.invoke_void_0(self.0)
}

///|
let m_remote_views_service_remote_views_factory__on_data_set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"onDataSetChanged", b"()V",
  false,
)

///|
/// Called when notifyDataSetChanged() is triggered on the remote adapter.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#onDataSetChanged()>
pub fn RemoteViewsService_RemoteViewsFactory::on_data_set_changed(
  self : RemoteViewsService_RemoteViewsFactory,
) -> Unit {
  m_remote_views_service_remote_views_factory__on_data_set_changed.invoke_void_0(
    self.0,
  )
}

///|
let m_remote_views_service_remote_views_factory__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"onDestroy", b"()V",
  false,
)

///|
/// Called when the last RemoteViewsAdapter that is associated with this factory is unbound.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#onDestroy()>
pub fn RemoteViewsService_RemoteViewsFactory::on_destroy(
  self : RemoteViewsService_RemoteViewsFactory,
) -> Unit {
  m_remote_views_service_remote_views_factory__on_destroy.invoke_void_0(self.0)
}

///|
let m_remote_views_service_remote_views_factory__view_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViewsService$RemoteViewsFactory", b"getViewTypeCount", b"()I",
  false,
)

///|
/// See `Adapter#getViewTypeCount()`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViewsService.RemoteViewsFactory#getViewTypeCount()>
pub fn RemoteViewsService_RemoteViewsFactory::view_type_count(
  self : RemoteViewsService_RemoteViewsFactory,
) -> Int32 {
  let value = m_remote_views_service_remote_views_factory__view_type_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViewsService_RemoteViewsFactory::cast(
  obj : T,
) -> RemoteViewsService_RemoteViewsFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.RemoteViewsService$RemoteViewsFactory`.
pub fn RemoteViewsService_RemoteViewsFactory::implement(
  on_create? : () -> Unit raise?,
  on_data_set_changed? : () -> Unit raise?,
  on_destroy? : () -> Unit raise?,
  count? : () -> Int32 raise?,
  get_view_at? : (Int32) -> RemoteViews? raise?,
  loading_view? : () -> RemoteViews? raise?,
  view_type_count? : () -> Int32 raise?,
  get_item_id? : (Int32) -> Int64 raise?,
  has_stable_ids? : () -> Bool raise?,
) -> RemoteViewsService_RemoteViewsFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/RemoteViewsService$RemoteViewsFactory"],
    (__sig, __args) => {
      if __sig == "onCreate()V" {
        match on_create {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onDataSetChanged()V" {
        match on_data_set_changed {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onDestroy()V" {
        match on_destroy {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "getCount()I" {
        match count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getViewAt(I)Landroid/widget/RemoteViews;" &&
        __args.length() >= 1 {
        match get_view_at {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig == "getLoadingView()Landroid/widget/RemoteViews;" {
        match loading_view {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "getViewTypeCount()I" {
        match view_type_count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getItemId(I)J" && __args.length() >= 1 {
        match get_item_id {
          None => Some(@JniRuntime.box_long(0L))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_long(__cb(__a0)))
          }
        }
      } else if __sig == "hasStableIds()Z" {
        match has_stable_ids {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  RemoteViewsService_RemoteViewsFactory::from_jobject(__proxy)
}
