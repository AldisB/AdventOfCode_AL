namespace ABI.AOC;

using System.Reflection;

table 52000 "Puzzle AOC"
{
    Caption = 'Puzzle';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ID; Integer)
        {
            Caption = 'ID';
            ToolTip = 'Specifies the value of the ID field.';
            AutoIncrement = true;
        }
        field(2; Year; Integer)
        {
            Caption = 'Year';
            ToolTip = 'Specifies the value of the Year field.';
        }
        field(3; Day; Integer)
        {
            Caption = 'Day';
            ToolTip = 'Specifies the value of the Day field.';
        }
        field(4; Resource; Text[1024])
        {
            Caption = 'URL to puzzle resource file';
            ToolTip = 'Specifies the value of the URL to puzzle resource file.';
        }
        field(5; "Answer Codeunit"; Integer)
        {
            Caption = 'Answer Codeunit';
            ToolTip = 'Specifies the value of the Answer Codeunit field.';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Codeunit), "Object ID" = filter(52000 .. 52999));
        }
    }

    keys
    {
        key(PK; ID)
        {
            Clustered = true;
        }
        key(YearDay; Year, Day)
        { }
    }
}