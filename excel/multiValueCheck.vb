' This will populate the cell with "exists" if both W2 & U2 cell values exist on a single row in the array its checking (Sheet6)

=IF(COUNTIFS(Sheet6!D$2:D$115,'Sheet1'!W2,Sheet1!B$2:B$115,'Sheet1'!U2) >0, "exists", "")