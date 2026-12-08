///|
/// Adapter that exposes data from a `android.database.Cursor Cursor` to a `android.widget.ListView ListView` widget.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter>
/// java: android.widget.CursorAdapter
pub struct CursorAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorAdapter with fn from_jobject(obj) {
  CursorAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorAdapter with fn static_class_name() {
  Some(b"android/widget/CursorAdapter")
}

///|
pub impl Eq for CursorAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorAdapter with Eq::{equal, not_equal}

///|
pub extend CursorAdapter with Hash::{hash_combine, hash}

///|
pub extend CursorAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorAdapter {
  fn as_cursor_adapter(Self) -> CursorAdapter
}

///|
pub impl IsCursorAdapter for CursorAdapter with fn as_cursor_adapter(self) {
  self
}

///|
pub extend CursorAdapter with IsCursorAdapter::{as_cursor_adapter}

///|
pub impl IsAdapter for CursorAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsAdapter::{as_adapter}

///|
pub impl IsBaseAdapter for CursorAdapter with fn as_base_adapter(self) {
  BaseAdapter::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsBaseAdapter::{as_base_adapter}

///|
pub impl IsFilterable for CursorAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsFilterable::{as_filterable}

///|
pub impl IsListAdapter for CursorAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsSpinnerAdapter for CursorAdapter with fn as_spinner_adapter(self) {
  SpinnerAdapter::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl IsThemedSpinnerAdapter for CursorAdapter with fn as_themed_spinner_adapter(
  self,
) {
  ThemedSpinnerAdapter::from_jobject(self.0)
}

///|
pub extend CursorAdapter with IsThemedSpinnerAdapter::{
  as_themed_spinner_adapter,
}

///|
pub impl @JavaLang.IsObject for CursorAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorAdapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#FLAG_AUTO_REQUERY>
pub const CursorAdapter_FLAG_AUTO_REQUERY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#FLAG_REGISTER_CONTENT_OBSERVER>
pub const CursorAdapter_FLAG_REGISTER_CONTENT_OBSERVER : Int32 = 2

///|
let m_cursor_adapter__bind_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"bindView", b"(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V",
  false,
)

///|
/// Bind an existing view to the data pointed to by cursor
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#bindView(android.view.View,%20android.content.Context,%20android.database.Cursor)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] CursorAdapter::bind_view(
  self : CursorAdapter,
  view : T0,
  context : T1,
  cursor : T2,
) -> Unit {
  let args = m_cursor_adapter__bind_view.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_cursor().as_jobject()
  args.set_obj(2, held2)
  m_cursor_adapter__bind_view.invoke_void(self.0, args)
  m_cursor_adapter__bind_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_cursor_adapter__change_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"changeCursor", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Change the underlying cursor to a new cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#changeCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorAdapter::change_cursor(
  self : CursorAdapter,
  cursor : T,
) -> Unit {
  m_cursor_adapter__change_cursor.invoke_void_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
}

///|
let m_cursor_adapter__convert_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"convertToString", b"(Landroid/database/Cursor;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Converts the cursor into a CharSequence.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorAdapter::convert_to_string(
  self : CursorAdapter,
  cursor : T,
) -> @JavaLang.CharSequence? {
  let value = m_cursor_adapter__convert_to_string.invoke_obj_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getCount()>
pub fn CursorAdapter::count(self : CursorAdapter) -> Int32 {
  let value = m_cursor_adapter__count.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_adapter__cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getCursor", b"()Landroid/database/Cursor;",
  false,
)

///|
/// Returns the cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getCursor()>
pub fn CursorAdapter::cursor(self : CursorAdapter) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_adapter__cursor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getDropDownViewTheme", b"()Landroid/content/res/Resources$Theme;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getDropDownViewTheme()>
pub fn CursorAdapter::drop_down_view_theme(
  self : CursorAdapter,
) -> @AndroidContentRes.Resources_Theme? {
  let value = m_cursor_adapter__drop_down_view_theme.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources_Theme::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getFilter", b"()Landroid/widget/Filter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getFilter()>
pub fn CursorAdapter::filter(self : CursorAdapter) -> Filter? {
  let value = m_cursor_adapter__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Filter::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__filter_query_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getFilterQueryProvider", b"()Landroid/widget/FilterQueryProvider;",
  false,
)

///|
/// Returns the query filter provider used for filtering.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getFilterQueryProvider()>
pub fn CursorAdapter::filter_query_provider(
  self : CursorAdapter,
) -> FilterQueryProvider? {
  let value = m_cursor_adapter__filter_query_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FilterQueryProvider::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__get_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getDropDownView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] CursorAdapter::get_drop_down_view(
  self : CursorAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_cursor_adapter__get_drop_down_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_cursor_adapter__get_drop_down_view.invoke_obj(self.0, args)
  m_cursor_adapter__get_drop_down_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getItem", b"(I)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getItem(int)>
pub fn CursorAdapter::get_item(
  self : CursorAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  let value = m_cursor_adapter__get_item.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getItemId(int)>
pub fn CursorAdapter::get_item_id(
  self : CursorAdapter,
  position : Int32,
) -> Int64 {
  let value = m_cursor_adapter__get_item_id.invoke_i64_i32(self.0, position)
  value
}

///|
let m_cursor_adapter__get_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"getView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] CursorAdapter::get_view(
  self : CursorAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_cursor_adapter__get_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_cursor_adapter__get_view.invoke_obj(self.0, args)
  m_cursor_adapter__get_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"hasStableIds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#hasStableIds()>
pub fn CursorAdapter::has_stable_ids(self : CursorAdapter) -> Bool {
  let value = m_cursor_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_adapter__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"init", b"(Landroid/content/Context;Landroid/database/Cursor;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#init(android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] CursorAdapter::init(
  self : CursorAdapter,
  context : T0,
  c : T1,
  auto_requery : Bool,
) -> Unit {
  let args = m_cursor_adapter__init.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, auto_requery)
  m_cursor_adapter__init.invoke_void(self.0, args)
  m_cursor_adapter__init.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_cursor_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;)V",
  false,
)

///|
/// Constructor that always enables auto-requery.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#CursorAdapter(android.content.Context,%20android.database.Cursor)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] CursorAdapter::new(
  context : T0,
  c : T1,
) -> CursorAdapter {
  let args = m_cursor_adapter__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cursor().as_jobject()
  args.set_obj(1, held1)
  let made = m_cursor_adapter__new.invoke_new(args)
  m_cursor_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_adapter__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;Z)V",
  false,
)

