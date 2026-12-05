namespace ABI.AOC;

codeunit 52000 "2026 Day 1 part 1 AOC"
{
    TableNo = "Puzzle AOC";

    trigger OnRun()
    var
        SourceInStream: InStream;
        Score, LineID : Integer;
        AllLines: List of [integer];
        Line: Text;
    begin
        NavApp.GetResource(rec.Resource, SourceInStream, TextEncoding::UTF8);
        if SourceInStream.Length = 0 then
            exit;

        //Create list of subsets
        while not SourceInStream.EOS do begin
            SourceInStream.ReadText(Line);
            Line := Line.Trim();
            Evaluate(LineID, Line);
            AllLines.Add(LineID);
        end;

        Score := GetScore(AllLines);

        Message(Format(Score));
    end;

    local procedure GetScore(AllLines: List of [integer]): Integer;
    var
        i: Integer;
        ID: integer;
        LineScore: Integer;
        CountedList: Dictionary of [Integer, Integer];
        CurrentCount: Integer;
        MaxIDs: array[3] of Integer;
    begin
        LineScore := 0;
        for i := 1 to AllLines.Count do begin
            ID := AllLines.Get(i);

            // Count elements
            if not CountedList.ContainsKey(ID) then
                CountedList.Add(ID, 1)
            else begin
                CurrentCount := CountedList.Get(ID);
                CountedList.Set(ID, CurrentCount + 1);
            end;
        end;

        GetMaxValues(CountedList, MaxIDs);
        LineScore := MaxIDs[1] * MaxIDs[2] * MaxIDs[3];
        exit(LineScore);
    end;

    local procedure GetMaxValues(CountedList: Dictionary of [Integer, Integer]; var MaxIDs: array[3] of Integer);
    var
        index: integer;
        value: integer;
        MaxValue: array[3] of Integer;
    begin
        foreach index in CountedList.Keys do begin
            value := CountedList.Get(index);
            case true of
                value > MaxValue[1]:
                    begin
                        MaxValue[1] := value;
                        MaxIDs[1] := index;
                    end;
                value > MaxValue[2]:
                    begin
                        MaxValue[2] := value;
                        MaxIDs[2] := index;
                    end;
                value > MaxValue[3]:
                    begin
                        MaxValue[3] := value;
                        MaxIDs[3] := index;
                    end;
            end;
        end;
    end;
}