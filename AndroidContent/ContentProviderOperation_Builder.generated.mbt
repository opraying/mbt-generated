///|
/// Used to add parameters to a `ContentProviderOperation`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder>
/// java: android.content.ContentProviderOperation$Builder
pub struct ContentProviderOperation_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProviderOperation_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderOperation_Builder with fn from_jobject(
  obj,
) {
  ContentProviderOperation_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderOperation_Builder with fn static_class_name() {
  Some(b"android/content/ContentProviderOperation$Builder")
}

///|
pub impl Eq for ContentProviderOperation_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProviderOperation_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProviderOperation_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProviderOperation_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProviderOperation_Builder with Eq::{equal, not_equal}

///|
pub extend ContentProviderOperation_Builder with Hash::{hash_combine, hash}

///|
pub extend ContentProviderOperation_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProviderOperation_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProviderOperation_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProviderOperation_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProviderOperation_Builder {
  fn as_content_provider_operation_builder(Self) -> ContentProviderOperation_Builder
}

///|
pub impl IsContentProviderOperation_Builder for ContentProviderOperation_Builder with fn as_content_provider_operation_builder(
  self,
) {
  self
}

///|
pub extend ContentProviderOperation_Builder with IsContentProviderOperation_Builder::{
  as_content_provider_operation_builder,
}

///|
pub impl @JavaLang.IsObject for ContentProviderOperation_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProviderOperation_Builder with @JavaLang.IsObject::{as_object}

///|
let m_content_provider_operation_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"build", b"()Landroid/content/ContentProviderOperation;",
  false,
)

