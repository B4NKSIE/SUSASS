
if !(fnf_gameMode == "sustainedAssault") exitWith {};

#define PARENTACTION (format["FNF_%1_TeleportOptions", _thisSideStr])
#define RALLYBASEOBJ (missionNamespace getVariable [_rallyBase, objNull])
#define MSPOBJ (missionNamespace getVariable [(_MSPprefix + str(_i)), nil])


	[
			spawnflag_1,
			"Capture Control Point",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"_this distance _target < 5",
			"(_caller distance _target < 5) && ([playerSide] call fnf_fnc_checkCanCaptureCP == true)",

			
     
			{ 

          switch (([playerSide] call fnf_fnc_checkCanCaptureCP)) do  
          {  
          case true: { 
         ["ControlPoint", ["", Format["Control Point 1 is being captured by %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
          "spawnmk_1" setMarkerColor "Default";
          "OPFSpawnFlag_1" setMarkerAlpha 0;"BLUSpawnFlag_1" setMarkerAlpha 0;
          "spawntext_1" setMarkerColor "Default";
          };  
          case false: {
              ["<t align='center'>Your side already has the maximum permitted Control Points.</t>", "error", 7] call fnf_ui_fnc_notify;
          };  
          };


      },
      {}, 
			{ 
	      ["ControlPoint", ["", Format["Control Point 1 has been captured by %1 for %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
          [group _caller , 5, false] call fnf_fnc_addSquadPoints;
          //titleText ["<t color='#00FF00' size='1'>Captured Control Point: +5"  + "</t><br/>", "PLAIN DOWN", -1, true, true];
          "cp1" remoteExec ["playSound", allPlayers];      
          switch (playerSide) do  
          {  
          case west: { "spawnmk_1" setMarkerColor "colorBLUFOR"; spawnflag_1 setFlagTexture "\A3\Data_F\Flags\flag_blue_CO.paa";
          "OPFSpawnFlag_1" setMarkerAlpha 0;"BLUSpawnFlag_1" setMarkerAlpha 0.7;
          "spawntext_1" setMarkerColor "colorBLUFOR";
          };  
          case east: { "spawnmk_1" setMarkerColor "colorOPFOR"; spawnflag_1 setFlagTexture "\A3\Data_F\Flags\flag_red_CO.paa"
          ; "OPFSpawnFlag_1" setMarkerAlpha 0.7;"BLUSpawnFlag_1" setMarkerAlpha 0;
          "spawntext_1" setMarkerColor "colorOPFOR";
          };  
          };
			},
			{},
			[],
			30,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd; 


 	[
			spawnflag_2,
			"Capture Control Point",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"_this distance _target < 5",
				"(_caller distance _target < 5) && ([playerSide] call fnf_fnc_checkCanCaptureCP == true)",
		


{ 

          switch (([playerSide] call fnf_fnc_checkCanCaptureCP)) do  
          {  
          case true: { 
          ["ControlPoint", ["", Format["Control Point 2 is being captured by %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
        "spawnmk_2" setMarkerColor "Default";
        "OPFSpawnFlag_2" setMarkerAlpha 0;"BLUSpawnFlag_2" setMarkerAlpha 0;
        "spawntext_2" setMarkerColor "Default";
          };  
          case false: {
              ["<t align='center'>Your side already has the maximum permitted Control Points.</t>", "error", 7] call fnf_ui_fnc_notify;
          };  
          };


      },
          

				{},
			{
	      ["ControlPoint", ["", Format["Control Point 2 has been captured by %1 for %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
        [group _caller , 5, false] call fnf_fnc_addSquadPoints;
        //titleText ["<t color='#00FF00' size='1'>Captured Control Point: +5"  + "</t><br/>", "PLAIN DOWN", -1, true, true];
          "cp2" remoteExec ["playSound", allPlayers];
          switch (playerSide) do  
          {  
          case west: { "spawnmk_2" setMarkerColor "colorBLUFOR"; spawnflag_2 setFlagTexture "\A3\Data_F\Flags\flag_blue_CO.paa";
          "OPFSpawnFlag_2" setMarkerAlpha 0;"BLUSpawnFlag_2" setMarkerAlpha 0.7;
          "spawntext_2" setMarkerColor "colorBLUFOR";
          };  
          case east: { "spawnmk_2" setMarkerColor "colorOPFOR"; spawnflag_2 setFlagTexture "\A3\Data_F\Flags\flag_red_CO.paa"
          ; "OPFSpawnFlag_2" setMarkerAlpha 0.7;"BLUSpawnFlag_2" setMarkerAlpha 0;
          "spawntext_2" setMarkerColor "colorOPFOR";
          };  
          };
			},
			{},
			[],
			30,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;    

[
			spawnflag_3,
			"Capture Control Point",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"_this distance _target < 5",
				"(_caller distance _target < 5) && ([playerSide] call fnf_fnc_checkCanCaptureCP == true)",

      {
         switch (([playerSide] call fnf_fnc_checkCanCaptureCP)) do  
          {  
          case true: { 
                 ["ControlPoint", ["", Format["Control Point 3 is being captured by %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
       "spawnmk_3" setMarkerColor "Default";
       "OPFSpawnFlag_3" setMarkerAlpha 0;"BLUSpawnFlag_3" setMarkerAlpha 0;
       "spawntext_3" setMarkerColor "Default";
          };  
          case false: {
              ["<t align='center'>Your side already has the maximum permitted Control Points.</t>", "error", 7] call fnf_ui_fnc_notify;
          }; 
          }; 
        },

						{},
			{
	      ["ControlPoint", ["", Format["Control Point 3 has been captured by %1 for %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
        [group _caller , 5, false] call fnf_fnc_addSquadPoints;
        //titleText ["<t color='#00FF00' size='1'>Captured Control Point: +5"  + "</t><br/>", "PLAIN DOWN", -1, true, true];
          "cp3" remoteExec ["playSound", allPlayers];
          switch (playerSide) do  
          {  
          case west: { "spawnmk_3" setMarkerColor "colorBLUFOR"; spawnflag_3 setFlagTexture "\A3\Data_F\Flags\flag_blue_CO.paa";
          "OPFSpawnFlag_3" setMarkerAlpha 0;"BLUSpawnFlag_3" setMarkerAlpha 0.7;
          "spawntext_3" setMarkerColor "colorBLUFOR";
          };  
          case east: { "spawnmk_3" setMarkerColor "colorOPFOR"; spawnflag_3 setFlagTexture "\A3\Data_F\Flags\flag_red_CO.paa"
          ; "OPFSpawnFlag_3" setMarkerAlpha 0.7;"BLUSpawnFlag_3" setMarkerAlpha 0;
          "spawntext_3" setMarkerColor "colorOPFOR";
          };  
          };
			},
			{},
			[],
			30,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;    


 [
			spawnflag_4,
			"Capture Control Point",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"_this distance _target < 5",
				"(_caller distance _target < 5) && ([playerSide] call fnf_fnc_checkCanCaptureCP == true)",
			
      {
        
         switch (([playerSide] call fnf_fnc_checkCanCaptureCP)) do  
          {  
          case true: { 
        ["ControlPoint", ["", Format["Control Point 4 is being captured by %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
       "spawnmk_4" setMarkerColor "Default";
       "OPFSpawnFlag_4" setMarkerAlpha 0;"BLUSpawnFlag_4" setMarkerAlpha 0;
       "spawntext_4" setMarkerColor "Default";
          };  
          case false: {
              ["<t align='center'>Your side already has the maximum permitted Control Points.</t>", "error", 7] call fnf_ui_fnc_notify;
          };  
          };  
          },

			{},
			{
	      ["ControlPoint", ["", Format["Control Point 4 has been captured by %1 for %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
        [group _caller , 5, false] call fnf_fnc_addSquadPoints;
        //titleText ["<t color='#00FF00' size='1'>Captured Control Point: +5"  + "</t><br/>", "PLAIN DOWN", -1, true, true];
          "cp4" remoteExec ["playSound", allPlayers];
          switch (playerSide) do  
          {  
          case west: { "spawnmk_4" setMarkerColor "colorBLUFOR"; spawnflag_4 setFlagTexture "\A3\Data_F\Flags\flag_blue_CO.paa";
          "OPFSpawnFlag_4" setMarkerAlpha 0;"BLUSpawnFlag_4" setMarkerAlpha 0.7;
          "spawntext_4" setMarkerColor "colorBLUFOR";
          };  
          case east: { "spawnmk_4" setMarkerColor "colorOPFOR"; spawnflag_4 setFlagTexture "\A3\Data_F\Flags\flag_red_CO.paa"
          ; "OPFSpawnFlag_4" setMarkerAlpha 0.7;"BLUSpawnFlag_4" setMarkerAlpha 0;
          "spawntext_4" setMarkerColor "colorOPFOR";
          };  
          };
			},
			{},
			[],
			30,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;       

[
			spawnflag_5,
			"Capture Comms Station",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"\a3\ui_f\data\igui\cfg\holdactions\holdaction_requestleadership_ca.paa",
			"_this distance _target < 5",
			"_caller distance _target < 5",
			{["ControlPoint", ["", Format["Comms Station is being captured by %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];},
			{},
			{
	      ["ControlPoint", ["", Format["Comms Station has been captured by %1 for %2%3", name _caller, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
        [group _caller , 5, false] call fnf_fnc_addSquadPoints;
       // titleText ["<t color='#00FF00' size='1'>Captured Control Point: +5"  + "</t><br/>", "PLAIN DOWN", -1, true, true];
         switch (playerSide) do  
          {  
          case west: {
          "spawnmk_5" setMarkerColor "colorBLUFOR";
          "spawntext_5" setMarkerColor "colorBLUFOR";
          };  
          case east: { 
          "spawnmk_5" setMarkerColor "colorOPFOR";
          "spawntext_5" setMarkerColor "colorOPFOR";
          };  
          };
			},
			{},
			[],
			10,
			0,
			false,
			false
		] call BIS_fnc_holdActionAdd;    

private _action = ["Capture Comms Station","Capture Comms Station","",{
["ControlPoint", ["", Format["Comms Station has been captured by %1 for %2%3", name player, playerSide call BIS_fnc_sideName, "!"]]] remoteExec ["BIS_fnc_showNotification"];
//"cp4" remoteExec ["playSound", allPlayers];  
switch (playerSide) do  
{  
case west: {
"spawnmk_5" setMarkerColor "colorBLUFOR";
"spawntext_5" setMarkerColor "colorBLUFOR";
};  
case east: { 
"spawnmk_5" setMarkerColor "colorOPFOR";
"spawntext_5" setMarkerColor "colorOPFOR";
};  
};

},{true},{},[],[-0.05,-0.35,-2],6] call ace_interact_menu_fnc_createAction;  
[spawnflag_5,0,[],_action] call ace_interact_menu_fnc_addActionToObject;

{
  private _thisSide = _x;
  private _thisSideStr = toLower(_thisSide call BIS_fnc_sideNameUnlocalized);
  private _thisSideStrLoc = _thisSide call BIS_fnc_sideName;
  private _rallyBase = format["rallybase_%1", _thisSideStr];
  private _MSPPrefix = format["%1_MSP_", _thisSideStr];

  if (isNull RALLYBASEOBJ) then {
    if (is3DENPreview) then {
      format["[PreviewOnly] rallybase_%1 not present. Safezone teleport disabled for %2", _thisSideStr, _thisSide call BIS_fnc_sideName] remoteExec ["systemChat", 0];
    };
    continue
  };
  if (isNull (missionNamespace getVariable [_MSPPrefix + "1", objNull])) then {
    if (is3DENPreview) then {
      format["[PreviewOnly] %1_MSP_1 not present. Safezone teleport disabled for %2", _thisSideStr, _thisSide call BIS_fnc_sideName] remoteExec ["systemChat", 0];
    };
    continue
  };
  if (playerSide != _thisSide) then {continue};

  
private _MSPPresent = [];
  for "_i" from 1 to 5 do {
    if (!isNil {MSPOBJ}) then {
      _MSPPresent pushBack MSPOBJ;
    };
  };

  // create parent ACE Action for teleport options
  private _action = [PARENTACTION,format["%1 Teleport Options", _thisSideStrLoc],"",{},{true},{},[],[-0.05,-0.35,-2],6] call ace_interact_menu_fnc_createAction;
  [RALLYBASEOBJ,0,[],_action] call ace_interact_menu_fnc_addActionToObject;


  { // add MSP options
    private _thisObj = _x;
    private _MSPNum = str(_x) select [(count str(_x)) - 1, 1];

    private _action = [
      
      format["%1_MSP_Teleport_%2", _thisSideStr, _MSPNum],
      
      switch (true) do
      {
        //case (_thisSideStr == "East" and parseNumber _MSPNum == 1): {format["Static Spawn Point %1", "North of Neri"];};
        //case (_thisSideStr == "East" and parseNumber _MSPNum == 2): {format["Static Spawn Point %1", "West of Neri"];};
        //case (parseNumber _MSPNum == 4): {format["Beach Spawn %1", "West of Neri"];};
        case (parseNumber _MSPNum == 5): {"Comms Station";};
        default {format["Control Point %1", _MSPNum];};
      },
      "",
      { // statement
        params ["_target", "_player", "_params"];
        _params params ["_thisSide", "_thisSideStr","_MSPNum"];
        private _MSPObj = missionNamespace getVariable [format["%1_MSP_%2", _thisSideStr, _MSPNum], objNull];
        if (!alive _MSPObj) exitWith {
          ["<t align='center'>This MSP is dead! Wait for it to respawn.</t>", "error", 7] call fnf_ui_fnc_notify;
        };
        if ((_thisSideStr == "west") and (getMarkerColor "spawnmk_1" != "colorBLUFOR") and (parseNumber _MSPNum == 1)) exitWith {
          ["<t align='center'>Control Point 1 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify;  
        };
        if ((_thisSideStr == "east") and (getMarkerColor "spawnmk_1" != "colorOPFOR") and (parseNumber _MSPNum == 1)) exitWith {
          ["<t align='center'>Control Point 1 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "west") and (getMarkerColor "spawnmk_2" != "colorBLUFOR") and (parseNumber _MSPNum == 2)) exitWith {
          ["<t align='center'>Control Point 2 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "east") and (getMarkerColor "spawnmk_2" != "colorOPFOR") and (parseNumber _MSPNum == 2)) exitWith {
          ["<t align='center'>Control Point 2 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "west") and (getMarkerColor "spawnmk_3" != "colorBLUFOR") and (parseNumber _MSPNum == 3)) exitWith {
          ["<t align='center'>Control Point 3 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "east") and (getMarkerColor "spawnmk_3" != "colorOPFOR") and (parseNumber _MSPNum == 3)) exitWith {
          ["<t align='center'>Control Point 3 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "west") and (getMarkerColor "spawnmk_4" != "colorBLUFOR") and (parseNumber _MSPNum == 4)) exitWith {
          ["<t align='center'>Control Point 4 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "east") and (getMarkerColor "spawnmk_4" != "colorOPFOR") and (parseNumber _MSPNum == 4)) exitWith {
          ["<t align='center'>Control Point 4 is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };

        if ((_thisSideStr == "west") and (getMarkerColor "spawnmk_5" != "colorBLUFOR") and (parseNumber _MSPNum == 5)) exitWith {
          ["<t align='center'>Comms Station is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
        if ((_thisSideStr == "east") and (getMarkerColor "spawnmk_5" != "colorOPFOR") and (parseNumber _MSPNum == 5)) exitWith {
          ["<t align='center'>Comms Station is not under your control!</t>", "error", 7] call fnf_ui_fnc_notify; 
        };
      
      _themarker = "spawnmk_9";
       switch (true) do
      {
        case (parseNumber _MSPNum == 1): {_themarker = "spawnmk_1";};
        case (parseNumber _MSPNum == 2): {_themarker = "spawnmk_2";};
        case (parseNumber _MSPNum == 3): {_themarker = "spawnmk_3";};
        case (parseNumber _MSPNum == 4): {_themarker = "spawnmk_4";};
        case (parseNumber _MSPNum == 5): {_themarker = "spawnmk_5";};
        default {_themarker = "spawnmk_1";};
      };
      
      _dist = 5;      
      _centre = [getMarkerPos _themarker, random _dist, random 360] call BIS_fnc_relPos;
      _pos = _centre findEmptyPosition [0, 50, typeOf _player];
      if (parseNumber _MSPNum == 5) then {
        _pos = getPosATL spawnflag_5;
        _pos = [(_pos select 0) + 1, (_pos select 1) +1, (_pos select 2) + 0.2];
        };
      _player setPosATL (_pos);

      
      //if (parseNumber _MSPNum == 5) then {execvm "paraspawn.sqf"};   
        
      },
      { // condition
        params ["_target", "_player", "_params"];
        _params params ["_thisSide", "_thisSideStr","_MSPNum"];
        private _MSPObj = missionNamespace getVariable [format["%1_MSP_%2", _thisSideStr, _MSPNum], objNull];
        !isNil "_MSPObj" &&
        side _player == _thisSide &&
        vehicle _player == _player &&
        !(missionNamespace getVariable ["fnf_safetyEnabled", true])
      },
      {},
      [_thisSide, _thisSideStr, _MSPNum]
    ] call ace_interact_menu_fnc_createAction;

    [
      RALLYBASEOBJ,
      0,
      [PARENTACTION],
      _action
    ] call ace_interact_menu_fnc_addActionToObject;
  } forEach _MSPPresent;

  // Aux markers
  // west_teleportAux_1
  // east_teleportAux_1
  // guer_teleportAux_1
  // civ_teleportAux_1
  private _auxMarkersPresent = [];
  for "_i" from 1 to 5 do {
    private _markStr = format["%1_teleportAux_%2", _thisSideStr, _i];
    if (markerColor _markStr != "") then {
      _auxMarkersPresent pushBack _markStr;
    };
  };


  { // add Aux marker options
    private _thisMark = _x;
    private _markNumber = str(_x) select [(count str(_x)) - 1, 1];

    private _action = [
      format["FNF_%1_auxTeleport_%2", _thisSideStr, _markNumber],
      format["Go to Aux Teleport %1", _markNumber],
      "",
      { // statement
        params ["_target", "_player", "_params"];
        _params params ["_eligibleSide", "_thisMark"];
        _pos = (markerPos _thisMark) findEmptyPosition [0, 20, typeOf _player];
        _player setPosATL _pos;
      },
      { // condition
        params ["_target", "_player", "_params"];
        _params params ["_eligibleSide", "_thisMark"];
        side _player == _eligibleSide && vehicle _player == _player && !(missionNamespace getVariable ["fnf_safetyEnabled", true])
      },
      {},
      [_thisSide, _thisMark]
    ] call ace_interact_menu_fnc_createAction;

    [
      RALLYBASEOBJ,
      0,
      [PARENTACTION],
      _action
    ] call ace_interact_menu_fnc_addActionToObject;
  } forEach _auxMarkersPresent;
} forEach [west, east, independent, civilian];


// this setFlagTexture "\A3\ui_f\data\map\markers\flags\USA_ca.paa";

// this setFlagTexture "\vn\objects_f_vietnam\markers\vn_mrk_usa_ca.paa";
// this setFlagTexture "\vn\objects_f_vietnam\markers\vn_mrk_pavn_ca.paa";
// this setFlagTexture "\vn\objects_f_vietnam\markers\vn_mrk_arvn_ca.paa";
// this setFlagTexture "\vn\objects_f_vietnam\markers\vn_mrk_vc_ca.paa";



/*
 * Author: esteldunedain
 * Creates an isolated ACE action
 * Note: This function is NOT global.
 *
 * Arguments:
 * 0: Action name <STRING>
 * 1: Name of the action shown in the menu <STRING>
 * 2: Icon file path or Array of icon file path and hex color ("" for default icon) <STRING|ARRAY>
 * 3: Statement <CODE>
 * 4: Condition <CODE>
 * 5: Insert children code <CODE> (Optional)
 * 6: Action parameters <ANY> (Optional)
 * 7: Position (Position array, Position code or Selection Name) <ARRAY>, <CODE> or <STRING> (Optional)
 * 8: Distance <NUMBER> (Optional)
 * 9: Other parameters [showDisabled,enableInside,canCollapse,runOnHover,doNotCheckLOS] <ARRAY> (Optional)
 * 10: Modifier function <CODE> (Optional)
 *
 * Return Value:
 * Action <ARRAY>
 *
 * Example:
 * ["VulcanPinch","Vulcan Pinch","",{_target setDamage 1;},{true},{},[parameters], [0,0,0], 100] call ace_interact_menu_fnc_createAction;
 *
 * Public: Yes
 */





/*
 * Author: esteldunedain
 * Insert an ACE action to an object, under a certain config path
 * Note: This function is NOT global.
 *
 * Arguments:
 * 0: Object the action should be assigned to <OBJECT>
 * 1: Type of action, 0 for actions, 1 for self-actions <NUMBER>
 * 2: Parent path of the new action <ARRAY>
 * 3: Action <ARRAY>
 *
 * Return Value:
 * The entry full path, which can be used to remove the entry, or add children entries <ARRAY>.
 *
 * Example:
 * [cursorTarget, 0, ["ACE_TapShoulderRight"],VulcanPinchAction] call ace_interact_menu_fnc_addActionToObject;
 *
 * Public: Yes
 */

