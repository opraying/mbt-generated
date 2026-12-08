///|
/// An easy adapter to map columns from a cursor to TextViews or ImageViews defined in an XML file.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter>
/// java: android.widget.SimpleCursorAdapter
pub struct SimpleCursorAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter with fn from_jobject(
  obj,
) {
  SimpleCursorAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter with fn static_class_name() {
  Some(b"android/widget/SimpleCursorAdapter")
}

///|
pub impl Eq for SimpleCursorAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleCursorAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleCursorAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleCursorAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleCursorAdapter with Eq::{equal, not_equal}

///|
pub extend SimpleCursorAdapter with Hash::{hash_combine, hash}

///|
pub extend SimpleCursorAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleCursorAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleCursorAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleCursorAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleCursorAdapter {
  fn as_simple_cursor_adapter(Self) -> SimpleCursorAdapter
}

///|
pub impl IsSimpleCursorAdapter for SimpleCursorAdapter with fn as_simple_cursor_adapter(
  self,
) {
  self
}

///|
pub extend SimpleCursorAdapter with IsSimpleCursorAdapter::{
  as_simple_cursor_adapter,
}

///|
pub impl IsAdapter for SimpleCursorAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsAdapter::{as_adapter}

///|
pub impl IsBaseAdapter for SimpleCursorAdapter with fn as_base_adapter(self) {
  BaseAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsBaseAdapter::{as_base_adapter}

///|
pub impl IsCursorAdapter for SimpleCursorAdapter with fn as_cursor_adapter(self) {
  CursorAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsCursorAdapter::{as_cursor_adapter}

///|
pub impl IsFilterable for SimpleCursorAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsFilterable::{as_filterable}

///|
pub impl IsListAdapter for SimpleCursorAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsResourceCursorAdapter for SimpleCursorAdapter with fn as_resource_cursor_adapter(
  self,
) {
  ResourceCursorAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsResourceCursorAdapter::{
  as_resource_cursor_adapter,
}

///|
pub impl IsSpinnerAdapter for SimpleCursorAdapter with fn as_spinner_adapter(
  self,
) {
  SpinnerAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl IsThemedSpinnerAdapter for SimpleCursorAdapter with fn as_themed_spinner_adapter(
  self,
) {
  ThemedSpinnerAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with IsThemedSpinnerAdapter::{
  as_themed_spinner_adapter,
}

///|
pub impl @JavaLang.IsObject for SimpleCursorAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter with @JavaLang.IsObject::{as_object}

///|
let m_simple_cursor_adapter__bind_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"bindView", b"(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V",
  false,
)

///|
/// Binds all of the field names passed into the "to" parameter of the constructor with their corresponding cursor columns as specified in the "from" parameter.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#bindView(android.view.View,%20android.content.Context,%20android.database.Cursor)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] SimpleCursorAdapter::bind_view(
  self : SimpleCursorAdapter,
  view : T0,
  context : T1,
  cursor : T2,
) -> Unit {
  let args = m_simple_cursor_adapter__bind_view.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_cursor().as_jobject()
  args.set_obj(2, held2)
  m_simple_cursor_adapter__bind_view.invoke_void(self.0, args)
  m_simple_cursor_adapter__bind_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_simple_cursor_adapter__change_cursor_and_columns : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"changeCursorAndColumns", b"(Landroid/database/Cursor;[Ljava/lang/String;[I)V",
  false,
)

///|
/// Change the cursor and change the column-to-view mappings at the same time.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#changeCursorAndColumns(android.database.Cursor,%20java.lang.String[],%20int[])>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorAdapter::change_cursor_and_columns(
  self : SimpleCursorAdapter,
  c : T,
  from : @JniRuntime.JObjectArray[@JavaLang.JString],
  to : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_simple_cursor_adapter__change_cursor_and_columns.borrow_args(3)
  let held0 = c.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = from.as_jobject()
  args.set_obj(1, held1)
  let held2 = to.as_jobject()
  args.set_obj(2, held2)
  m_simple_cursor_adapter__change_cursor_and_columns.invoke_void(self.0, args)
  m_simple_cursor_adapter__change_cursor_and_columns.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_simple_cursor_adapter__convert_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"convertToString", b"(Landroid/database/Cursor;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns a CharSequence representation of the specified Cursor as defined by the current CursorToStringConverter.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorAdapter::convert_to_string(
  self : SimpleCursorAdapter,
  cursor : T,
) -> @JavaLang.CharSequence? {
  let value = m_simple_cursor_adapter__convert_to_string.invoke_obj_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_simple_cursor_adapter__cursor_to_string_converter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"getCursorToStringConverter", b"()Landroid/widget/SimpleCursorAdapter$CursorToStringConverter;",
  false,
)

///|
/// Returns the converter used to convert the filtering Cursor into a String.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#getCursorToStringConverter()>
pub fn SimpleCursorAdapter::cursor_to_string_converter(
  self : SimpleCursorAdapter,
) -> SimpleCursorAdapter_CursorToStringConverter? {
  let value = m_simple_cursor_adapter__cursor_to_string_converter.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(SimpleCursorAdapter_CursorToStringConverter::from_jobject(obj))
  }
}

///|
let m_simple_cursor_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"<init>", b"(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor the enables auto-requery.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#SimpleCursorAdapter(android.content.Context,%20int,%20android.database.Cursor,%20java.lang.String[],%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidDatabase.IsCursor] SimpleCursorAdapter::new(
  context : T0,
  layout : Int32,
  c : T2,
  from : @JniRuntime.JObjectArray[@JavaLang.JString],
  to : @JniRuntime.JIntArray,
) -> SimpleCursorAdapter {
  let args = m_simple_cursor_adapter__new.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout)
  let held2 = c.as_cursor().as_jobject()
  args.set_obj(2, held2)
  let held3 = from.as_jobject()
  args.set_obj(3, held3)
  let held4 = to.as_jobject()
  args.set_obj(4, held4)
  let made = m_simple_cursor_adapter__new.invoke_new(args)
  m_simple_cursor_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => SimpleCursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleCursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_cursor_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"<init>", b"(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V",
  false,
)

