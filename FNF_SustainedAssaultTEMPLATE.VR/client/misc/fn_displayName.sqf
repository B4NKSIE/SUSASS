params ["_name"];

uname = _name;

("SquadName" call BIS_fnc_rscLayer) cutRsc ["SquadNameStructText", "PLAIN"];

if (uiNameSpace getVariable "SquadNameStructText" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};



fnf_SquadNameUI_PFH = [{
   params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "SquadNameStructText";
  _setText = _display displayCtrl 1004;



_line1 = format ["<t size='6' shadow='2' valign='middle' align='center'>%1</t>", uname];
_setText ctrlSetStructuredText parseText (_line1);

}, 1] call CBA_fnc_addPerFrameHandler;
