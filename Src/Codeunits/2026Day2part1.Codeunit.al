namespace ABI.AOC;

codeunit 52005 "2026 Day 2 part 1 AOC"
{
    TableNo = "Puzzle AOC";

    trigger OnRun()
    var
        SourceInStream: InStream;
        Score: Integer;
        Path: Text;
    begin
        NavApp.GetResource(rec.Resource, SourceInStream, TextEncoding::UTF8);
        if SourceInStream.Length = 0 then
            exit;

        //one line in input
        SourceInStream.ReadText(Path);
        Path := Path.Trim();

        Score := GetScore(Path);

        Message(Format(Score));
    end;

    local procedure GetScore(Path: Text): Integer;
    var
        CurrentPosition, TotalSteps : Integer;
        PathLenght: Integer;
    begin
        TotalSteps := StrLen(Path);

        if TotalSteps < 2 then
            exit(0);

        // distance to 1st waypoint
        PathLenght := GetSteps(Path[1]) - 1;

        CurrentPosition := 2;

        while CurrentPosition <= TotalSteps do begin
            PathLenght += Distance(Path[CurrentPosition - 1], Path[CurrentPosition]);
            CurrentPosition += 1;
        end;

        exit(PathLenght);
    end;

    local procedure GetSteps(WayPoint: Char): Integer
    begin
        Case WayPoint of
            'r':
                exit(1);
            'o':
                exit(2);
            'y':
                exit(3);
            'g':
                exit(4);
            'b':
                exit(5);
            'v':
                exit(6);
        end;
    end;

    local procedure Distance(PreviousWayPoint: Char; WayPoint: Char): Integer
    var
        PreviousWayPointStep, WayPointStep : Integer;
    begin
        PreviousWayPointStep := GetSteps(PreviousWayPoint);
        WayPointStep := GetSteps(WayPoint);

        case true of
            PreviousWayPointStep < WayPointStep:
                exit(WayPointStep - PreviousWayPointStep);
            PreviousWayPointStep > WayPointStep:
                // Steps till end + steps from begining
                exit(6 - PreviousWayPointStep + WayPointStep);
            else
                exit(6);

        end;
    end;
}