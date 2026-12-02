/// Observer base class for watching changes to an `Adapter`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver>
/// java: androidx.recyclerview.widget.RecyclerView$AdapterDataObserver
pub struct RecyclerView_AdapterDataObserver(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerView_AdapterDataObserver with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerView_AdapterDataObserver with from_jobject(obj) {
  RecyclerView_AdapterDataObserver(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerView_AdapterDataObserver with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver")
}

pub impl Eq for RecyclerView_AdapterDataObserver with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerView_AdapterDataObserver with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerView_AdapterDataObserver with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerView_AdapterDataObserver with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerView_AdapterDataObserver with Eq::{equal, not_equal}

pub extend RecyclerView_AdapterDataObserver with Hash::{hash_combine, hash}

pub extend RecyclerView_AdapterDataObserver with Show::{output, to_string}

pub impl @debug.Debug for RecyclerView_AdapterDataObserver with to_repr(self) {
  @debug.Repr::opaque_("RecyclerView_AdapterDataObserver", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerView_AdapterDataObserver with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerView_AdapterDataObserver {
  as_recycler_view_adapter_data_observer(Self) -> RecyclerView_AdapterDataObserver
}

pub impl IsRecyclerView_AdapterDataObserver for RecyclerView_AdapterDataObserver with as_recycler_view_adapter_data_observer(self) {
  self
}

pub extend RecyclerView_AdapterDataObserver with IsRecyclerView_AdapterDataObserver::{as_recycler_view_adapter_data_observer}

pub impl @JavaLang.IsObject for RecyclerView_AdapterDataObserver with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerView_AdapterDataObserver with @JavaLang.IsObject::{as_object}

let m_recycler_view_adapter_data_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#AdapterDataObserver()>
pub fn RecyclerView_AdapterDataObserver::new() -> RecyclerView_AdapterDataObserver {
  let made = m_recycler_view_adapter_data_observer__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_AdapterDataObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_AdapterDataObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_recycler_view_adapter_data_observer__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onChanged", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onChanged()>
pub fn RecyclerView_AdapterDataObserver::on_changed(self : RecyclerView_AdapterDataObserver) -> Unit {
  m_recycler_view_adapter_data_observer__on_changed.invoke_void_0(self.0)
}

let m_recycler_view_adapter_data_observer__on_item_range_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onItemRangeChanged", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onItemRangeChanged(int,%20int)>
pub fn RecyclerView_AdapterDataObserver::on_item_range_changed(self : RecyclerView_AdapterDataObserver, position_start : Int, item_count : Int) -> Unit {
  let args = m_recycler_view_adapter_data_observer__on_item_range_changed.borrow_args(2)
  args.set_i32(0, position_start)
  args.set_i32(1, item_count)
  m_recycler_view_adapter_data_observer__on_item_range_changed.invoke_void(self.0, args)
  m_recycler_view_adapter_data_observer__on_item_range_changed.release_args()
}

let m_recycler_view_adapter_data_observer__on_item_range_changed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onItemRangeChanged", b"(IILjava/lang/Object;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onItemRangeChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecyclerView_AdapterDataObserver::on_item_range_changed_object(self : RecyclerView_AdapterDataObserver, position_start : Int, item_count : Int, payload : T?) -> Unit {
  let args = m_recycler_view_adapter_data_observer__on_item_range_changed_object.borrow_args(3)
  args.set_i32(0, position_start)
  args.set_i32(1, item_count)
  let held2 = match payload {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  m_recycler_view_adapter_data_observer__on_item_range_changed_object.invoke_void(self.0, args)
  m_recycler_view_adapter_data_observer__on_item_range_changed_object.release_args()
  @JniRuntime.keepalive(held2)
}

let m_recycler_view_adapter_data_observer__on_item_range_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onItemRangeInserted", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onItemRangeInserted(int,%20int)>
pub fn RecyclerView_AdapterDataObserver::on_item_range_inserted(self : RecyclerView_AdapterDataObserver, position_start : Int, item_count : Int) -> Unit {
  let args = m_recycler_view_adapter_data_observer__on_item_range_inserted.borrow_args(2)
  args.set_i32(0, position_start)
  args.set_i32(1, item_count)
  m_recycler_view_adapter_data_observer__on_item_range_inserted.invoke_void(self.0, args)
  m_recycler_view_adapter_data_observer__on_item_range_inserted.release_args()
}

let m_recycler_view_adapter_data_observer__on_item_range_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onItemRangeMoved", b"(III)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onItemRangeMoved(int,%20int,%20int)>
pub fn RecyclerView_AdapterDataObserver::on_item_range_moved(self : RecyclerView_AdapterDataObserver, from_position : Int, to_position : Int, item_count : Int) -> Unit {
  let args = m_recycler_view_adapter_data_observer__on_item_range_moved.borrow_args(3)
  args.set_i32(0, from_position)
  args.set_i32(1, to_position)
  args.set_i32(2, item_count)
  m_recycler_view_adapter_data_observer__on_item_range_moved.invoke_void(self.0, args)
  m_recycler_view_adapter_data_observer__on_item_range_moved.release_args()
}

let m_recycler_view_adapter_data_observer__on_item_range_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onItemRangeRemoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onItemRangeRemoved(int,%20int)>
pub fn RecyclerView_AdapterDataObserver::on_item_range_removed(self : RecyclerView_AdapterDataObserver, position_start : Int, item_count : Int) -> Unit {
  let args = m_recycler_view_adapter_data_observer__on_item_range_removed.borrow_args(2)
  args.set_i32(0, position_start)
  args.set_i32(1, item_count)
  m_recycler_view_adapter_data_observer__on_item_range_removed.invoke_void(self.0, args)
  m_recycler_view_adapter_data_observer__on_item_range_removed.release_args()
}

let m_recycler_view_adapter_data_observer__on_state_restoration_policy_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver", b"onStateRestorationPolicyChanged", b"()V", false)
/// Called when the `Adapter.StateRestorationPolicy` of the `Adapter` changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.AdapterDataObserver#onStateRestorationPolicyChanged()>
pub fn RecyclerView_AdapterDataObserver::on_state_restoration_policy_changed(self : RecyclerView_AdapterDataObserver) -> Unit {
  m_recycler_view_adapter_data_observer__on_state_restoration_policy_changed.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] RecyclerView_AdapterDataObserver::cast(obj : T) -> RecyclerView_AdapterDataObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

