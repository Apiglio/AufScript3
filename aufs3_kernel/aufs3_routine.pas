//AufScript Routine is a statement-like roadmap in which a Worker walks

unit aufs3_routine;

{$mode objfpc}{$H+}

interface

uses
    {$ifdef UNIX}
    cthreads, cmem,
    {$endif}
    Classes, SysUtils;

type
    //The smallest part of routine map
    TAufs3_Routine = class
        FNextRoutine:TAufs3_Routine;
    public
        procedure Execute(Worker:TObject); virtual; abstract;
        property NextRoutine:TAufs3_Routine read FNextRoutine;
    end;

implementation

end.