///|
/// Standard constructor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#SimpleCursorAdapter(android.content.Context,%20int,%20android.database.Cursor,%20java.lang.String[],%20int[],%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidDatabase.IsCursor] SimpleCursorAdapter::new_int(
  context : T0,
  layout : Int32,
  c : T2,
  from : @JniRuntime.JObjectArray[@JavaLang.JString],
  to : @JniRuntime.JIntArray,
  flags : Int32,
) -> SimpleCursorAdapter {
  let args = m_simple_cursor_adapter__new_int.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout)
  let held2 = c.as_cursor().as_jobject()
  args.set_obj(2, held2)
  let held3 = from.as_jobject()
  args.set_obj(3, held3)
  let held4 = to.as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, flags)
  let made = m_simple_cursor_adapter__new_int.invoke_new(args)
  m_simple_cursor_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => SimpleCursorAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleCursorAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_cursor_adapter__set_cursor_to_string_converter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"setCursorToStringConverter", b"(Landroid/widget/SimpleCursorAdapter$CursorToStringConverter;)V",
  false,
)

///|
/// Sets the converter used to convert the filtering Cursor into a String.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#setCursorToStringConverter(android.widget.SimpleCursorAdapter.CursorToStringConverter)>
pub fn[T : IsSimpleCursorAdapter_CursorToStringConverter] SimpleCursorAdapter::set_cursor_to_string_converter(
  self : SimpleCursorAdapter,
  cursor_to_string_converter : T,
) -> Unit {
  m_simple_cursor_adapter__set_cursor_to_string_converter.invoke_void_obj(
    self.0,
    cursor_to_string_converter
    .as_simple_cursor_adapter_cursor_to_string_converter()
    .as_jobject(),
  )
}

///|
let m_simple_cursor_adapter__set_string_conversion_column : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"setStringConversionColumn", b"(I)V", false,
)

///|
/// Defines the index of the column in the Cursor used to get a String representation of that Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#setStringConversionColumn(int)>
pub fn SimpleCursorAdapter::set_string_conversion_column(
  self : SimpleCursorAdapter,
  string_conversion_column : Int32,
) -> Unit {
  m_simple_cursor_adapter__set_string_conversion_column.invoke_void_i32(
    self.0,
    string_conversion_column,
  )
}

///|
let m_simple_cursor_adapter__set_view_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"setViewBinder", b"(Landroid/widget/SimpleCursorAdapter$ViewBinder;)V",
  false,
)

///|
/// Sets the binder used to bind data to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#setViewBinder(android.widget.SimpleCursorAdapter.ViewBinder)>
pub fn[T : IsSimpleCursorAdapter_ViewBinder] SimpleCursorAdapter::set_view_binder(
  self : SimpleCursorAdapter,
  view_binder : T,
) -> Unit {
  m_simple_cursor_adapter__set_view_binder.invoke_void_obj(
    self.0,
    view_binder.as_simple_cursor_adapter_view_binder().as_jobject(),
  )
}

///|
let m_simple_cursor_adapter__set_view_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"setViewImage", b"(Landroid/widget/ImageView;Ljava/lang/String;)V",
  false,
)

