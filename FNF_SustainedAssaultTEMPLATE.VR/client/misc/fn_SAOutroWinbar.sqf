playmusic "saoutro";		  

			("SquadWin" call BIS_fnc_rscLayer) cutRsc ["SquadWinStructText", "PLAIN"];

			if (uiNameSpace getVariable "SquadWinStructText" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};

			fnf_SquadWinUI_PFH = [{
			params ["_handle"];

			_display = uiNameSpace getVariable "SquadWinStructText";
			_setText = _display displayCtrl 1004;


			_squadname = missionNamespace getvariable "fnf_winningsquad"; 

			_squadscore = fnf_squadscoreboard get _squadname;
			_squadname = _squadname call fnf_fnc_returnSquadName;
			_squadcolour = [0,0,0,0.6];

			_left = _squadname select [0,1];
				switch (_left) do {
					case "B": {
					_squadcolour = [0,0.3,0.6,0.6];
					};
					case "O": {
					_squadcolour = [0.5,0,0,0.6];
					};    
			};

			_line1 = format ["<t size='3' valign='middle' align='center'>%1 wins!</t>", _squadname];

			_setText ctrlSetStructuredText parseText (_line1);
			_setText ctrlSetBackgroundColor _squadcolour;

			}, 1] call CBA_fnc_addPerFrameHandler;
