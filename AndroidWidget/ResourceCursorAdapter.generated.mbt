///|
/// An easy adapter that creates views defined in an XML file.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter>
/// java: android.widget.ResourceCursorAdapter
pub struct ResourceCursorAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceCursorAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceCursorAdapter with fn from_jobject(
  obj,
) {
  ResourceCursorAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceCursorAdapter with fn static_class_name() {
  Some(b"android/widget/ResourceCursorAdapter")
}

///|
pub impl Eq for ResourceCursorAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceCursorAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceCursorAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceCursorAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceCursorAdapter with Eq::{equal, not_equal}

///|
pub extend ResourceCursorAdapter with Hash::{hash_combine, hash}

///|
pub extend ResourceCursorAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceCursorAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceCursorAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceCursorAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceCursorAdapter {
  fn as_resource_cursor_adapter(Self) -> ResourceCursorAdapter
}

///|
pub impl IsResourceCursorAdapter for ResourceCursorAdapter with fn as_resource_cursor_adapter(
  self,
) {
  self
}

///|
pub extend ResourceCursorAdapter with IsResourceCursorAdapter::{
  as_resource_cursor_adapter,
}

///|
pub impl IsAdapter for ResourceCursorAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsAdapter::{as_adapter}

///|
pub impl IsBaseAdapter for ResourceCursorAdapter with fn as_base_adapter(self) {
  BaseAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsBaseAdapter::{as_base_adapter}

///|
pub impl IsCursorAdapter for ResourceCursorAdapter with fn as_cursor_adapter(
  self,
) {
  CursorAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsCursorAdapter::{as_cursor_adapter}

///|
pub impl IsFilterable for ResourceCursorAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsFilterable::{as_filterable}

///|
pub impl IsListAdapter for ResourceCursorAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsSpinnerAdapter for ResourceCursorAdapter with fn as_spinner_adapter(
  self,
) {
  SpinnerAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl IsThemedSpinnerAdapter for ResourceCursorAdapter with fn as_themed_spinner_adapter(
  self,
) {
  ThemedSpinnerAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with IsThemedSpinnerAdapter::{
  as_themed_spinner_adapter,
}

///|
pub impl @JavaLang.IsObject for ResourceCursorAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceCursorAdapter with @JavaLang.IsObject::{as_object}

///|
let m_resource_cursor_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"<init>", b"(Landroid/content/Context;ILandroid/database/Cursor;)V",
  false,
)

///|
/// Constructor the enables auto-requery.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#ResourceCursorAdapter(android.content.Context,%20int,%20android.database.Cursor)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidDatabase.IsCursor] ResourceCursorAdapter::new(
  context : T0,
  layout : Int32,
  c : T2,
) -> ResourceCursorAdapter {
  let args = m_resource_cursor_adapter__new.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout)
  let held2 = c.as_cursor().as_jobject()
  args.set_obj(2, held2)
  let made = m_resource_cursor_adapter__new.invoke_new(args)
  m_resource_cursor_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ResourceCursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceCursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_cursor_adapter__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"<init>", b"(Landroid/content/Context;ILandroid/database/Cursor;Z)V",
  false,
)

///|
/// Constructor with default behavior as per `CursorAdapter#CursorAdapter(Context, Cursor, boolean)`; it is recommended you not use this, but instead `#ResourceCursorAdapter(Context, int, Cursor, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#ResourceCursorAdapter(android.content.Context,%20int,%20android.database.Cursor,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidDatabase.IsCursor] ResourceCursorAdapter::new_bool(
  context : T0,
  layout : Int32,
  c : T2,
  auto_requery : Bool,
) -> ResourceCursorAdapter {
  let args = m_resource_cursor_adapter__new_bool.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout)
  let held2 = c.as_cursor().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, auto_requery)
  let made = m_resource_cursor_adapter__new_bool.invoke_new(args)
  m_resource_cursor_adapter__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ResourceCursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceCursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_cursor_adapter__new_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"newDropDownView", b"(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#newDropDownView(android.content.Context,%20android.database.Cursor,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T2 : @AndroidView.IsViewGroup,
] ResourceCursorAdapter::new_drop_down_view(
  self : ResourceCursorAdapter,
  context : T0,
  cursor : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_resource_cursor_adapter__new_drop_down_view.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_resource_cursor_adapter__new_drop_down_view.invoke_obj(
    self.0,
    args,
  )
  m_resource_cursor_adapter__new_drop_down_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_resource_cursor_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"<init>", b"(Landroid/content/Context;ILandroid/database/Cursor;I)V",
  false,
)

