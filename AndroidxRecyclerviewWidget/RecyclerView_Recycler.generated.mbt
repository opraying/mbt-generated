/// A Recycler is responsible for managing scrapped or detached item views for reuse.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler>
/// java: androidx.recyclerview.widget.RecyclerView$Recycler
pub struct RecyclerView_Recycler(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerView_Recycler with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerView_Recycler with from_jobject(obj) {
  RecyclerView_Recycler(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerView_Recycler with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$Recycler")
}

pub impl Eq for RecyclerView_Recycler with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerView_Recycler with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerView_Recycler with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerView_Recycler with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerView_Recycler with Eq::{equal, not_equal}

pub extend RecyclerView_Recycler with Hash::{hash_combine, hash}

pub extend RecyclerView_Recycler with Show::{output, to_string}

pub impl @debug.Debug for RecyclerView_Recycler with to_repr(self) {
  @debug.Repr::opaque_("RecyclerView_Recycler", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerView_Recycler with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerView_Recycler {
  as_recycler_view_recycler(Self) -> RecyclerView_Recycler
}

pub impl IsRecyclerView_Recycler for RecyclerView_Recycler with as_recycler_view_recycler(self) {
  self
}

pub extend RecyclerView_Recycler with IsRecyclerView_Recycler::{as_recycler_view_recycler}

pub impl @JavaLang.IsObject for RecyclerView_Recycler with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerView_Recycler with @JavaLang.IsObject::{as_object}

let m_recycler_view_recycler__bind_view_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"bindViewToPosition", b"(Landroid/view/View;I)V", false)
/// Binds the given View to the position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#bindViewToPosition(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_Recycler::bind_view_to_position(self : RecyclerView_Recycler, view : T, position : Int) -> Unit {
  let args = m_recycler_view_recycler__bind_view_to_position.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  m_recycler_view_recycler__bind_view_to_position.invoke_void(self.0, args)
  m_recycler_view_recycler__bind_view_to_position.release_args()
  @JniRuntime.keepalive(held0)
}

let m_recycler_view_recycler__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"clear", b"()V", false)
/// Clear scrap views out of this recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#clear()>
pub fn RecyclerView_Recycler::clear(self : RecyclerView_Recycler) -> Unit {
  m_recycler_view_recycler__clear.invoke_void_0(self.0)
}

let m_recycler_view_recycler__convert_pre_layout_position_to_post_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"convertPreLayoutPositionToPostLayout", b"(I)I", false)
/// RecyclerView provides artificial position range (item count) in pre-layout state and automatically maps these positions to `Adapter` positions when `#getViewForPosition(int)` or `#bindViewToPosition(View, int)`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#convertPreLayoutPositionToPostLayout(int)>
pub fn RecyclerView_Recycler::convert_pre_layout_position_to_post_layout(self : RecyclerView_Recycler, position : Int) -> Int {
  let value = m_recycler_view_recycler__convert_pre_layout_position_to_post_layout.invoke_i32_i32(self.0, position)
  value
}

let m_recycler_view_recycler__get_view_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"getViewForPosition", b"(I)Landroid/view/View;", false)
/// Obtain a view initialized for the given position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#getViewForPosition(int)>
pub fn RecyclerView_Recycler::get_view_for_position(self : RecyclerView_Recycler, position : Int) -> @AndroidView.View {
  let value = m_recycler_view_recycler__get_view_for_position.invoke_obj_i32(self.0, position)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

let m_recycler_view_recycler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"<init>", b"(Landroidx/recyclerview/widget/RecyclerView;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#Recycler(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] RecyclerView_Recycler::new(arg0 : T) -> RecyclerView_Recycler {
  let made = m_recycler_view_recycler__new.invoke_new_obj(arg0.as_recycler_view().as_jobject())
  match made {
    Some(obj) => RecyclerView_Recycler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_Recycler::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_recycler_view_recycler__recycle_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"recycleView", b"(Landroid/view/View;)V", false)
/// Recycle a detached view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#recycleView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_Recycler::recycle_view(self : RecyclerView_Recycler, view : T) -> Unit {
  m_recycler_view_recycler__recycle_view.invoke_void_obj(self.0, view.as_view().as_jobject())
}

let m_recycler_view_recycler__scrap_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"getScrapList", b"()Ljava/util/List;", false)
/// Returns an unmodifiable list of ViewHolders that are currently in the scrap list.
/// signature: ()Ljava/util/List<Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#getScrapList()>
pub fn RecyclerView_Recycler::scrap_list(self : RecyclerView_Recycler) -> @JavaUtil.List[RecyclerView_ViewHolder] {
  let value = m_recycler_view_recycler__scrap_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

let m_recycler_view_recycler__set_view_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$Recycler", b"setViewCacheSize", b"(I)V", false)
/// Set the maximum number of detached, valid views we should retain for later use.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Recycler#setViewCacheSize(int)>
pub fn RecyclerView_Recycler::set_view_cache_size(self : RecyclerView_Recycler, view_count : Int) -> Unit {
  m_recycler_view_recycler__set_view_cache_size.invoke_void_i32(self.0, view_count)
}

pub fn[T : @JniRuntime.JavaObject] RecyclerView_Recycler::cast(obj : T) -> RecyclerView_Recycler? {
  @JniRuntime.cast(obj.as_jobject())
}

