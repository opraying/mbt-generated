///|
/// Helper class for building or manipulating URI references.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder>
/// java: android.net.Uri$Builder
pub struct Uri_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Uri_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Uri_Builder with fn from_jobject(obj) {
  Uri_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Uri_Builder with fn static_class_name() {
  Some(b"android/net/Uri$Builder")
}

///|
pub impl Eq for Uri_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Uri_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Uri_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Uri_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Uri_Builder with Eq::{equal, not_equal}

///|
pub extend Uri_Builder with Hash::{hash_combine, hash}

///|
pub extend Uri_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Uri_Builder with fn to_repr(self) {
  @debug.Repr::opaque_("Uri_Builder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Uri_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsUri_Builder {
  fn as_uri_builder(Self) -> Uri_Builder
}

///|
pub impl IsUri_Builder for Uri_Builder with fn as_uri_builder(self) {
  self
}

///|
pub extend Uri_Builder with IsUri_Builder::{as_uri_builder}

///|
pub impl @JavaLang.IsObject for Uri_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Uri_Builder with @JavaLang.IsObject::{as_object}

///|
let m_uri_builder__append_encoded_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"appendEncodedPath", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Appends the given segment to the path.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#appendEncodedPath(java.lang.String)>
pub fn Uri_Builder::append_encoded_path(
  self : Uri_Builder,
  new_segment : String,
) -> Uri_Builder {
  let args = m_uri_builder__append_encoded_path.borrow_args(1)
  args.set_string(0, new_segment)
  let value = m_uri_builder__append_encoded_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__append_encoded_path.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__append_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"appendPath", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Encodes the given segment and appends it to the path.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#appendPath(java.lang.String)>
pub fn Uri_Builder::append_path(
  self : Uri_Builder,
  new_segment : String,
) -> Uri_Builder {
  let args = m_uri_builder__append_path.borrow_args(1)
  args.set_string(0, new_segment)
  let value = m_uri_builder__append_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__append_path.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__append_query_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"appendQueryParameter", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Encodes the key and value and then appends the parameter to the query string.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#appendQueryParameter(java.lang.String,%20java.lang.String)>
pub fn Uri_Builder::append_query_parameter(
  self : Uri_Builder,
  key : String,
  value : String,
) -> Uri_Builder {
  let args = m_uri_builder__append_query_parameter.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_uri_builder__append_query_parameter.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__append_query_parameter.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"authority", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Encodes and sets the authority.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#authority(java.lang.String)>
pub fn Uri_Builder::authority(
  self : Uri_Builder,
  authority : String,
) -> Uri_Builder {
  let args = m_uri_builder__authority.borrow_args(1)
  args.set_string(0, authority)
  let value = m_uri_builder__authority.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__authority.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"build", b"()Landroid/net/Uri;", false,
)

///|
/// Constructs a Uri with the current attributes.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#build()>
pub fn Uri_Builder::build(self : Uri_Builder) -> Uri? {
  let value = m_uri_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Uri::from_jobject(obj))
  }
}

///|
let m_uri_builder__clear_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"clearQuery", b"()Landroid/net/Uri$Builder;", false,
)

///|
/// Clears the the previously set query.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#clearQuery()>
pub fn Uri_Builder::clear_query(self : Uri_Builder) -> Uri_Builder {
  let value = m_uri_builder__clear_query.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__encoded_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"encodedAuthority", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the previously encoded authority.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#encodedAuthority(java.lang.String)>
pub fn Uri_Builder::encoded_authority(
  self : Uri_Builder,
  authority : String,
) -> Uri_Builder {
  let args = m_uri_builder__encoded_authority.borrow_args(1)
  args.set_string(0, authority)
  let value = m_uri_builder__encoded_authority.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__encoded_authority.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__encoded_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"encodedFragment", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the previously encoded fragment.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#encodedFragment(java.lang.String)>
pub fn Uri_Builder::encoded_fragment(
  self : Uri_Builder,
  fragment : String,
) -> Uri_Builder {
  let args = m_uri_builder__encoded_fragment.borrow_args(1)
  args.set_string(0, fragment)
  let value = m_uri_builder__encoded_fragment.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__encoded_fragment.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__encoded_opaque_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"encodedOpaquePart", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the previously encoded opaque scheme-specific-part.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#encodedOpaquePart(java.lang.String)>
pub fn Uri_Builder::encoded_opaque_part(
  self : Uri_Builder,
  opaque_part : String,
) -> Uri_Builder {
  let args = m_uri_builder__encoded_opaque_part.borrow_args(1)
  args.set_string(0, opaque_part)
  let value = m_uri_builder__encoded_opaque_part.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__encoded_opaque_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__encoded_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"encodedPath", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the previously encoded path.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#encodedPath(java.lang.String)>
pub fn Uri_Builder::encoded_path(
  self : Uri_Builder,
  path : String,
) -> Uri_Builder {
  let args = m_uri_builder__encoded_path.borrow_args(1)
  args.set_string(0, path)
  let value = m_uri_builder__encoded_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__encoded_path.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__encoded_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"encodedQuery", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the previously encoded query.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#encodedQuery(java.lang.String)>
pub fn Uri_Builder::encoded_query(
  self : Uri_Builder,
  query : String,
) -> Uri_Builder {
  let args = m_uri_builder__encoded_query.borrow_args(1)
  args.set_string(0, query)
  let value = m_uri_builder__encoded_query.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__encoded_query.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"fragment", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Encodes and sets the fragment.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#fragment(java.lang.String)>
pub fn Uri_Builder::fragment(
  self : Uri_Builder,
  fragment : String,
) -> Uri_Builder {
  let args = m_uri_builder__fragment.borrow_args(1)
  args.set_string(0, fragment)
  let value = m_uri_builder__fragment.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__fragment.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#Builder()>
pub fn Uri_Builder::new() -> Uri_Builder {
  let made = m_uri_builder__new.invoke_new_0()
  match made {
    Some(obj) => Uri_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_uri_builder__opaque_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"opaquePart", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Encodes and sets the given opaque scheme-specific-part.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#opaquePart(java.lang.String)>
pub fn Uri_Builder::opaque_part(
  self : Uri_Builder,
  opaque_part : String,
) -> Uri_Builder {
  let args = m_uri_builder__opaque_part.borrow_args(1)
  args.set_string(0, opaque_part)
  let value = m_uri_builder__opaque_part.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__opaque_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"path", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the path. Leaves '/' characters intact but encodes others as necessary.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#path(java.lang.String)>
pub fn Uri_Builder::path(self : Uri_Builder, path : String) -> Uri_Builder {
  let args = m_uri_builder__path.borrow_args(1)
  args.set_string(0, path)
  let value = m_uri_builder__path.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__path.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"query", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Encodes and sets the query.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#query(java.lang.String)>
pub fn Uri_Builder::query(self : Uri_Builder, query : String) -> Uri_Builder {
  let args = m_uri_builder__query.borrow_args(1)
  args.set_string(0, query)
  let value = m_uri_builder__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__query.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"scheme", b"(Ljava/lang/String;)Landroid/net/Uri$Builder;",
  false,
)

///|
/// Sets the scheme.
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#scheme(java.lang.String)>
pub fn Uri_Builder::scheme(self : Uri_Builder, scheme : String) -> Uri_Builder {
  let args = m_uri_builder__scheme.borrow_args(1)
  args.set_string(0, scheme)
  let value = m_uri_builder__scheme.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri_builder__scheme.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri_Builder::from_jobject(obj)
  }
}

///|
let m_uri_builder__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri$Builder", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Uri.Builder#toString()>
pub fn Uri_Builder::to_string_(self : Uri_Builder) -> String? {
  let value = m_uri_builder__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Uri_Builder::cast(obj : T) -> Uri_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