///|
/// Standard constructor.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#ResourceCursorAdapter(android.content.Context,%20int,%20android.database.Cursor,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidDatabase.IsCursor] ResourceCursorAdapter::new_int(
  context : T0,
  layout : Int32,
  c : T2,
  flags : Int32,
) -> ResourceCursorAdapter {
  let args = m_resource_cursor_adapter__new_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout)
  let held2 = c.as_cursor().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let made = m_resource_cursor_adapter__new_int.invoke_new(args)
  m_resource_cursor_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ResourceCursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceCursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_cursor_adapter__new_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"newView", b"(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Inflates view(s) from the specified XML file.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#newView(android.content.Context,%20android.database.Cursor,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T2 : @AndroidView.IsViewGroup,
] ResourceCursorAdapter::new_view(
  self : ResourceCursorAdapter,
  context : T0,
  cursor : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_resource_cursor_adapter__new_view.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_resource_cursor_adapter__new_view.invoke_obj(self.0, args)
  m_resource_cursor_adapter__new_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_resource_cursor_adapter__set_drop_down_view_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"setDropDownViewResource", b"(I)V", false,
)

///|
/// Sets the layout resource of the drop down views.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#setDropDownViewResource(int)>
pub fn ResourceCursorAdapter::set_drop_down_view_resource(
  self : ResourceCursorAdapter,
  drop_down_layout : Int32,
) -> Unit {
  m_resource_cursor_adapter__set_drop_down_view_resource.invoke_void_i32(
    self.0,
    drop_down_layout,
  )
}

///|
let m_resource_cursor_adapter__set_drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"setDropDownViewTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Sets the `android.content.res.Resources.Theme` against which drop-down views are inflated.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ResourceCursorAdapter::set_drop_down_view_theme(
  self : ResourceCursorAdapter,
  theme : T,
) -> Unit {
  m_resource_cursor_adapter__set_drop_down_view_theme.invoke_void_obj(
    self.0,
    theme.as_resources_theme().as_jobject(),
  )
}

///|
let m_resource_cursor_adapter__set_view_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorAdapter", b"setViewResource", b"(I)V", false,
)