///|
/// Create a ContentProviderOperation from this `Builder`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#build()>
pub fn ContentProviderOperation_Builder::build(
  self : ContentProviderOperation_Builder,
) -> ContentProviderOperation {
  let value = m_content_provider_operation_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_exception_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withExceptionAllowed", b"(Z)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// If set to true, this operation allows subsequent operations to continue even if this operation throws an exception.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withExceptionAllowed(boolean)>
pub fn ContentProviderOperation_Builder::with_exception_allowed(
  self : ContentProviderOperation_Builder,
  exception_allowed : Bool,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation_builder__with_exception_allowed.borrow_args(
    1,
  )
  args.set_bool(0, exception_allowed)
  let value = m_content_provider_operation_builder__with_exception_allowed.invoke_obj(
    self.0,
    args,
  )
  m_content_provider_operation_builder__with_exception_allowed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_exception_allowed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_expected_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withExpectedCount", b"(I)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// If set then if the number of rows affected by this operation does not match this count `OperationApplicationException` will be throw.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withExpectedCount(int)>
pub fn ContentProviderOperation_Builder::with_expected_count(
  self : ContentProviderOperation_Builder,
  count : Int32,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation_builder__with_expected_count.invoke_obj_i32(
    self.0,
    count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withExtra", b"(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the given extra to use for this operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withExtra(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContentProviderOperation_Builder::with_extra(
  self : ContentProviderOperation_Builder,
  key : String,
  value : T?,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation_builder__with_extra.borrow_args(2)
  args.set_string(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_content_provider_operation_builder__with_extra.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_extra.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_extra_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_extra_back_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withExtraBackReference",
  b"(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;", false,
)

///|
/// Configure the given extra to be dynamically overwritten using the result of a previous operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withExtraBackReference(java.lang.String,%20int)>
pub fn ContentProviderOperation_Builder::with_extra_back_reference(
  self : ContentProviderOperation_Builder,
  key : String,
  from_index : Int32,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation_builder__with_extra_back_reference.borrow_args(
    2,
  )
  args.set_string(0, key)
  args.set_i32(1, from_index)
  let value = m_content_provider_operation_builder__with_extra_back_reference.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_extra_back_reference.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_extra_back_reference_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_extra_back_reference_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withExtraBackReference",
  b"(Ljava/lang/String;ILjava/lang/String;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the given extra to be dynamically overwritten using the result of a previous operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withExtraBackReference(java.lang.String,%20int,%20java.lang.String)>
pub fn ContentProviderOperation_Builder::with_extra_back_reference_string(
  self : ContentProviderOperation_Builder,
  key : String,
  from_index : Int32,
  from_key : String,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation_builder__with_extra_back_reference_string.borrow_args(
    3,
  )
  args.set_string(0, key)
  args.set_i32(1, from_index)
  args.set_string(2, from_key)
  let value = m_content_provider_operation_builder__with_extra_back_reference_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_extra_back_reference_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_extra_back_reference_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withExtras", b"(Landroid/os/Bundle;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the extras to use for this operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentProviderOperation_Builder::with_extras(
  self : ContentProviderOperation_Builder,
  extras : T,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_provider_operation_builder__with_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_extras_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withSelection", b"(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the selection and selection arguments to use for this operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withSelection(java.lang.String,%20java.lang.String[])>
pub fn ContentProviderOperation_Builder::with_selection(
  self : ContentProviderOperation_Builder,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> ContentProviderOperation_Builder {
  let args = m_content_provider_operation_builder__with_selection.borrow_args(2)
  args.set_string_opt(0, selection)
  let held1 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_content_provider_operation_builder__with_selection.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_selection.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_selection_back_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withSelectionBackReference",
  b"(II)Landroid/content/ContentProviderOperation$Builder;", false,
)

///|
/// Configure the given selection argument to be dynamically overwritten using the result of a previous operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withSelectionBackReference(int,%20int)>
pub fn ContentProviderOperation_Builder::with_selection_back_reference(
  self : ContentProviderOperation_Builder,
  index : Int32,
  from_index : Int32,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation_builder__with_selection_back_reference.invoke_obj_i32_i32(
    self.0,
    index,
    from_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_selection_back_reference_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withSelectionBackReference",
  b"(IILjava/lang/String;)Landroid/content/ContentProviderOperation$Builder;", false,
)

///|
/// Configure the given selection argument to be dynamically overwritten using the result of a previous operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withSelectionBackReference(int,%20int,%20java.lang.String)>
pub fn ContentProviderOperation_Builder::with_selection_back_reference_string(
  self : ContentProviderOperation_Builder,
  index : Int32,
  from_index : Int32,
  from_key : String,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation_builder__with_selection_back_reference_string.borrow_args(
    3,
  )
  args.set_i32(0, index)
  args.set_i32(1, from_index)
  args.set_string(2, from_key)
  let value = m_content_provider_operation_builder__with_selection_back_reference_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_selection_back_reference_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_selection_back_reference_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withValue", b"(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the given value to use for this operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withValue(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContentProviderOperation_Builder::with_value(
  self : ContentProviderOperation_Builder,
  key : String,
  value : T?,
) -> ContentProviderOperation_Builder {
  let args = m_content_provider_operation_builder__with_value.borrow_args(2)
  args.set_string(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_content_provider_operation_builder__with_value.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_value.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_value_back_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withValueBackReference",
  b"(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;", false,
)

///|
/// Configure the given value to be dynamically overwritten using the result of a previous operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withValueBackReference(java.lang.String,%20int)>
pub fn ContentProviderOperation_Builder::with_value_back_reference(
  self : ContentProviderOperation_Builder,
  key : String,
  from_index : Int32,
) -> ContentProviderOperation_Builder {
  let args = m_content_provider_operation_builder__with_value_back_reference.borrow_args(
    2,
  )
  args.set_string(0, key)
  args.set_i32(1, from_index)
  let value = m_content_provider_operation_builder__with_value_back_reference.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_value_back_reference.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_value_back_reference_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withValueBackReference",
  b"(Ljava/lang/String;ILjava/lang/String;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the given value to be dynamically overwritten using the result of a previous operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withValueBackReference(java.lang.String,%20int,%20java.lang.String)>
pub fn ContentProviderOperation_Builder::with_value_back_reference_string(
  self : ContentProviderOperation_Builder,
  key : String,
  from_index : Int32,
  from_key : String,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation_builder__with_value_back_reference_string.borrow_args(
    3,
  )
  args.set_string(0, key)
  args.set_i32(1, from_index)
  args.set_string(2, from_key)
  let value = m_content_provider_operation_builder__with_value_back_reference_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_operation_builder__with_value_back_reference_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation_Builder::with_value_back_reference_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation_builder__with_value_back_references : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withValueBackReferences",
  b"(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the given values to be dynamically overwritten using the result of a previous operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withValueBackReferences(android.content.ContentValues)>
pub fn[T : IsContentValues] ContentProviderOperation_Builder::with_value_back_references(
  self : ContentProviderOperation_Builder,
  back_references : T,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation_builder__with_value_back_references.invoke_obj_obj(
    self.0,
    back_references.as_content_values().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withValues", b"(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// Configure the values to use for this operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withValues(android.content.ContentValues)>
pub fn[T : IsContentValues] ContentProviderOperation_Builder::with_values(
  self : ContentProviderOperation_Builder,
  values : T,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation_builder__with_values.invoke_obj_obj(
    self.0,
    values.as_content_values().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
let m_content_provider_operation_builder__with_yield_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation$Builder", b"withYieldAllowed", b"(Z)Landroid/content/ContentProviderOperation$Builder;",
  false,
)

///|
/// If set to true then the operation allows yielding the database to other transactions if the database is contended.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation.Builder#withYieldAllowed(boolean)>
pub fn ContentProviderOperation_Builder::with_yield_allowed(
  self : ContentProviderOperation_Builder,
  yield_allowed : Bool,
) -> ContentProviderOperation_Builder {
  let args = m_content_provider_operation_builder__with_yield_allowed.borrow_args(
    1,
  )
  args.set_bool(0, yield_allowed)
  let value = m_content_provider_operation_builder__with_yield_allowed.invoke_obj(
    self.0,
    args,
  )
  m_content_provider_operation_builder__with_yield_allowed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProviderOperation_Builder::cast(
  obj : T,
) -> ContentProviderOperation_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
