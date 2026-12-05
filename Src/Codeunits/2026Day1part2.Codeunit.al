namespace ABI.AOC;

codeunit 52004 "2026 Day 1 part 2 AOC"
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
        IDs: array[3] of Integer;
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

        GetMaxValues(CountedList, IDs);
        LineScore := IDs[1] * IDs[2] * IDs[3];
        exit(LineScore);
    end;

    local procedure GetMaxValues(CountedList: Dictionary of [Integer, Integer]; var IDs: array[3] of Integer);
    var
        index: integer;
        value: integer;
        MinValue: array[3] of Integer;
    begin
        MinValue[1] := 99999;
        MinValue[2] := 99999;
        MinValue[3] := 99999;
        foreach index in CountedList.Keys do begin
            value := CountedList.Get(index);
            if (value < MinValue[1]) or (value < MinValue[2]) or (value < MinValue[3]) then begin
                reorderarrays(MinValue, IDs);

                MinValue[1] := value;
                IDs[1] := index;
            end;
        end;
    end;

    local procedure reorderarrays(var MinValue: array[3] of Integer; var IDs: array[3] of Integer);
    var
        i, tempInt : integer;

    begin
        for i := 1 to 2 do
            if MinValue[i] < MinValue[i + 1] then begin
                tempInt := MinValue[i + 1];
                MinValue[i + 1] := MinValue[i];
                MinValue[i] := tempInt;

                tempInt := IDs[i + 1];
                IDs[i + 1] := Ids[i];
                Ids[i] := tempInt;
            end;
    end;
}