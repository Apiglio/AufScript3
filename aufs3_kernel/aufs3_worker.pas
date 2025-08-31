//AufScript Worker is a thread-like concept in AufScript3

unit aufs3_worker;

{$mode objfpc}{$H+}

interface

uses
    {$ifdef UNIX}
    cthreads, cmem,
    {$endif}
    Classes, SysUtils;

type
    TAufs3_Worker = class

    end;

implementation

end.

