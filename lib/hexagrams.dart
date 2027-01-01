/// Canonical 易方陣: rows are lower trigrams, columns are upper trigrams.
/// Order is 乾、兌、離、震、巽、坎、艮、坤.
const List<String> kTrigrams = <String>[
  '乾',
  '兌',
  '離',
  '震',
  '巽',
  '坎',
  '艮',
  '坤',
];

const List<List<String>> kHexagramMatrix = <List<String>>[
  <String>['乾', '夬', '大有', '大壯', '小畜', '需', '大畜', '泰'],
  <String>['履', '兌', '睽', '歸妹', '中孚', '節', '損', '臨'],
  <String>['同人', '革', '離', '豐', '家人', '既濟', '賁', '明夷'],
  <String>['無妄', '隨', '噬嗑', '震', '益', '屯', '頤', '復'],
  <String>['姤', '大過', '鼎', '恆', '巽', '井', '蠱', '升'],
  <String>['訟', '困', '未濟', '解', '渙', '坎', '蒙', '師'],
  <String>['遯', '咸', '旅', '小過', '漸', '蹇', '艮', '謙'],
  <String>['否', '萃', '晉', '豫', '觀', '比', '剝', '坤'],
];

String hexagramNameAt(int row, int col) => '${kHexagramMatrix[row][col]}卦';
