
_chuteheight = 100;// Height to auto-open chute, ie 120 if not defined.

_actionid = player addAction ["Open Parachute", {player addBackPack "B_parachute"; player action ["openParachute", player]}];

AddParachute =
{
    private ["_paraUnit"];
    _paraUnit = _this select 0;
    _chuteheight = _this select 1;
    waitUntil {(position _paraUnit select 2) <= _chuteheight};
    _paraUnit addBackPack "B_parachute";// Add parachute
    If (vehicle _paraUnit IsEqualto _paraUnit ) then {_paraUnit action ["openParachute", _paraUnit]};//Check if players chute is open, if not open it.
};


ParaLandSafe =
{
    private ["_unit"];
    _unit = player;
    _chuteheight = _this select 1;
	_actionid = _this select 2;
    [_unit,_chuteheight] spawn AddParachute;
    waitUntil { isTouchingGround _unit || (position _unit select 2) < 1 };
	
    player removeAction _actionid;
    sleep 1;
    _unit setUnitLoadout (_unit getVariable ["Saved_Loadout",[]]);// Reload Saved Loadout
};



    player setVariable ["Saved_Loadout",getUnitLoadout player];// Save Loadout
    removeBackpack player;


[player, 500, getPos player, "ATL"] call BIS_fnc_setHeight;
[player,_chuteheight, _actionid] spawn ParaLandSafe;

