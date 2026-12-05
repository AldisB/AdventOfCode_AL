namespace ABI.AOC;

page 52000 "Adventure of Code AOC"
{
    ApplicationArea = All;
    Caption = 'Adventure of Code';
    PageType = List;
    SourceTable = "Puzzle AOC";
    UsageCategory = Tasks;

    SourceTableView = sorting(Year, Day) order(descending);
    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Year; Rec.Year)
                {
                }
                field(Day; Rec.Day)
                {
                }
                field(Resource; Rec.Resource)
                {
                }
                field("Answer Codeunit"; Rec."Answer Codeunit")
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(GetResult)
            {
                ApplicationArea = All;
                Caption = 'Get result';
                Image = Approve;
                ToolTip = 'Get result from selecte codeunit';

                trigger OnAction()
                begin
                    Codeunit.Run(Rec."Answer Codeunit", Rec)
                end;
            }
        }
        area(Promoted)
        {
            actionref(GetResult_Promoted; GetResult)
            {
            }
        }
    }
}