///|
/// Constructor that allows control over auto-requery.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#CursorAdapter(android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] CursorAdapter::new_bool(
  context : T0,
  c : T1,
  auto_requery : Bool,
) -> CursorAdapter {
  let args = m_cursor_adapter__new_bool.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, auto_requery)
  let made = m_cursor_adapter__new_bool.invoke_new(args)
  m_cursor_adapter__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_adapter__new_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"newDropDownView", b"(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Makes a new drop down view to hold the data pointed to by cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#newDropDownView(android.content.Context,%20android.database.Cursor,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T2 : @AndroidView.IsViewGroup,
] CursorAdapter::new_drop_down_view(
  self : CursorAdapter,
  context : T0,
  cursor : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_cursor_adapter__new_drop_down_view.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_cursor_adapter__new_drop_down_view.invoke_obj(self.0, args)
  m_cursor_adapter__new_drop_down_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;I)V",
  false,
)

///|
/// Recommended constructor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#CursorAdapter(android.content.Context,%20android.database.Cursor,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] CursorAdapter::new_int(
  context : T0,
  c : T1,
  flags : Int32,
) -> CursorAdapter {
  let args = m_cursor_adapter__new_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let made = m_cursor_adapter__new_int.invoke_new(args)
  m_cursor_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_adapter__new_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"newView", b"(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Makes a new view to hold the data pointed to by cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#newView(android.content.Context,%20android.database.Cursor,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T2 : @AndroidView.IsViewGroup,
] CursorAdapter::new_view(
  self : CursorAdapter,
  context : T0,
  cursor : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_cursor_adapter__new_view.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_cursor_adapter__new_view.invoke_obj(self.0, args)
  m_cursor_adapter__new_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"onContentChanged", b"()V", false,
)

