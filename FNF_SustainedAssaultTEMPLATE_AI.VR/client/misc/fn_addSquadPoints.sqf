params ["_groupname", "_pointstoadd", "_sleep"];

_time = random 20;
_time = _time / 10;

if (_sleep == true) then {uisleep _time};


  _oldpoints = fnf_squadscoreboard getOrDefault [str(_groupname), 0, true];
  _newpoints = _oldpoints + _pointstoadd;
  fnf_squadscoreboard set [str(_groupname), _newpoints];
  publicVariable "fnf_squadscoreboard";

