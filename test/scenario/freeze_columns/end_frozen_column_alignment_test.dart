import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trina_grid/src/ui/ui.dart';
import 'package:trina_grid/trina_grid.dart';

import '../../helper/column_helper.dart';
import '../../helper/row_helper.dart';
import '../../helper/test_helper_util.dart';

void main() {
  testWidgets(
    'The header and footer of an end-frozen column line up with its cells',
    (tester) async {
      await TestHelperUtil.changeWidth(
        tester: tester,
        width: 1200,
        height: 800,
      );

      final columns = [
        ...ColumnHelper.textColumn(
          'left',
          count: 1,
          frozen: TrinaColumnFrozen.start,
        ),
        ...ColumnHelper.textColumn('body', count: 3),
        ...ColumnHelper.textColumn(
          'right',
          count: 1,
          frozen: TrinaColumnFrozen.end,
          footerRenderer: (ctx) => Text(ctx.column.title),
        ),
      ];
      final rows = RowHelper.count(3, columns);

      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: TrinaGrid(columns: columns, rows: rows),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final column = columns.last;
      final cell = tester.getRect(
        find.descendant(
          of: find.byType(TrinaRightFrozenRows),
          matching: find.byKey(rows.first.cells[column.field]!.key),
        ),
      );
      final header = tester.getRect(
        find.descendant(
          of: find.byType(TrinaRightFrozenColumns),
          matching: find.byWidgetPredicate(
            (w) => w is TrinaColumnTitle && w.column == column,
          ),
        ),
      );
      final footer = tester.getRect(
        find.descendant(
          of: find.byType(TrinaRightFrozenColumnsFooter),
          matching: find.byWidgetPredicate(
            (w) => w is TrinaBaseColumnFooter && w.column == column,
          ),
        ),
      );

      expect([header.left, footer.left], [cell.left, cell.left]);
    },
  );
}
