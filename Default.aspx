<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Register Assembly="Infragistics45.Web.v21.1, Version=21.1.20211.2, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" Namespace="Infragistics.Web.UI.GridControls" TagPrefix="ig" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <script>
        function checkAll() {
            var grid = $find("WebDataGrid1");
            var rows = grid.get_rows();

            for (var i = 0; i < rows.get_length(); i++) {
                rows.get_row(i).get_cellByColumnKey("IsChecked").set_value(true);
            }
        }
        function uncheckAll() {
            var grid = $find("WebDataGrid1");
            var rows = grid.get_rows();

            for (var i = 0; i < rows.get_length() ; i++) {
                rows.get_row(i).get_cellByColumnKey("IsChecked").set_value(false);
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
    
        <ig:WebDataGrid ID="WebDataGrid1" runat="server" Height="350px" Width="400px"
            AutoGenerateColumns="False" DataKeyFields="ID">
            <Columns>
                <ig:BoundDataField Key="ID" DataFieldName="ID" Hidden="true">
                    <Header Text="ID" />
                </ig:BoundDataField>
                <ig:UnboundCheckBoxField Key="IsChecked" HeaderCheckBoxMode="Off">
                    <Header Text="IsChecked" />
                </ig:UnboundCheckBoxField>
                <ig:BoundDataField Key="Name" DataFieldName="Name">
                    <Header Text="Name" />
                </ig:BoundDataField>
                <ig:BoundDataField Key="Age" DataFieldName="Age">
                    <Header Text="Age" />
                </ig:BoundDataField>
                <ig:BoundDataField Key="HomeTown" DataFieldName="HomeTown">
                    <Header Text="HomeTown" />
                </ig:BoundDataField>
            </Columns>
            <Behaviors>
                <ig:EditingCore>
                    <Behaviors>
                        <ig:CellEditing>
                        </ig:CellEditing>
                    </Behaviors>
                </ig:EditingCore>
                <ig:Activation>
                </ig:Activation>
            </Behaviors>
        </ig:WebDataGrid>
    </div>
    </form>
    <p>
        <input id="Button1" type="button" value="全行をチェック" onclick="checkAll()" /></p>
        <input id="Button2" type="button" value="全行をチェック解除" onclick="uncheckAll()" /></p>
</body>
</html>
