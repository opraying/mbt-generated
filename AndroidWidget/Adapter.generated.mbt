///|
/// An Adapter object acts as a bridge between an `AdapterView` and the underlying data for that view.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter>
/// java: android.widget.Adapter
pub struct Adapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Adapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Adapter with fn from_jobject(obj) {
  Adapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for Adapter with fn static_class_name() {
  Some(b"android/widget/Adapter")
}

///|
pub impl Eq for Adapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Adapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Adapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Adapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Adapter with Eq::{equal, not_equal}

///|
pub extend Adapter with Hash::{hash_combine, hash}

///|
pub extend Adapter with Show::{output, to_string}

///|
pub impl @debug.Debug for Adapter with fn to_repr(self) {
  @debug.Repr::opaque_("Adapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Adapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdapter {
  fn as_adapter(Self) -> Adapter
}

///|
pub impl IsAdapter for Adapter with fn as_adapter(self) {
  self
}

///|
pub extend Adapter with IsAdapter::{as_adapter}

///|
pub impl @JavaLang.IsObject for Adapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Adapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#IGNORE_ITEM_VIEW_TYPE>
pub const Adapter_IGNORE_ITEM_VIEW_TYPE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#NO_SELECTION>
pub const Adapter_NO_SELECTION : Int32 = -2147483648

///|
let m_adapter__autofill_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getAutofillOptions", b"()[Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn Adapter::autofill_options(
  self : Adapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let value = m_adapter__autofill_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_adapter__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getCount", b"()I", false,
)

///|
/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn Adapter::count(self : Adapter) -> Int32 {
  let value = m_adapter__count.invoke_i32_0(self.0)
  value
}

///|
let m_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getItem", b"(I)Ljava/lang/Object;", false,
)

///|
/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn Adapter::get_item(self : Adapter, position : Int32) -> @JavaLang.Object? {
  let value = m_adapter__get_item.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getItemId", b"(I)J", false,
)

///|
/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn Adapter::get_item_id(self : Adapter, position : Int32) -> Int64 {
  let value = m_adapter__get_item_id.invoke_i64_i32(self.0, position)
  value
}

///|
let m_adapter__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getItemViewType", b"(I)I", false,
)

///|
/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn Adapter::get_item_view_type(self : Adapter, position : Int32) -> Int32 {
  let value = m_adapter__get_item_view_type.invoke_i32_i32(self.0, position)
  value
}

///|
let m_adapter__get_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] Adapter::get_view(
  self : Adapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_adapter__get_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_adapter__get_view.invoke_obj(self.0, args)
  m_adapter__get_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"hasStableIds", b"()Z", false,
)

///|
/// Indicates whether the item ids are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#hasStableIds()>
pub fn Adapter::has_stable_ids(self : Adapter) -> Bool {
  let value = m_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_adapter__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn Adapter::is_empty(self : Adapter) -> Bool {
  let value = m_adapter__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_adapter__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] Adapter::register_data_set_observer(
  self : Adapter,
  observer : T,
) -> Unit {
  m_adapter__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_adapter__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] Adapter::unregister_data_set_observer(
  self : Adapter,
  observer : T,
) -> Unit {
  m_adapter__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_adapter__view_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Adapter", b"getViewTypeCount", b"()I", false,
)

///|
/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn Adapter::view_type_count(self : Adapter) -> Int32 {
  let value = m_adapter__view_type_count.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Adapter::cast(obj : T) -> Adapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.Adapter`.
pub fn Adapter::implement(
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
) -> Adapter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/widget/Adapter"], (
    __sig,
    __args,
  ) => {
    if __sig == "registerDataSetObserver(Landroid/database/DataSetObserver;)V" &&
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
  Adapter::from_jobject(__proxy)
}
