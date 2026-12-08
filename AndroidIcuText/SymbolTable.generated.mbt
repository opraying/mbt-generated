///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SymbolTable>
/// java: android.icu.text.SymbolTable
pub struct SymbolTable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SymbolTable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SymbolTable with fn from_jobject(obj) {
  SymbolTable(obj)
}

///|
pub impl @JniRuntime.JavaObject for SymbolTable with fn static_class_name() {
  Some(b"android/icu/text/SymbolTable")
}

///|
pub impl Eq for SymbolTable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SymbolTable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SymbolTable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SymbolTable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SymbolTable with Eq::{equal, not_equal}

///|
pub extend SymbolTable with Hash::{hash_combine, hash}

///|
pub extend SymbolTable with Show::{output, to_string}

///|
pub impl @debug.Debug for SymbolTable with fn to_repr(self) {
  @debug.Repr::opaque_("SymbolTable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SymbolTable with @debug.Debug::{to_repr}

///|
pub(open) trait IsSymbolTable {
  fn as_symbol_table(Self) -> SymbolTable
}

///|
pub impl IsSymbolTable for SymbolTable with fn as_symbol_table(self) {
  self
}

///|
pub extend SymbolTable with IsSymbolTable::{as_symbol_table}

///|
pub impl @JavaLang.IsObject for SymbolTable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SymbolTable with @JavaLang.IsObject::{as_object}

///|
let f_symbol_table__symbol_ref : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SymbolTable", b"SYMBOL_REF", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SymbolTable#SYMBOL_REF>
pub fn SymbolTable::get_symbol_ref() -> UInt16 {
  f_symbol_table__symbol_ref.get_static_char()
}

///|
let m_symbol_table__lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SymbolTable", b"lookup", b"(Ljava/lang/String;)[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SymbolTable#lookup(java.lang.String)>
pub fn SymbolTable::lookup(
  self : SymbolTable,
  arg0 : String,
) -> @JniRuntime.JCharArray? {
  let args = m_symbol_table__lookup.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_symbol_table__lookup.invoke_obj(self.0, args)
  args.drop_locals()
  m_symbol_table__lookup.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_symbol_table__lookup_matcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SymbolTable", b"lookupMatcher", b"(I)Landroid/icu/text/UnicodeMatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SymbolTable#lookupMatcher(int)>
pub fn SymbolTable::lookup_matcher(
  self : SymbolTable,
  arg0 : Int32,
) -> UnicodeMatcher? {
  let value = m_symbol_table__lookup_matcher.invoke_obj_i32(self.0, arg0)
  match value {
    None => None
    Some(obj) => Some(UnicodeMatcher::from_jobject(obj))
  }
}

///|
let m_symbol_table__parse_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SymbolTable", b"parseReference", b"(Ljava/lang/String;Ljava/text/ParsePosition;I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SymbolTable#parseReference(java.lang.String,%20java.text.ParsePosition,%20int)>
pub fn[T : @JavaText.IsParsePosition] SymbolTable::parse_reference(
  self : SymbolTable,
  arg0 : String,
  arg1 : T,
  arg2 : Int32,
) -> String? {
  let args = m_symbol_table__parse_reference.borrow_args(3)
  args.set_string(0, arg0)
  let held1 = arg1.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  let value = m_symbol_table__parse_reference.invoke_string(self.0, args)
  args.drop_locals()
  m_symbol_table__parse_reference.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SymbolTable::cast(obj : T) -> SymbolTable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.icu.text.SymbolTable`.
pub fn SymbolTable::implement(
  lookup? : (String?) -> @JniRuntime.JCharArray? raise?,
  lookup_matcher? : (Int32) -> UnicodeMatcher? raise?,
  parse_reference? : (String?, @JavaText.ParsePosition?, Int32) -> String? raise?,
) -> SymbolTable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/icu/text/SymbolTable"], (
    __sig,
    __args,
  ) => {
    if __sig == "lookup(Ljava/lang/String;)[C" && __args.length() >= 1 {
      match lookup {
        None => None
        Some(__cb) => {
          let __a0 : String? = match __args[0] {
            None => None
            Some(obj) => Some(obj.as_string())
          }
          match __cb(__a0) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig == "lookupMatcher(I)Landroid/icu/text/UnicodeMatcher;" &&
      __args.length() >= 1 {
      match lookup_matcher {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          match __cb(__a0) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig ==
      "parseReference(Ljava/lang/String;Ljava/text/ParsePosition;I)Ljava/lang/String;" &&
      __args.length() >= 3 {
      match parse_reference {
        None => None
        Some(__cb) => {
          let __a0 : String? = match __args[0] {
            None => None
            Some(obj) => Some(obj.as_string())
          }
          let __a1 : @JavaText.ParsePosition? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaText.ParsePosition::from_jobject(obj))
          }
          let __a2 = @JniRuntime.unbox_int(__args[2])
          match __cb(__a0, __a1, __a2) {
            None => None
            Some(__s) => @JniRuntime.jstring(__s)
          }
        }
      }
    } else {
      None
    }
  })
  SymbolTable::from_jobject(__proxy)
}
