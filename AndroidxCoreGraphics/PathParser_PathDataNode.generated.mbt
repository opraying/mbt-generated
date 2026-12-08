///|
/// Each PathDataNode represents one command in the "d" attribute of the svg file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser.PathDataNode>
/// java: androidx.core.graphics.PathParser$PathDataNode
pub struct PathParser_PathDataNode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathParser_PathDataNode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathParser_PathDataNode with fn from_jobject(
  obj,
) {
  PathParser_PathDataNode(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathParser_PathDataNode with fn static_class_name() {
  Some(b"androidx/core/graphics/PathParser$PathDataNode")
}

///|
pub impl Eq for PathParser_PathDataNode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathParser_PathDataNode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathParser_PathDataNode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathParser_PathDataNode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathParser_PathDataNode with Eq::{equal, not_equal}

///|
pub extend PathParser_PathDataNode with Hash::{hash_combine, hash}

///|
pub extend PathParser_PathDataNode with Show::{output, to_string}

///|
pub impl @debug.Debug for PathParser_PathDataNode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PathParser_PathDataNode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PathParser_PathDataNode with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathParser_PathDataNode {
  fn as_path_parser_path_data_node(Self) -> PathParser_PathDataNode
}

///|
pub impl IsPathParser_PathDataNode for PathParser_PathDataNode with fn as_path_parser_path_data_node(
  self,
) {
  self
}

///|
pub extend PathParser_PathDataNode with IsPathParser_PathDataNode::{
  as_path_parser_path_data_node,
}

///|
pub impl @JavaLang.IsObject for PathParser_PathDataNode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathParser_PathDataNode with @JavaLang.IsObject::{as_object}

///|
let m_path_parser_path_data_node__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser$PathDataNode", b"getType", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser.PathDataNode#getType()>
pub fn PathParser_PathDataNode::get_type(
  self : PathParser_PathDataNode,
) -> UInt16 {
  let value = m_path_parser_path_data_node__get_type.invoke_char_0(self.0)
  value
}

///|
let m_path_parser_path_data_node__interpolate_path_data_node : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser$PathDataNode", b"interpolatePathDataNode",
  b"(Landroidx/core/graphics/PathParser$PathDataNode;Landroidx/core/graphics/PathParser$PathDataNode;F)V",
  false,
)

///|
/// The current PathDataNode will be interpolated between the nodeFrom and nodeTo according to the fraction.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser.PathDataNode#interpolatePathDataNode(androidx.core.graphics.PathParser.PathDataNode,%20androidx.core.graphics.PathParser.PathDataNode,%20float)>
pub fn[T0 : IsPathParser_PathDataNode, T1 : IsPathParser_PathDataNode] PathParser_PathDataNode::interpolate_path_data_node(
  self : PathParser_PathDataNode,
  node_from : T0,
  node_to : T1,
  fraction : Float,
) -> Unit {
  let args = m_path_parser_path_data_node__interpolate_path_data_node.borrow_args(
    3,
  )
  let held0 = node_from.as_path_parser_path_data_node().as_jobject()
  args.set_obj(0, held0)
  let held1 = node_to.as_path_parser_path_data_node().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, fraction)
  m_path_parser_path_data_node__interpolate_path_data_node.invoke_void(
    self.0,
    args,
  )
  m_path_parser_path_data_node__interpolate_path_data_node.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_path_parser_path_data_node__nodes_to_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser$PathDataNode", b"nodesToPath", b"([Landroidx/core/graphics/PathParser$PathDataNode;Landroid/graphics/Path;)V",
  true,
)

///|
/// Convert an array of PathDataNode to Path.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser.PathDataNode#nodesToPath(androidx.core.graphics.PathParser.PathDataNode[],%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] PathParser_PathDataNode::nodes_to_path(
  node : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  path : T,
) -> Unit {
  let args = m_path_parser_path_data_node__nodes_to_path.borrow_args(2)
  let held0 = node.as_jobject()
  args.set_obj(0, held0)
  let held1 = path.as_path().as_jobject()
  args.set_obj(1, held1)
  m_path_parser_path_data_node__nodes_to_path.invoke_static_void(args)
  m_path_parser_path_data_node__nodes_to_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_path_parser_path_data_node__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser$PathDataNode", b"getParams", b"()[F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser.PathDataNode#getParams()>
pub fn PathParser_PathDataNode::params(
  self : PathParser_PathDataNode,
) -> @JniRuntime.JFloatArray {
  let value = m_path_parser_path_data_node__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathParser_PathDataNode::cast(
  obj : T,
) -> PathParser_PathDataNode? {
  @JniRuntime.cast(obj.as_jobject())
}
