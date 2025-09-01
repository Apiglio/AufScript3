//AufScript Worker is a thread-like concept in AufScript3

unit aufs3_worker;

{$mode objfpc}{$H+}

interface

uses
    {$ifdef UNIX}
    cthreads, cmem,
    {$endif}
    Classes, SysUtils, ExtCtrls;

type

    TAufs3PointState = (aufs3_ps_BeforeRun=0, aufs3_ps_Running=1);
    TAufs3WorkerState = (aufs3_ws_Ready=0, aufs3_ws_Running=1, aufs3_ws_HearingTimer=2, aufs3_ws_HearingInterupt=3, aufs3_ws_Interupted=4);

    TAufs3_Worker_Thread = class;
    TAufs3_Worker_Timer = class;
    TAufs3_Worker = class
        FWorkerThread:TAufs3_Worker_Thread;
        FWorkerTimer:TAufs3_Worker_Timer;
        FDurationRec:Double;
        FStartPoint:TObject;   //TAufs3_Routine; reset to this routine
        FEndPoint:TObject;     //TAufs3_Routine; after running this routine and stop
        FCurrentPoint:TObject; //TAufs3_Routine; ongoing routine or next routine
        FPointState:TAufs3PointState;
        FWorkerState:TAufs3WorkerState;
        FRunning:Boolean;
    public
        procedure Run;   //Start or Resume
        procedure Hold;  //Pause
        procedure Reset; //Stop and ready to ReStart
    protected
        procedure Walk;  //step by step walking in the routine map
    public
        constructor Create;
        destructor Destroy; override;
    end;


    TAufs3_Worker_Thread = class(TThread)
    protected
        procedure Execute;
    public
        constructor Create;
    end;

    TAufs3_Worker_Timer = class(TTimer)

    end;

implementation


{ TAufs3_Worker }
procedure TAufs3_Worker.Run;
begin

end;

procedure TAufs3_Worker.Hold;
begin
    FRunning:=false;
    FWorkerThread.Suspend;
end;

procedure TAufs3_Worker.Reset;
begin
    FRunning:=true;

end;

procedure TAufs3_Worker.Walk;
begin

end;

constructor TAufs3_Worker.Create;
begin
    inherited Create;
    FWorkerThread:=TAufs3_Worker_Thread.Create();
    FWorkerTimer:=TAufs3_Worker_Timer.Create(nil);
end;

destructor TAufs3_Worker.Destroy;
begin

    inherited Destroy;
end;




{ TAufs3_Worker_Thread }

procedure TAufs3_Worker_Thread.Execute;
begin

end;

end.

