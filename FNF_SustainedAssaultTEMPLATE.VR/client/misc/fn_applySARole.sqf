params ["_loadout", "_side", "_unit"];


_rolename = "Combat Engineer";
_rolecount = 0;

{
  _thisrole = _x getvariable "fnfLoadout";  
  if (_thisrole == _loadout) then {_rolecount = _rolecount + 1};

} forEach allPlayers select {side _x == _side};

//if (_rolecount == 0) then {
[_loadout] remoteExec ["fnf_loadout_fnc_applyLoadout", _unit];
_unit setVariable ["fnfLoadout", "CE", true];
//call fnf_fnc_fortifyClient;
//} else {
//	["<t align='center'>Attention!<br/>No Combat Engineer roles are available.<br/>Wait for one to be vacated and try again.</t>", "error", 20] call fnf_ui_fnc_notify;
//;};

