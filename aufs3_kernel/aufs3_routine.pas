//AufScript Routine is a statement-like roadmap in which a Worker walks

unit aufs3_routine;

{$mode objfpc}{$H+}

interface

uses
    {$ifdef UNIX}
    cthreads, cmem,
    {$endif}
    Classes, SysUtils, Dialogs;

type
    //The smallest part of routine map
    TAufs3_Routine = class
    public // protected
        FNextRoutine:TAufs3_Routine;
        FDurationRec:Double;
    public
        procedure Execute(Worker:TObject); virtual; abstract;
        property NextRoutine:TAufs3_Routine read FNextRoutine;
    end;

    TA3_Test = class(TAufs3_Routine)
       procedure Execute(Worker:TObject);
    end;

implementation


procedure TA3_Test.Execute(Worker:TObject);
begin
    ShowMessage('Test');
end;

end.