///|
/// Sets the layout resource of the item views.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#setViewResource(int)>
pub fn ResourceCursorAdapter::set_view_resource(
  self : ResourceCursorAdapter,
  layout : Int32,
) -> Unit {
  m_resource_cursor_adapter__set_view_resource.invoke_void_i32(self.0, layout)
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceCursorAdapter::cast(
  obj : T,
) -> ResourceCursorAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#init(android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] ResourceCursorAdapter::init(
  self : ResourceCursorAdapter,
  context : T0,
  c : T1,
  auto_requery : Bool,
) -> Unit {
  self.as_cursor_adapter().init(context, c, auto_requery)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getDropDownViewTheme()>
pub fn ResourceCursorAdapter::drop_down_view_theme(
  self : ResourceCursorAdapter,
) -> @AndroidContentRes.Resources_Theme? {
  self.as_cursor_adapter().drop_down_view_theme()
}

///|
/// Returns the cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getCursor()>
pub fn ResourceCursorAdapter::cursor(
  self : ResourceCursorAdapter,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_adapter().cursor()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getCount()>
pub fn ResourceCursorAdapter::count(self : ResourceCursorAdapter) -> Int32 {
  self.as_cursor_adapter().count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getItem(int)>
pub fn ResourceCursorAdapter::get_item(
  self : ResourceCursorAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  self.as_cursor_adapter().get_item(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getItemId(int)>
pub fn ResourceCursorAdapter::get_item_id(
  self : ResourceCursorAdapter,
  position : Int32,
) -> Int64 {
  self.as_cursor_adapter().get_item_id(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#hasStableIds()>
pub fn ResourceCursorAdapter::has_stable_ids(
  self : ResourceCursorAdapter,
) -> Bool {
  self.as_cursor_adapter().has_stable_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ResourceCursorAdapter::get_view(
  self : ResourceCursorAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_cursor_adapter().get_view(position, convert_view, parent)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ResourceCursorAdapter::get_drop_down_view(
  self : ResourceCursorAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_cursor_adapter().get_drop_down_view(position, convert_view, parent)
}

///|
/// Bind an existing view to the data pointed to by cursor
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#bindView(android.view.View,%20android.content.Context,%20android.database.Cursor)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] ResourceCursorAdapter::bind_view(
  self : ResourceCursorAdapter,
  view : T0,
  context : T1,
  cursor : T2,
) -> Unit {
  self.as_cursor_adapter().bind_view(view, context, cursor)
}

///|
/// Change the underlying cursor to a new cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#changeCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorAdapter::change_cursor(
  self : ResourceCursorAdapter,
  cursor : T,
) -> Unit {
  self.as_cursor_adapter().change_cursor(cursor)
}

///|
/// Swap in a new Cursor, returning the old Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#swapCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorAdapter::swap_cursor(
  self : ResourceCursorAdapter,
  new_cursor : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_adapter().swap_cursor(new_cursor)
}

///|
/// Converts the cursor into a CharSequence.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorAdapter::convert_to_string(
  self : ResourceCursorAdapter,
  cursor : T,
) -> @JavaLang.CharSequence? {
  self.as_cursor_adapter().convert_to_string(cursor)
}

///|
/// Runs a query with the specified constraint.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#runQueryOnBackgroundThread(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ResourceCursorAdapter::run_query_on_background_thread(
  self : ResourceCursorAdapter,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_adapter().run_query_on_background_thread(constraint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getFilter()>
pub fn ResourceCursorAdapter::filter(self : ResourceCursorAdapter) -> Filter? {
  self.as_cursor_adapter().filter()
}

///|
/// Returns the query filter provider used for filtering.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getFilterQueryProvider()>
pub fn ResourceCursorAdapter::filter_query_provider(
  self : ResourceCursorAdapter,
) -> FilterQueryProvider? {
  self.as_cursor_adapter().filter_query_provider()
}

///|
/// Sets the query filter provider used to filter the current Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#setFilterQueryProvider(android.widget.FilterQueryProvider)>
pub fn[T : IsFilterQueryProvider] ResourceCursorAdapter::set_filter_query_provider(
  self : ResourceCursorAdapter,
  filter_query_provider : T,
) -> Unit {
  self.as_cursor_adapter().set_filter_query_provider(filter_query_provider)
}

///|
/// Called when the `ContentObserver` on the cursor receives a change notification.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#onContentChanged()>
pub fn ResourceCursorAdapter::on_content_changed(
  self : ResourceCursorAdapter,
) -> Unit {
  self.as_cursor_adapter().on_content_changed()
}

///|
/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ResourceCursorAdapter::register_data_set_observer(
  self : ResourceCursorAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

///|
/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ResourceCursorAdapter::unregister_data_set_observer(
  self : ResourceCursorAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

///|
/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn ResourceCursorAdapter::get_item_view_type(
  self : ResourceCursorAdapter,
  position : Int32,
) -> Int32 {
  self.as_adapter().get_item_view_type(position)
}

///|
/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn ResourceCursorAdapter::view_type_count(
  self : ResourceCursorAdapter,
) -> Int32 {
  self.as_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn ResourceCursorAdapter::is_empty(self : ResourceCursorAdapter) -> Bool {
  self.as_adapter().is_empty()
}

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn ResourceCursorAdapter::autofill_options(
  self : ResourceCursorAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

///|
/// Notifies the attached observers that the underlying data has been changed and any View reflecting the data set should refresh itself.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetChanged()>
pub fn ResourceCursorAdapter::notify_data_set_changed(
  self : ResourceCursorAdapter,
) -> Unit {
  self.as_base_adapter().notify_data_set_changed()
}

///|
/// Notifies the attached observers that the underlying data is no longer valid or available.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetInvalidated()>
pub fn ResourceCursorAdapter::notify_data_set_invalidated(
  self : ResourceCursorAdapter,
) -> Unit {
  self.as_base_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#areAllItemsEnabled()>
pub fn ResourceCursorAdapter::are_all_items_enabled(
  self : ResourceCursorAdapter,
) -> Bool {
  self.as_base_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEnabled(int)>
pub fn ResourceCursorAdapter::is_enabled(
  self : ResourceCursorAdapter,
  position : Int32,
) -> Bool {
  self.as_base_adapter().is_enabled(position)
}

///|
/// Sets the value returned by `#getAutofillOptions()`
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#setAutofillOptions(java.lang.CharSequence[])>
pub fn ResourceCursorAdapter::set_autofill_options(
  self : ResourceCursorAdapter,
  options : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit raise @JniRuntime.JniError {
  self.as_base_adapter().set_autofill_options(options)
}