///|
/// Called by bindView() to set the image for an ImageView but only if there is no existing ViewBinder or if the existing ViewBinder cannot handle binding to an ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#setViewImage(android.widget.ImageView,%20java.lang.String)>
pub fn[T : IsImageView] SimpleCursorAdapter::set_view_image(
  self : SimpleCursorAdapter,
  v : T,
  value : String,
) -> Unit {
  let args = m_simple_cursor_adapter__set_view_image.borrow_args(2)
  let held0 = v.as_image_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, value)
  m_simple_cursor_adapter__set_view_image.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_cursor_adapter__set_view_image.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_cursor_adapter__set_view_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"setViewText", b"(Landroid/widget/TextView;Ljava/lang/String;)V",
  false,
)

///|
/// Called by bindView() to set the text for a TextView but only if there is no existing ViewBinder or if the existing ViewBinder cannot handle binding to a TextView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#setViewText(android.widget.TextView,%20java.lang.String)>
pub fn[T : IsTextView] SimpleCursorAdapter::set_view_text(
  self : SimpleCursorAdapter,
  v : T,
  text : String,
) -> Unit {
  let args = m_simple_cursor_adapter__set_view_text.borrow_args(2)
  let held0 = v.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, text)
  m_simple_cursor_adapter__set_view_text.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_cursor_adapter__set_view_text.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_cursor_adapter__string_conversion_column : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"getStringConversionColumn", b"()I", false,
)

///|
/// Return the index of the column used to get a String representation of the Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#getStringConversionColumn()>
pub fn SimpleCursorAdapter::string_conversion_column(
  self : SimpleCursorAdapter,
) -> Int32 {
  let value = m_simple_cursor_adapter__string_conversion_column.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_simple_cursor_adapter__swap_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"swapCursor", b"(Landroid/database/Cursor;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#swapCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorAdapter::swap_cursor(
  self : SimpleCursorAdapter,
  c : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_simple_cursor_adapter__swap_cursor.invoke_obj_obj(
    self.0,
    c.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_simple_cursor_adapter__view_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter", b"getViewBinder", b"()Landroid/widget/SimpleCursorAdapter$ViewBinder;",
  false,
)

///|
/// Returns the `ViewBinder` used to bind data to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter#getViewBinder()>
pub fn SimpleCursorAdapter::view_binder(
  self : SimpleCursorAdapter,
) -> SimpleCursorAdapter_ViewBinder? {
  let value = m_simple_cursor_adapter__view_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SimpleCursorAdapter_ViewBinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleCursorAdapter::cast(
  obj : T,
) -> SimpleCursorAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the `android.content.res.Resources.Theme` against which drop-down views are inflated.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] SimpleCursorAdapter::set_drop_down_view_theme(
  self : SimpleCursorAdapter,
  theme : T,
) -> Unit {
  self.as_resource_cursor_adapter().set_drop_down_view_theme(theme)
}

///|
/// Inflates view(s) from the specified XML file.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#newView(android.content.Context,%20android.database.Cursor,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T2 : @AndroidView.IsViewGroup,
] SimpleCursorAdapter::new_view(
  self : SimpleCursorAdapter,
  context : T0,
  cursor : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_resource_cursor_adapter().new_view(context, cursor, parent)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#newDropDownView(android.content.Context,%20android.database.Cursor,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T2 : @AndroidView.IsViewGroup,
] SimpleCursorAdapter::new_drop_down_view(
  self : SimpleCursorAdapter,
  context : T0,
  cursor : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_resource_cursor_adapter().new_drop_down_view(context, cursor, parent)
}

///|
/// Sets the layout resource of the item views.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#setViewResource(int)>
pub fn SimpleCursorAdapter::set_view_resource(
  self : SimpleCursorAdapter,
  layout : Int32,
) -> Unit {
  self.as_resource_cursor_adapter().set_view_resource(layout)
}

