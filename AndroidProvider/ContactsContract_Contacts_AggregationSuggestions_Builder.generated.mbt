///|
/// A convenience builder for aggregation suggestion content URIs.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions.Builder>
/// java: android.provider.ContactsContract$Contacts$AggregationSuggestions$Builder
pub struct ContactsContract_Contacts_AggregationSuggestions_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_AggregationSuggestions_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_AggregationSuggestions_Builder with fn from_jobject(
  obj,
) {
  ContactsContract_Contacts_AggregationSuggestions_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_AggregationSuggestions_Builder with fn static_class_name() {
  Some(
    b"android/provider/ContactsContract$Contacts$AggregationSuggestions$Builder",
  )
}

///|
pub impl Eq for ContactsContract_Contacts_AggregationSuggestions_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Contacts_AggregationSuggestions_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Contacts_AggregationSuggestions_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_Contacts_AggregationSuggestions_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_Contacts_AggregationSuggestions_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_Contacts_AggregationSuggestions_Builder {
  fn as_contacts_contract_contacts_aggregation_suggestions_builder(Self) -> ContactsContract_Contacts_AggregationSuggestions_Builder
}

///|
pub impl IsContactsContract_Contacts_AggregationSuggestions_Builder for ContactsContract_Contacts_AggregationSuggestions_Builder with fn as_contacts_contract_contacts_aggregation_suggestions_builder(
  self,
) {
  self
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with IsContactsContract_Contacts_AggregationSuggestions_Builder::{
  as_contacts_contract_contacts_aggregation_suggestions_builder,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Contacts_AggregationSuggestions_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_contacts_contract_contacts_aggregation_suggestions_builder__add_name_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts$AggregationSuggestions$Builder", b"addNameParameter",
  b"(Ljava/lang/String;)Landroid/provider/ContactsContract$Contacts$AggregationSuggestions$Builder;",
  false,
)

///|
/// Add a name to be used when searching for aggregation suggestions.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions.Builder#addNameParameter(java.lang.String)>
pub fn ContactsContract_Contacts_AggregationSuggestions_Builder::add_name_parameter(
  self : ContactsContract_Contacts_AggregationSuggestions_Builder,
  name : String,
) -> ContactsContract_Contacts_AggregationSuggestions_Builder {
  let args = m_contacts_contract_contacts_aggregation_suggestions_builder__add_name_parameter.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_contacts_contract_contacts_aggregation_suggestions_builder__add_name_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_contacts_contract_contacts_aggregation_suggestions_builder__add_name_parameter.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_contacts_contract_contacts_aggregation_suggestions_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts$AggregationSuggestions$Builder", b"build",
  b"()Landroid/net/Uri;", false,
)

///|
/// Combine all of the options that have been set and return a new `Uri` object for fetching aggregation suggestions.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions.Builder#build()>
pub fn ContactsContract_Contacts_AggregationSuggestions_Builder::build(
  self : ContactsContract_Contacts_AggregationSuggestions_Builder,
) -> @AndroidNet.Uri? {
  let value = m_contacts_contract_contacts_aggregation_suggestions_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_contacts_aggregation_suggestions_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts$AggregationSuggestions$Builder", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions.Builder#Builder()>
pub fn ContactsContract_Contacts_AggregationSuggestions_Builder::new() -> ContactsContract_Contacts_AggregationSuggestions_Builder {
  let made = m_contacts_contract_contacts_aggregation_suggestions_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_contacts_contract_contacts_aggregation_suggestions_builder__set_contact_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts$AggregationSuggestions$Builder", b"setContactId",
  b"(J)Landroid/provider/ContactsContract$Contacts$AggregationSuggestions$Builder;",
  false,
)

///|
/// Optional existing contact ID.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions.Builder#setContactId(long)>
pub fn ContactsContract_Contacts_AggregationSuggestions_Builder::set_contact_id(
  self : ContactsContract_Contacts_AggregationSuggestions_Builder,
  contact_id : Int64,
) -> ContactsContract_Contacts_AggregationSuggestions_Builder {
  let value = m_contacts_contract_contacts_aggregation_suggestions_builder__set_contact_id.invoke_obj_i64(
    self.0,
    contact_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_contacts_contract_contacts_aggregation_suggestions_builder__set_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts$AggregationSuggestions$Builder", b"setLimit",
  b"(I)Landroid/provider/ContactsContract$Contacts$AggregationSuggestions$Builder;",
  false,
)

///|
/// Sets the Maximum number of suggested aggregations that should be returned.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions.Builder#setLimit(int)>
pub fn ContactsContract_Contacts_AggregationSuggestions_Builder::set_limit(
  self : ContactsContract_Contacts_AggregationSuggestions_Builder,
  limit : Int32,
) -> ContactsContract_Contacts_AggregationSuggestions_Builder {
  let value = m_contacts_contract_contacts_aggregation_suggestions_builder__set_limit.invoke_obj_i32(
    self.0,
    limit,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ContactsContract_Contacts_AggregationSuggestions_Builder::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Contacts_AggregationSuggestions_Builder::cast(
  obj : T,
) -> ContactsContract_Contacts_AggregationSuggestions_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
