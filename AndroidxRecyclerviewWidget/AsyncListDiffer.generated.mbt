///|
/// Helper for computing the difference between two lists via `DiffUtil` on a background thread.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer>
/// java: androidx.recyclerview.widget.AsyncListDiffer
pub struct AsyncListDiffer[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListDiffer[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListDiffer[T] with fn from_jobject(
  obj,
) {
  AsyncListDiffer(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListDiffer[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncListDiffer")
}

///|
pub impl[T] Eq for AsyncListDiffer[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AsyncListDiffer[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AsyncListDiffer[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncListDiffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncListDiffer with Eq::{equal, not_equal}

///|
pub extend AsyncListDiffer with Hash::{hash_combine, hash}

///|
pub extend AsyncListDiffer with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AsyncListDiffer[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncListDiffer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncListDiffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncListDiffer {
  fn as_async_list_differ(Self) -> AsyncListDiffer[@JniRuntime.JObject]
}

///|
pub impl[T] IsAsyncListDiffer for AsyncListDiffer[T] with fn as_async_list_differ(
  self,
) {
  AsyncListDiffer::from_jobject(self.0)
}

///|
pub extend AsyncListDiffer with IsAsyncListDiffer::{as_async_list_differ}

///|
pub impl[T] @JavaLang.IsObject for AsyncListDiffer[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncListDiffer with @JavaLang.IsObject::{as_object}

///|
let m_async_list_differ__add_list_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"addListListener", b"(Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;)V",
  false,
)

///|
/// Add a ListListener to receive updates when the current List changes.
/// signature: (Landroidx/recyclerview/widget/AsyncListDiffer$ListListener<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#addListListener(androidx.recyclerview.widget.AsyncListDiffer.ListListener)>
pub fn[T, W : IsAsyncListDiffer_ListListener] AsyncListDiffer::add_list_listener(
  self : AsyncListDiffer[T],
  listener : W,
) -> Unit {
  m_async_list_differ__add_list_listener.invoke_void_obj(
    self.0,
    listener.as_async_list_differ_list_listener().as_jobject(),
  )
}

///|
let m_async_list_differ__current_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"getCurrentList", b"()Ljava/util/List;",
  false,
)

///|
/// Get the current List - any diffing to present this list has already been computed and dispatched via the ListUpdateCallback.
/// signature: ()Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#getCurrentList()>
pub fn[T] AsyncListDiffer::current_list(
  self : AsyncListDiffer[T],
) -> @JavaUtil.List[T] {
  let value = m_async_list_differ__current_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_async_list_differ__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"<init>", b"(Landroidx/recyclerview/widget/ListUpdateCallback;Landroidx/recyclerview/widget/AsyncDifferConfig;)V",
  false,
)

///|
/// Create a AsyncListDiffer with the provided config, and ListUpdateCallback to dispatch updates to.
/// signature: (Landroidx/recyclerview/widget/ListUpdateCallback;Landroidx/recyclerview/widget/AsyncDifferConfig<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#AsyncListDiffer(androidx.recyclerview.widget.ListUpdateCallback,%20androidx.recyclerview.widget.AsyncDifferConfig)>
pub fn[T, T0 : IsListUpdateCallback, T1 : IsAsyncDifferConfig] AsyncListDiffer::new(
  list_update_callback : T0,
  config : T1,
) -> AsyncListDiffer[T] {
  let args = m_async_list_differ__new.borrow_args(2)
  let held0 = list_update_callback.as_list_update_callback().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_async_differ_config().as_jobject()
  args.set_obj(1, held1)
  let made = m_async_list_differ__new.invoke_new(args)
  m_async_list_differ__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AsyncListDiffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncListDiffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_list_differ__new_adapter_item_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"<init>", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V",
  false,
)

///|
/// Convenience for `AsyncListDiffer(new AdapterListUpdateCallback(adapter),` new AsyncDifferConfig.Builder().setDiffCallback(diffCallback).build());}
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/DiffUtil$ItemCallback<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#AsyncListDiffer(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.DiffUtil.ItemCallback)>
pub fn[T, T0 : IsRecyclerView_Adapter, T1 : IsDiffUtil_ItemCallback] AsyncListDiffer::new_adapter_item_callback(
  adapter : T0,
  diff_callback : T1,
) -> AsyncListDiffer[T] {
  let args = m_async_list_differ__new_adapter_item_callback.borrow_args(2)
  let held0 = adapter.as_recycler_view_adapter().as_jobject()
  args.set_obj(0, held0)
  let held1 = diff_callback.as_diff_util_item_callback().as_jobject()
  args.set_obj(1, held1)
  let made = m_async_list_differ__new_adapter_item_callback.invoke_new(args)
  m_async_list_differ__new_adapter_item_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AsyncListDiffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncListDiffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_list_differ__remove_list_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"removeListListener", b"(Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;)V",
  false,
)

///|
/// Remove a previously registered ListListener.
/// signature: (Landroidx/recyclerview/widget/AsyncListDiffer$ListListener<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#removeListListener(androidx.recyclerview.widget.AsyncListDiffer.ListListener)>
pub fn[T, W : IsAsyncListDiffer_ListListener] AsyncListDiffer::remove_list_listener(
  self : AsyncListDiffer[T],
  listener : W,
) -> Unit {
  m_async_list_differ__remove_list_listener.invoke_void_obj(
    self.0,
    listener.as_async_list_differ_list_listener().as_jobject(),
  )
}

///|
let m_async_list_differ__submit_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"submitList", b"(Ljava/util/List;)V",
  false,
)

///|
/// Pass a new List to the AdapterHelper.
/// signature: (Ljava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#submitList(java.util.List)>
pub fn[T, W : @JavaUtil.IsList] AsyncListDiffer::submit_list(
  self : AsyncListDiffer[T],
  new_list : W?,
) -> Unit {
  let held0 = match new_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_async_list_differ__submit_list.invoke_void_obj(self.0, held0)
}

///|
let m_async_list_differ__submit_list_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer", b"submitList", b"(Ljava/util/List;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Pass a new List to the AdapterHelper.
/// signature: (Ljava/util/List<TT;>;Ljava/lang/Runnable;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer#submitList(java.util.List,%20java.lang.Runnable)>
pub fn[T, T0 : @JavaUtil.IsList, T1 : @JavaLang.IsRunnable] AsyncListDiffer::submit_list_runnable(
  self : AsyncListDiffer[T],
  new_list : T0?,
  commit_callback : T1?,
) -> Unit {
  let held0 = match new_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  let held1 = match commit_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  m_async_list_differ__submit_list_runnable.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AsyncListDiffer::cast(
  obj : W,
) -> AsyncListDiffer[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