///|
/// Called when the `ContentObserver` on the cursor receives a change notification.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#onContentChanged()>
pub fn CursorAdapter::on_content_changed(self : CursorAdapter) -> Unit {
  m_cursor_adapter__on_content_changed.invoke_void_0(self.0)
}

///|
let m_cursor_adapter__run_query_on_background_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"runQueryOnBackgroundThread", b"(Ljava/lang/CharSequence;)Landroid/database/Cursor;",
  false,
)

///|
/// Runs a query with the specified constraint.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#runQueryOnBackgroundThread(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CursorAdapter::run_query_on_background_thread(
  self : CursorAdapter,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_adapter__run_query_on_background_thread.invoke_obj_obj(
    self.0,
    constraint.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_adapter__set_drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"setDropDownViewTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Sets the `Resources.Theme` against which drop-down views are inflated.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] CursorAdapter::set_drop_down_view_theme(
  self : CursorAdapter,
  theme : T,
) -> Unit {
  m_cursor_adapter__set_drop_down_view_theme.invoke_void_obj(
    self.0,
    theme.as_resources_theme().as_jobject(),
  )
}

///|
let m_cursor_adapter__set_filter_query_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"setFilterQueryProvider", b"(Landroid/widget/FilterQueryProvider;)V",
  false,
)

///|
/// Sets the query filter provider used to filter the current Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#setFilterQueryProvider(android.widget.FilterQueryProvider)>
pub fn[T : IsFilterQueryProvider] CursorAdapter::set_filter_query_provider(
  self : CursorAdapter,
  filter_query_provider : T,
) -> Unit {
  m_cursor_adapter__set_filter_query_provider.invoke_void_obj(
    self.0,
    filter_query_provider.as_filter_query_provider().as_jobject(),
  )
}

///|
let m_cursor_adapter__swap_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorAdapter", b"swapCursor", b"(Landroid/database/Cursor;)Landroid/database/Cursor;",
  false,
)

///|
/// Swap in a new Cursor, returning the old Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#swapCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorAdapter::swap_cursor(
  self : CursorAdapter,
  new_cursor : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_adapter__swap_cursor.invoke_obj_obj(
    self.0,
    new_cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorAdapter::cast(
  obj : T,
) -> CursorAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] CursorAdapter::register_data_set_observer(
  self : CursorAdapter,
  observer : T,
) -> Unit {
  self.as_base_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] CursorAdapter::unregister_data_set_observer(
  self : CursorAdapter,
  observer : T,
) -> Unit {
  self.as_base_adapter().unregister_data_set_observer(observer)
}

///|
/// Notifies the attached observers that the underlying data has been changed and any View reflecting the data set should refresh itself.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetChanged()>
pub fn CursorAdapter::notify_data_set_changed(self : CursorAdapter) -> Unit {
  self.as_base_adapter().notify_data_set_changed()
}

///|
/// Notifies the attached observers that the underlying data is no longer valid or available.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetInvalidated()>
pub fn CursorAdapter::notify_data_set_invalidated(self : CursorAdapter) -> Unit {
  self.as_base_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#areAllItemsEnabled()>
pub fn CursorAdapter::are_all_items_enabled(self : CursorAdapter) -> Bool {
  self.as_base_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEnabled(int)>
pub fn CursorAdapter::is_enabled(
  self : CursorAdapter,
  position : Int32,
) -> Bool {
  self.as_base_adapter().is_enabled(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getItemViewType(int)>
pub fn CursorAdapter::get_item_view_type(
  self : CursorAdapter,
  position : Int32,
) -> Int32 {
  self.as_base_adapter().get_item_view_type(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getViewTypeCount()>
pub fn CursorAdapter::view_type_count(self : CursorAdapter) -> Int32 {
  self.as_base_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEmpty()>
pub fn CursorAdapter::is_empty(self : CursorAdapter) -> Bool {
  self.as_base_adapter().is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getAutofillOptions()>
pub fn CursorAdapter::autofill_options(
  self : CursorAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_base_adapter().autofill_options()
}

///|
/// Sets the value returned by `#getAutofillOptions()`
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#setAutofillOptions(java.lang.CharSequence[])>
pub fn CursorAdapter::set_autofill_options(
  self : CursorAdapter,
  options : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit raise @JniRuntime.JniError {
  self.as_base_adapter().set_autofill_options(options)
}
