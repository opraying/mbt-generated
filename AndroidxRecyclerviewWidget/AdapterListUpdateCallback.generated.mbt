/// ListUpdateCallback that dispatches update events to the given adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AdapterListUpdateCallback>
/// java: androidx.recyclerview.widget.AdapterListUpdateCallback
pub struct AdapterListUpdateCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AdapterListUpdateCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AdapterListUpdateCallback with from_jobject(obj) {
  AdapterListUpdateCallback(obj)
}

pub impl @JniRuntime.JavaObject for AdapterListUpdateCallback with static_class_name() {
  Some(b"androidx/recyclerview/widget/AdapterListUpdateCallback")
}

pub impl Eq for AdapterListUpdateCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AdapterListUpdateCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AdapterListUpdateCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AdapterListUpdateCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AdapterListUpdateCallback with Eq::{equal, not_equal}

pub extend AdapterListUpdateCallback with Hash::{hash_combine, hash}

pub extend AdapterListUpdateCallback with Show::{output, to_string}

pub impl @debug.Debug for AdapterListUpdateCallback with to_repr(self) {
  @debug.Repr::opaque_("AdapterListUpdateCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend AdapterListUpdateCallback with @debug.Debug::{to_repr}

pub(open) trait IsAdapterListUpdateCallback {
  as_adapter_list_update_callback(Self) -> AdapterListUpdateCallback
}

pub impl IsAdapterListUpdateCallback for AdapterListUpdateCallback with as_adapter_list_update_callback(self) {
  self
}

pub extend AdapterListUpdateCallback with IsAdapterListUpdateCallback::{as_adapter_list_update_callback}

pub impl IsListUpdateCallback for AdapterListUpdateCallback with as_list_update_callback(self) {
  ListUpdateCallback::from_jobject(self.0)
}

pub extend AdapterListUpdateCallback with IsListUpdateCallback::{as_list_update_callback}

pub impl @JavaLang.IsObject for AdapterListUpdateCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AdapterListUpdateCallback with @JavaLang.IsObject::{as_object}

let m_adapter_list_update_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/AdapterListUpdateCallback", b"<init>", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V", false)
/// Creates an AdapterListUpdateCallback that will dispatch update events to the given adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AdapterListUpdateCallback#AdapterListUpdateCallback(androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T : IsRecyclerView_Adapter] AdapterListUpdateCallback::new(adapter : T) -> AdapterListUpdateCallback {
  let made = m_adapter_list_update_callback__new.invoke_new_obj(adapter.as_recycler_view_adapter().as_jobject())
  match made {
    Some(obj) => AdapterListUpdateCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdapterListUpdateCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_adapter_list_update_callback__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/AdapterListUpdateCallback", b"onChanged", b"(IILjava/lang/Object;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AdapterListUpdateCallback#onChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AdapterListUpdateCallback::on_changed(self : AdapterListUpdateCallback, position : Int, count : Int, payload : T) -> Unit {
  let args = m_adapter_list_update_callback__on_changed.borrow_args(3)
  args.set_i32(0, position)
  args.set_i32(1, count)
  let held2 = payload.as_object().as_jobject()
  args.set_obj(2, held2)
  m_adapter_list_update_callback__on_changed.invoke_void(self.0, args)
  m_adapter_list_update_callback__on_changed.release_args()
  @JniRuntime.keepalive(held2)
}

let m_adapter_list_update_callback__on_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/AdapterListUpdateCallback", b"onInserted", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AdapterListUpdateCallback#onInserted(int,%20int)>
pub fn AdapterListUpdateCallback::on_inserted(self : AdapterListUpdateCallback, position : Int, count : Int) -> Unit {
  let args = m_adapter_list_update_callback__on_inserted.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_adapter_list_update_callback__on_inserted.invoke_void(self.0, args)
  m_adapter_list_update_callback__on_inserted.release_args()
}

let m_adapter_list_update_callback__on_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/AdapterListUpdateCallback", b"onMoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AdapterListUpdateCallback#onMoved(int,%20int)>
pub fn AdapterListUpdateCallback::on_moved(self : AdapterListUpdateCallback, from_position : Int, to_position : Int) -> Unit {
  let args = m_adapter_list_update_callback__on_moved.borrow_args(2)
  args.set_i32(0, from_position)
  args.set_i32(1, to_position)
  m_adapter_list_update_callback__on_moved.invoke_void(self.0, args)
  m_adapter_list_update_callback__on_moved.release_args()
}

let m_adapter_list_update_callback__on_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/AdapterListUpdateCallback", b"onRemoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AdapterListUpdateCallback#onRemoved(int,%20int)>
pub fn AdapterListUpdateCallback::on_removed(self : AdapterListUpdateCallback, position : Int, count : Int) -> Unit {
  let args = m_adapter_list_update_callback__on_removed.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_adapter_list_update_callback__on_removed.invoke_void(self.0, args)
  m_adapter_list_update_callback__on_removed.release_args()
}

pub fn[T : @JniRuntime.JavaObject] AdapterListUpdateCallback::cast(obj : T) -> AdapterListUpdateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

