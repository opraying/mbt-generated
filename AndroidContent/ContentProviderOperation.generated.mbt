///|
/// Represents a single operation to be performed as part of a batch of operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation>
/// java: android.content.ContentProviderOperation
pub struct ContentProviderOperation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProviderOperation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderOperation with fn from_jobject(
  obj,
) {
  ContentProviderOperation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderOperation with fn static_class_name() {
  Some(b"android/content/ContentProviderOperation")
}

///|
pub impl Eq for ContentProviderOperation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProviderOperation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProviderOperation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProviderOperation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProviderOperation with Eq::{equal, not_equal}

///|
pub extend ContentProviderOperation with Hash::{hash_combine, hash}

///|
pub extend ContentProviderOperation with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProviderOperation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProviderOperation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProviderOperation with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProviderOperation {
  fn as_content_provider_operation(Self) -> ContentProviderOperation
}

///|
pub impl IsContentProviderOperation for ContentProviderOperation with fn as_content_provider_operation(
  self,
) {
  self
}

///|
pub extend ContentProviderOperation with IsContentProviderOperation::{
  as_content_provider_operation,
}

///|
pub impl @AndroidOs.IsParcelable for ContentProviderOperation with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ContentProviderOperation with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ContentProviderOperation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProviderOperation with @JavaLang.IsObject::{as_object}

///|
let f_content_provider_operation__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentProviderOperation", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/ContentProviderOperation;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#CREATOR>
pub fn ContentProviderOperation::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_content_provider_operation__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_content_provider_operation__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"apply", b"(Landroid/content/ContentProvider;[Landroid/content/ContentProviderResult;I)Landroid/content/ContentProviderResult;",
  false,
)

///|
/// Applies this operation using the given provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#apply(android.content.ContentProvider,%20android.content.ContentProviderResult[],%20int)>
pub fn[T : IsContentProvider] ContentProviderOperation::apply(
  self : ContentProviderOperation,
  provider : T,
  back_refs : @JniRuntime.JObjectArray[ContentProviderResult],
  num_back_refs : Int32,
) -> ContentProviderResult raise @JniRuntime.JniError {
  let args = m_content_provider_operation__apply.borrow_args(3)
  let held0 = provider.as_content_provider().as_jobject()
  args.set_obj(0, held0)
  let held1 = back_refs.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, num_back_refs)
  let value = m_content_provider_operation__apply.invoke_obj(self.0, args)
  m_content_provider_operation__apply.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderResult::from_jobject(obj)
  }
}

///|
let m_content_provider_operation__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#describeContents()>
pub fn ContentProviderOperation::describe_contents(
  self : ContentProviderOperation,
) -> Int32 {
  let value = m_content_provider_operation__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_content_provider_operation__is_assert_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isAssertQuery", b"()Z", false,
)

///|
/// Returns true if the operation represents an assert query.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isAssertQuery()>
pub fn ContentProviderOperation::is_assert_query(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_assert_query.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_content_provider_operation__is_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isCall", b"()Z", false,
)

///|
/// Returns true if the operation represents a `ContentProvider#call` operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isCall()>
pub fn ContentProviderOperation::is_call(
  self : ContentProviderOperation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_provider_operation__is_call.invoke_bool_0(self.0)
  value
}

///|
pub fn ContentProviderOperation::is_call_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation__is_delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isDelete", b"()Z", false,
)

///|
/// Returns true if the operation represents a `ContentProvider#delete` operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isDelete()>
pub fn ContentProviderOperation::is_delete(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_delete.invoke_bool_0(self.0)
  value
}

///|
let m_content_provider_operation__is_exception_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isExceptionAllowed", b"()Z", false,
)

///|
/// Returns true if this operation allows subsequent operations to continue even if this operation throws an exception.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isExceptionAllowed()>
pub fn ContentProviderOperation::is_exception_allowed(
  self : ContentProviderOperation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_provider_operation__is_exception_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ContentProviderOperation::is_exception_allowed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation__is_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isInsert", b"()Z", false,
)

///|
/// Returns true if the operation represents a `ContentProvider#insert` operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isInsert()>
pub fn ContentProviderOperation::is_insert(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_insert.invoke_bool_0(self.0)
  value
}

///|
let m_content_provider_operation__is_read_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isReadOperation", b"()Z", false,
)

///|
/// Returns true if the operation represents an assert query.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isReadOperation()>
pub fn ContentProviderOperation::is_read_operation(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_read_operation.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_content_provider_operation__is_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isUpdate", b"()Z", false,
)

///|
/// Returns true if the operation represents a `ContentProvider#update` operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isUpdate()>
pub fn ContentProviderOperation::is_update(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_update.invoke_bool_0(self.0)
  value
}

///|
let m_content_provider_operation__is_write_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isWriteOperation", b"()Z", false,
)

///|
/// Returns true if the operation represents an insertion, deletion, or update.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isWriteOperation()>
pub fn ContentProviderOperation::is_write_operation(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_write_operation.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_content_provider_operation__is_yield_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"isYieldAllowed", b"()Z", false,
)

///|
/// Returns true if the operation allows yielding the database to other transactions if the database is contended.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#isYieldAllowed()>
pub fn ContentProviderOperation::is_yield_allowed(
  self : ContentProviderOperation,
) -> Bool {
  let value = m_content_provider_operation__is_yield_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_content_provider_operation__new_assert_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"newAssertQuery", b"(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;",
  true,
)