///|
/// Sets the layout resource of the drop down views.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorAdapter#setDropDownViewResource(int)>
pub fn SimpleCursorAdapter::set_drop_down_view_resource(
  self : SimpleCursorAdapter,
  drop_down_layout : Int32,
) -> Unit {
  self
  .as_resource_cursor_adapter()
  .set_drop_down_view_resource(drop_down_layout)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#init(android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] SimpleCursorAdapter::init(
  self : SimpleCursorAdapter,
  context : T0,
  c : T1,
  auto_requery : Bool,
) -> Unit {
  self.as_cursor_adapter().init(context, c, auto_requery)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getDropDownViewTheme()>
pub fn SimpleCursorAdapter::drop_down_view_theme(
  self : SimpleCursorAdapter,
) -> @AndroidContentRes.Resources_Theme? {
  self.as_cursor_adapter().drop_down_view_theme()
}

///|
/// Returns the cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getCursor()>
pub fn SimpleCursorAdapter::cursor(
  self : SimpleCursorAdapter,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_adapter().cursor()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getCount()>
pub fn SimpleCursorAdapter::count(self : SimpleCursorAdapter) -> Int32 {
  self.as_cursor_adapter().count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getItem(int)>
pub fn SimpleCursorAdapter::get_item(
  self : SimpleCursorAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  self.as_cursor_adapter().get_item(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getItemId(int)>
pub fn SimpleCursorAdapter::get_item_id(
  self : SimpleCursorAdapter,
  position : Int32,
) -> Int64 {
  self.as_cursor_adapter().get_item_id(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#hasStableIds()>
pub fn SimpleCursorAdapter::has_stable_ids(self : SimpleCursorAdapter) -> Bool {
  self.as_cursor_adapter().has_stable_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] SimpleCursorAdapter::get_view(
  self : SimpleCursorAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_cursor_adapter().get_view(position, convert_view, parent)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] SimpleCursorAdapter::get_drop_down_view(
  self : SimpleCursorAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_cursor_adapter().get_drop_down_view(position, convert_view, parent)
}

///|
/// Change the underlying cursor to a new cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#changeCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorAdapter::change_cursor(
  self : SimpleCursorAdapter,
  cursor : T,
) -> Unit {
  self.as_cursor_adapter().change_cursor(cursor)
}

///|
/// Runs a query with the specified constraint.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#runQueryOnBackgroundThread(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SimpleCursorAdapter::run_query_on_background_thread(
  self : SimpleCursorAdapter,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_adapter().run_query_on_background_thread(constraint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getFilter()>
pub fn SimpleCursorAdapter::filter(self : SimpleCursorAdapter) -> Filter? {
  self.as_cursor_adapter().filter()
}

///|
/// Returns the query filter provider used for filtering.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#getFilterQueryProvider()>
pub fn SimpleCursorAdapter::filter_query_provider(
  self : SimpleCursorAdapter,
) -> FilterQueryProvider? {
  self.as_cursor_adapter().filter_query_provider()
}

///|
/// Sets the query filter provider used to filter the current Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#setFilterQueryProvider(android.widget.FilterQueryProvider)>
pub fn[T : IsFilterQueryProvider] SimpleCursorAdapter::set_filter_query_provider(
  self : SimpleCursorAdapter,
  filter_query_provider : T,
) -> Unit {
  self.as_cursor_adapter().set_filter_query_provider(filter_query_provider)
}

///|
/// Called when the `ContentObserver` on the cursor receives a change notification.
/// Docs: <https://developer.android.com/reference/android/widget/CursorAdapter#onContentChanged()>
pub fn SimpleCursorAdapter::on_content_changed(
  self : SimpleCursorAdapter,
) -> Unit {
  self.as_cursor_adapter().on_content_changed()
}

///|
/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleCursorAdapter::register_data_set_observer(
  self : SimpleCursorAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

///|
/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleCursorAdapter::unregister_data_set_observer(
  self : SimpleCursorAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

///|
/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn SimpleCursorAdapter::get_item_view_type(
  self : SimpleCursorAdapter,
  position : Int32,
) -> Int32 {
  self.as_adapter().get_item_view_type(position)
}

///|
/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn SimpleCursorAdapter::view_type_count(
  self : SimpleCursorAdapter,
) -> Int32 {
  self.as_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn SimpleCursorAdapter::is_empty(self : SimpleCursorAdapter) -> Bool {
  self.as_adapter().is_empty()
}

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn SimpleCursorAdapter::autofill_options(
  self : SimpleCursorAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

///|
/// Notifies the attached observers that the underlying data has been changed and any View reflecting the data set should refresh itself.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetChanged()>
pub fn SimpleCursorAdapter::notify_data_set_changed(
  self : SimpleCursorAdapter,
) -> Unit {
  self.as_base_adapter().notify_data_set_changed()
}

///|
/// Notifies the attached observers that the underlying data is no longer valid or available.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetInvalidated()>
pub fn SimpleCursorAdapter::notify_data_set_invalidated(
  self : SimpleCursorAdapter,
) -> Unit {
  self.as_base_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#areAllItemsEnabled()>
pub fn SimpleCursorAdapter::are_all_items_enabled(
  self : SimpleCursorAdapter,
) -> Bool {
  self.as_base_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEnabled(int)>
pub fn SimpleCursorAdapter::is_enabled(
  self : SimpleCursorAdapter,
  position : Int32,
) -> Bool {
  self.as_base_adapter().is_enabled(position)
}

///|
/// Sets the value returned by `#getAutofillOptions()`
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#setAutofillOptions(java.lang.CharSequence[])>
pub fn SimpleCursorAdapter::set_autofill_options(
  self : SimpleCursorAdapter,
  options : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit raise @JniRuntime.JniError {
  self.as_base_adapter().set_autofill_options(options)
}
