let
    Source = Folder.Files("C:\Users\uzran\Downloads\sales folder pq"),
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Content"}),
    #"Added Custom" = Table.AddColumn(#"Removed Other Columns", "data", each Excel.Workbook([Content])),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom",{"Content"}),
    #"Expanded data" = Table.ExpandTableColumn(#"Removed Columns", "data", {"Name", "Data", "Item", "Kind", "Hidden"}, {"Name", "Data.1", "Item", "Kind", "Hidden"}),
    #"Removed Other Columns1" = Table.SelectColumns(#"Expanded data",{"Name", "Data.1"}),
    #"Reordered Columns" = Table.ReorderColumns(#"Removed Other Columns1",{"Name", "Data.1"}),
    #"Added Custom1" = Table.AddColumn(#"Reordered Columns", "Data.2", each Table.PromoteHeaders([Data.1])),
    #"Removed Columns1" = Table.RemoveColumns(#"Added Custom1",{"Data.1"}),
    #"Expanded Data.2" = Table.ExpandTableColumn(#"Removed Columns1", "Data.2", {"Order Number", "Customer Name", "City", "Pin code", "Product", "Category", "Payment Date", "Quantity", "Sales Amount"}, {"Order Number", "Customer Name", "City", "Pin code", "Product", "Category", "Payment Date", "Quantity", "Sales Amount"})
in
    #"Expanded Data.2"