///|
/// Create a `Builder` suitable for building a `ContentProviderOperation` to assert a set of values as provided through `Builder#withValues(ContentValues)`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#newAssertQuery(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderOperation::new_assert_query(
  uri : T,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation__new_assert_query.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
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
let m_content_provider_operation__new_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"newCall", b"(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;",
  true,
)

///|
/// Create a `Builder` suitable for building an operation that will invoke `ContentProvider#call`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#newCall(android.net.Uri,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProviderOperation::new_call(
  uri : T,
  method_ : String?,
  arg : String?,
) -> ContentProviderOperation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation__new_call.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, method_)
  args.set_string_opt(2, arg)
  let value = m_content_provider_operation__new_call.invoke_static_obj(args)
  args.drop_locals()
  m_content_provider_operation__new_call.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProviderOperation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProviderOperation_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentProviderOperation::new_call_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation__new_delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"newDelete", b"(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;",
  true,
)

///|
/// Create a `Builder` suitable for building an operation that will invoke `ContentProvider#delete`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#newDelete(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderOperation::new_delete(
  uri : T,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation__new_delete.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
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
let m_content_provider_operation__new_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"newInsert", b"(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;",
  true,
)

///|
/// Create a `Builder` suitable for building an operation that will invoke `ContentProvider#insert`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#newInsert(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderOperation::new_insert(
  uri : T,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation__new_insert.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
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
let m_content_provider_operation__new_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"newUpdate", b"(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;",
  true,
)

///|
/// Create a `Builder` suitable for building an operation that will invoke `ContentProvider#update`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#newUpdate(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderOperation::new_update(
  uri : T,
) -> ContentProviderOperation_Builder {
  let value = m_content_provider_operation__new_update.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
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
let m_content_provider_operation__resolve_extras_back_references : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"resolveExtrasBackReferences", b"([Landroid/content/ContentProviderResult;I)Landroid/os/Bundle;",
  false,
)

///|
/// Return the extras for this operation after resolving any requested back-references using the given results.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#resolveExtrasBackReferences(android.content.ContentProviderResult[],%20int)>
pub fn ContentProviderOperation::resolve_extras_back_references(
  self : ContentProviderOperation,
  back_refs : @JniRuntime.JObjectArray[ContentProviderResult],
  num_back_refs : Int32,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_operation__resolve_extras_back_references.borrow_args(
    2,
  )
  let held0 = back_refs.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, num_back_refs)
  let value = m_content_provider_operation__resolve_extras_back_references.invoke_obj(
    self.0,
    args,
  )
  m_content_provider_operation__resolve_extras_back_references.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn ContentProviderOperation::resolve_extras_back_references_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_operation__resolve_selection_args_back_references : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"resolveSelectionArgsBackReferences",
  b"([Landroid/content/ContentProviderResult;I)[Ljava/lang/String;", false,
)

///|
/// Return the selection arguments for this operation after resolving any requested back-references using the given results.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#resolveSelectionArgsBackReferences(android.content.ContentProviderResult[],%20int)>
pub fn ContentProviderOperation::resolve_selection_args_back_references(
  self : ContentProviderOperation,
  back_refs : @JniRuntime.JObjectArray[ContentProviderResult],
  num_back_refs : Int32,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_content_provider_operation__resolve_selection_args_back_references.borrow_args(
    2,
  )
  let held0 = back_refs.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, num_back_refs)
  let value = m_content_provider_operation__resolve_selection_args_back_references.invoke_obj(
    self.0,
    args,
  )
  m_content_provider_operation__resolve_selection_args_back_references.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_content_provider_operation__resolve_value_back_references : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"resolveValueBackReferences", b"([Landroid/content/ContentProviderResult;I)Landroid/content/ContentValues;",
  false,
)

///|
/// Return the values for this operation after resolving any requested back-references using the given results.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#resolveValueBackReferences(android.content.ContentProviderResult[],%20int)>
pub fn ContentProviderOperation::resolve_value_back_references(
  self : ContentProviderOperation,
  back_refs : @JniRuntime.JObjectArray[ContentProviderResult],
  num_back_refs : Int32,
) -> ContentValues? {
  let args = m_content_provider_operation__resolve_value_back_references.borrow_args(
    2,
  )
  let held0 = back_refs.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, num_back_refs)
  let value = m_content_provider_operation__resolve_value_back_references.invoke_obj(
    self.0,
    args,
  )
  m_content_provider_operation__resolve_value_back_references.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ContentValues::from_jobject(obj))
  }
}

///|
let m_content_provider_operation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#toString()>
pub fn ContentProviderOperation::to_string_(
  self : ContentProviderOperation,
) -> String? {
  let value = m_content_provider_operation__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_content_provider_operation__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"getUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Gets the Uri for the target of the operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#getUri()>
pub fn ContentProviderOperation::uri(
  self : ContentProviderOperation,
) -> @AndroidNet.Uri {
  let value = m_content_provider_operation__uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
let m_content_provider_operation__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderOperation", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderOperation#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ContentProviderOperation::write_to_parcel(
  self : ContentProviderOperation,
  dest : T,
  flags : Int32,
) -> Unit {
  m_content_provider_operation__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProviderOperation::cast(
  obj : T,
) -> ContentProviderOperation? {
  @JniRuntime.cast(obj.as_jobject())
}
