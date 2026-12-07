_term = param [0];
_attackers = param [1];
_defenders = param [2];

fnf_attackingSide = _attackers;
fnf_defendingSide = _defenders;



switch (_term) do {
    case term1: {
      //Terminal 1 actions
	
		fnf_term1Hacking = false;

		//Start
		[
			term1,
			"Start Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_attackingSide) && !fnf_term1Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Configuring Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term1, true] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Started"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;

		//Stop
		[
			term1,
			"Stop Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_defendingSide) && fnf_term1Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Stopping Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term1, false] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Stopped"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;
		};

    case term2: {
		//Terminal 2 actions

		fnf_term2Hacking = false;

		//Start
		[
			term2,
			"Start Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_attackingSide) && !fnf_term2Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Configuring Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term2, true] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Started"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;

		//Stop
		[
			term2,
			"Stop Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_defendingSide) && fnf_term2Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Stopping Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term2, false] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Stopped"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;

    };
    case term3: {
      //Terminal 3 actions

		fnf_term3Hacking = false;

		//Start
		[
			term3,
			"Start Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_attackingSide) && !fnf_term3Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Configuring Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term3, true] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Started"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;

		//Stop
		[
			term3,
			"Stop Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_defendingSide) && fnf_term3Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Stopping Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term3, false] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Stopped"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;
		};

	case term4: {
//Terminal 3 actions

		fnf_term4Hacking = false;

		//Start
		[
			term4,
			"Start Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_attackingSide) && !fnf_term4Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Configuring Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term4, true] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Started"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;

		//Stop
		[
			term4,
			"Stop Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_defendingSide) && fnf_term4Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Stopping Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term4, false] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Stopped"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;
    };
	case term5: {
//Terminal 3 actions

		fnf_term5Hacking = false;

		//Start
		[
			term5,
			"Start Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_attackingSide) && !fnf_term5Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Configuring Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term5, true] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Started"] call BIS_fnc_showSubtitle;
			[group _caller, 15, false] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;

		//Stop
		[
			term5,
			"Stop Hack",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
			"(_this distance _target < 3) && (playerSide == fnf_defendingSide) && fnf_term5Hacking",
			"_caller distance _target < 3",
			{["Terminal", "Stopping Hack"] call BIS_fnc_showSubtitle},
			{},
			{
			[term5, false] remoteExec ["fnf_serverTerminalAction", 2, false];
			["Terminal", "Hack Stopped"] call BIS_fnc_showSubtitle;
			[group _caller, 15] call fnf_fnc_addSquadPoints;
			},
			{["Terminal", ""] call BIS_fnc_showSubtitle},
			[],
			0,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;
    };
  };






