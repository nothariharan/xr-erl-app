-module(xr_app).
-export([run/1, loud/1]).

%% Calls into xr_lib (repo xr-erl-lib): 3 remote call sites, 1 fun reference.
run(Name) ->
    Msg = xr_lib:greet(Name),
    xr_lib:concat(Msg, <<"!">>).

loud(Name) ->
    F = fun xr_lib:shout/1,
    F(xr_lib:greet(Name)).
