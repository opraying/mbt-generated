///|
/// Extended `Adapter` that is the bridge between a `ListView` and the data that backs the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter>
/// java: android.widget.ListAdapter
pub struct ListAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListAdapter with fn from_jobject(obj) {
  ListAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListAdapter with fn static_class_name() {
  Some(b"android/widget/ListAdapter")
}

///|
pub impl Eq for ListAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListAdapter with Eq::{equal, not_equal}

///|
pub extend ListAdapter with Hash::{hash_combine, hash}

///|
pub extend ListAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for ListAdapter with fn to_repr(self) {
  @debug.Repr::opaque_("ListAdapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsListAdapter {
  fn as_list_adapter(Self) -> ListAdapter
}

///|
pub impl IsListAdapter for ListAdapter with fn as_list_adapter(self) {
  self
}

///|
pub extend ListAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsAdapter for ListAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend ListAdapter with IsAdapter::{as_adapter}

///|
pub impl @JavaLang.IsObject for ListAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_list_adapter__are_all_items_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ListAdapter", b"areAllItemsEnabled", b"()Z", false,
)

///|
/// Indicates whether all the items in this adapter are enabled.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter#areAllItemsEnabled()>
pub fn ListAdapter::are_all_items_enabled(self : ListAdapter) -> Bool {
  let value = m_list_adapter__are_all_items_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_list_adapter__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ListAdapter", b"isEnabled", b"(I)Z", false,
)

///|
/// Returns true if the item at the specified position is not a separator.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter#isEnabled(int)>
pub fn ListAdapter::is_enabled(self : ListAdapter, position : Int32) -> Bool {
  let value = m_list_adapter__is_enabled.invoke_bool_i32(self.0, position)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ListAdapter::cast(obj : T) -> ListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ListAdapter::register_data_set_observer(
  self : ListAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

///|
/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ListAdapter::unregister_data_set_observer(
  self : ListAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

///|
/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn ListAdapter::count(self : ListAdapter) -> Int32 {
  self.as_adapter().count()
}

///|
/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn ListAdapter::get_item(
  self : ListAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  self.as_adapter().get_item(position)
}

///|
/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn ListAdapter::get_item_id(self : ListAdapter, position : Int32) -> Int64 {
  self.as_adapter().get_item_id(position)
}

///|
/// Indicates whether the item ids are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#hasStableIds()>
pub fn ListAdapter::has_stable_ids(self : ListAdapter) -> Bool {
  self.as_adapter().has_stable_ids()
}

///|
/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ListAdapter::get_view(
  self : ListAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_adapter().get_view(position, convert_view, parent)
}

///|
/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn ListAdapter::get_item_view_type(
  self : ListAdapter,
  position : Int32,
) -> Int32 {
  self.as_adapter().get_item_view_type(position)
}

///|
/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn ListAdapter::view_type_count(self : ListAdapter) -> Int32 {
  self.as_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn ListAdapter::is_empty(self : ListAdapter) -> Bool {
  self.as_adapter().is_empty()
}

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn ListAdapter::autofill_options(
  self : ListAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

///|
/// Proxy implementing `android.widget.ListAdapter`.
pub fn ListAdapter::implement(
  are_all_items_enabled? : () -> Bool raise?,
  is_enabled? : (Int32) -> Bool raise?,
  register_data_set_observer? : (@AndroidDatabase.DataSetObserver?) -> Unit raise?,
  unregister_data_set_observer? : (@AndroidDatabase.DataSetObserver?) -> Unit raise?,
  count? : () -> Int32 raise?,
  get_item? : (Int32) -> @JavaLang.Object? raise?,
  get_item_id? : (Int32) -> Int64 raise?,
  has_stable_ids? : () -> Bool raise?,
  get_view? : (Int32, @AndroidView.View?, @AndroidView.ViewGroup?) -> @AndroidView.View? raise?,
  get_item_view_type? : (Int32) -> Int32 raise?,
  view_type_count? : () -> Int32 raise?,
  is_empty? : () -> Bool raise?,
) -> ListAdapter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/widget/ListAdapter"], (
    __sig,
    __args,
  ) => {
    if __sig == "areAllItemsEnabled()Z" {
      match are_all_items_enabled {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "isEnabled(I)Z" && __args.length() >= 1 {
      match is_enabled {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          Some(@JniRuntime.box_bool(__cb(__a0)))
        }
      }
    } else if __sig ==
      "registerDataSetObserver(Landroid/database/DataSetObserver;)V" &&
      __args.length() >= 1 {
      match register_data_set_observer {
        None => None
        Some(__cb) => {
          let __a0 : @AndroidDatabase.DataSetObserver? = match __args[0] {
            None => None
            Some(obj) =>
              Some(@AndroidDatabase.DataSetObserver::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig ==
      "unregisterDataSetObserver(Landroid/database/DataSetObserver;)V" &&
      __args.length() >= 1 {
      match unregister_data_set_observer {
        None => None
        Some(__cb) => {
          let __a0 : @AndroidDatabase.DataSetObserver? = match __args[0] {
            None => None
            Some(obj) =>
              Some(@AndroidDatabase.DataSetObserver::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "getCount()I" {
      match count {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "getItem(I)Ljava/lang/Object;" && __args.length() >= 1 {
      match get_item {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          match __cb(__a0) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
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
    } else if __sig ==
      "getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;" &&
      __args.length() >= 3 {
      match get_view {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : @AndroidView.View? = match __args[1] {
            None => None
            Some(obj) => Some(@AndroidView.View::from_jobject(obj))
          }
          let __a2 : @AndroidView.ViewGroup? = match __args[2] {
            None => None
            Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
          }
          match __cb(__a0, __a1, __a2) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig == "getItemViewType(I)I" && __args.length() >= 1 {
      match get_item_view_type {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          Some(@JniRuntime.box_int(__cb(__a0)))
        }
      }
    } else if __sig == "getViewTypeCount()I" {
      match view_type_count {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "isEmpty()Z" {
      match is_empty {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else {
      None
    }
  })
  ListAdapter::from_jobject(__proxy)
}
