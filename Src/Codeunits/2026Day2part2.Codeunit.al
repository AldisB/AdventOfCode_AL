namespace ABI.AOC;

codeunit 52006 "2026 Day 2 part 2 AOC"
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

        Score := MultiplyLognestPaths(Path);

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

    local procedure CreateLongestPathForSinglePosition(Position: array[6] of Integer; var Score: Integer): Text[6];
    var
        i: integer;
        Path: Text[6];
    begin
        Path := 'r';

        for i := 6 downto 2 do
            if Position[i] > 0 then begin
                case i of
                    6:
                        Path += 'v';
                    5:
                        Path += 'b';
                    4:
                        Path += 'g';
                    3:
                        Path += 'y';
                    2:
                        Path += 'o';
                end;
                if Position[i] - 1 > 0 then
                    Score += 6 * (Position[i] - 1);
            end;

        if Position[1] > 0 then
            Score += 6 * Position[1];

        exit(Path);
    end;

    local procedure MultiplyLognestPaths(Path: text): Integer
    var
        Score, TotalSteps, CurrentPosition : Integer;
        Postition: array[6] of Integer;
    begin
        TotalSteps := StrLen(Path);
        CurrentPosition := 1;
        while CurrentPosition <= TotalSteps do begin
            Case Path[CurrentPosition] of
                'r':
                    Postition[1] += 1;
                'o':
                    Postition[2] += 1;
                'y':
                    Postition[3] += 1;
                'g':
                    Postition[4] += 1;
                'b':
                    Postition[5] += 1;
                'v':
                    Postition[6] += 1;
            end;
            CurrentPosition += 1;
        end;

        Path := CreateLongestPathForSinglePosition(Postition, Score);
        Score += GetScore(Path);

        exit(Score);
    end;
}