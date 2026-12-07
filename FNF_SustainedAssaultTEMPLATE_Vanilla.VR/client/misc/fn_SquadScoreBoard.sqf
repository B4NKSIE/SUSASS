

disableSerialization;


("SquadScoreRsc" call BIS_fnc_rscLayer) cutRsc ["SquadScoreStructText", "PLAIN"];

if (uiNameSpace getVariable "SquadScoreStructText" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};

fnf_SquadScoreboardUI_PFH = [] spawn { while {true} do { params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "SquadScoreStructText";
  _setText = _display displayCtrl 1004;
  _left = "";

  _squadname1 = missionNamespace getvariable "fnf_winningsquad";
   
  _squadscore1 = fnf_squadscoreboard get _squadname1;  
  _squadcolour1 = "#000000";
  _left = _squadname1 select [0,1];
      switch (_left) do {
        case "B": {
          _squadcolour1 = "#004d99";
        };
        case "O": {
          _squadcolour1 = "#7f0000";
        };
    
    };
  _squadname1 = _squadname1 call fnf_fnc_returnSquadName;
  If (_squadname1 == "None") Then {_squadname1 = ""};

  _squadname2 = missionNamespace getvariable "fnf_secondsquad"; 
  _squadscore2 = fnf_squadscoreboard get _squadname2;
  _squadcolour2 = "#000000";
  _left = _squadname2 select [0,1];
      switch (_left) do {
        case "B": {
          _squadcolour2 = "#004d99";
        };
        case "O": {
          _squadcolour2 = "#7f0000";
        };
    
    };
  _squadname2 = _squadname2 call fnf_fnc_returnSquadName;
  If (_squadname2 == "None") Then {_squadname2 = ""};

  _squadname3 = missionNamespace getvariable "fnf_thirdsquad"; 
  _squadscore3 = fnf_squadscoreboard get _squadname3;
  _squadcolour3 = "#000000";
  _left = _squadname3 select [0,1];
      switch (_left) do {
        case "B": {
          _squadcolour3 = "#004d99";
        };
        case "O": {
          _squadcolour3 = "#7f0000";
        };
    
    };
  _squadname3 = _squadname3 call fnf_fnc_returnSquadName;
  If (_squadname3 == "None") Then {_squadname3 = ""};

  _squadname4 = missionNamespace getvariable "fnf_fourthsquad"; 
  _squadscore4 = fnf_squadscoreboard get _squadname4;
  _squadcolour4 = "#000000";
  _left = _squadname4 select [0,1];
      switch (_left) do {
        case "B": {
          _squadcolour4 = "#004d99";
        };
        case "O": {
          _squadcolour4 = "#7f0000";
        };
    
    };
  _squadname4 = _squadname4 call fnf_fnc_returnSquadName;
  If (_squadname4 == "None") Then {_squadname4 = ""};


  if (visibleMap) then {    
    _setText ctrlSetStructuredText parseText (""); 
    _setText ctrlSetBackgroundColor [0,0,0,0];    
  } else 
  {
  _line1 = format ["<t size='1.8' valign='middle' align='left'>Squad Leaderboard<br/></t><t size='1.7' <t color='%3' valign='middle' align='left'>%1</t><t color='%3' valign='middle' align='right'>%2</t><br/>", _squadname1,  str(_squadscore1), _squadcolour1];
  _line2 = format ["<t size='1.7' <t color='%3' valign='middle' align='left'>%1</t><t color='%3' valign='middle' align='right'>%2</t><br/>", _squadname2,  str(_squadscore2), _squadcolour2];
  _line3 = format ["<t size='1.7' <t color='%3' valign='middle' align='left'>%1</t><t color='%3' valign='middle' align='right'>%2</t><br/>", _squadname3,  str(_squadscore3), _squadcolour3];
  _line4 = format ["<t size='1.7' <t color='%3' valign='middle' align='left'>%1</t><t color='%3' valign='middle' align='right'>%2</t><br/>", _squadname4,  str(_squadscore4), _squadcolour4];

  _setText ctrlSetStructuredText parseText (_line1 + _line2 + _line3 + _line4); 
  _setText ctrlSetBackgroundColor[0,0,0,0.2];

  }
  ; sleep 0.1; }; };

("SquadRsc" call BIS_fnc_rscLayer) cutRsc ["SquadCountStructText", "PLAIN"];

if (uiNameSpace getVariable "SquadCountStructText" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};

fnf_SquadScoreUI_PFH = [] spawn { while {true} do { params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "SquadCountStructText";
  _setText = _display displayCtrl 1004;


_squadname = str(group player); 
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

 if (visibleMap) then {    
    _setText ctrlSetStructuredText parseText (""); 
    _setText ctrlSetBackgroundColor [0,0,0,0];    
  } else {
_line1 = format ["<t size='1.9' valign='middle' align='left'>%1</t><t size='1.9' valign='middle' align='right'>%2</t>", _squadname, str(_squadscore)];

_setText ctrlSetStructuredText parseText (_line1);
_setText ctrlSetBackgroundColor _squadcolour}; sleep 0.1; }; };


("SAlogoRsc" call BIS_fnc_rscLayer) cutRsc ["SALogoStructText", "PLAIN"];

if (uiNameSpace getVariable "SALogoStructText" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};

fnf_SALogoUI_PFH = [] spawn { 
    while {true} do { 
        params ["_handle"];

        //Update text in the displays to match the points markers
        _display = uiNameSpace getVariable "SALogoStructText";
        _setText = _display displayCtrl 1004;

        if (visibleMap) then {    
            _setText ctrlSetStructuredText parseText (""); 
            _setText ctrlSetBackgroundColor;    
        } else {
            _line1 = "<img size='9.5' image='susasslogo.paa'/>";
            _setText ctrlSetStructuredText parseText (_line1);
        }; 

        sleep 1; 
    }; 
};


//-----------------------------------------------
("fnf_SAGUI_CP1_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_CP1_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_CP1_structtext" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};

fnf_SAGUI_CP1_PFH = [] spawn { 
    while {true} do { 
  params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "fnf_SAGUI_CP1_structtext";
  _setText = _display displayCtrl 1004;


_line1 = "<img size='2.5' image='sagui_cp1_neu.paa'/>";
If ((getMarkerColor "spawntext_1") == "colorOPFOR") then {_line1 = "<img size='2.5' image='sagui_cp1_opf.paa'/>"};
If ((getMarkerColor "spawntext_1") == "colorBLUFOR") then {_line1 = "<img size='2.5' image='sagui_cp1_blu.paa'/>"};

_setText ctrlSetStructuredText parseText (_line1);
sleep 1; 
    }; 
};

//-----------------------------------------------
("fnf_SAGUI_CP2_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_CP2_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_CP2_structtext" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};



fnf_SAGUI_CP2_PFH = [] spawn { 
    while {true} do { 
  params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "fnf_SAGUI_CP2_structtext";
  _setText = _display displayCtrl 1004;


_line1 = "<img size='2.5' image='sagui_cp2_neu.paa'/>";
If ((getMarkerColor "spawntext_2") == "colorOPFOR") then {_line1 = "<img size='2.5' image='sagui_cp2_opf.paa'/>"};
If ((getMarkerColor "spawntext_2") == "colorBLUFOR") then {_line1 = "<img size='2.5' image='sagui_cp2_blu.paa'/>"};

_setText ctrlSetStructuredText parseText (_line1);

sleep 1; 
    }; 
};

//-----------------------------------------------
("fnf_SAGUI_CP3_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_CP3_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_CP3_structtext" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};


fnf_SAGUI_CP3_PFH = [] spawn { 
    while {true} do { 
  params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "fnf_SAGUI_CP3_structtext";
  _setText = _display displayCtrl 1004;


_line1 = "<img size='2.5' image='sagui_cp3_neu.paa'/>";
If ((getMarkerColor "spawntext_3") == "colorOPFOR") then {_line1 = "<img size='2.5' image='sagui_cp3_opf.paa'/>"};
If ((getMarkerColor "spawntext_3") == "colorBLUFOR") then {_line1 = "<img size='2.5' image='sagui_cp3_blu.paa'/>"};

_setText ctrlSetStructuredText parseText (_line1);

sleep 1; 
    }; 
};

//-----------------------------------------------
("fnf_SAGUI_CP4_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_CP4_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_CP4_structtext" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};


fnf_SAGUI_CP4_PFH [] spawn { 
    while {true} do {
  params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "fnf_SAGUI_CP4_structtext";
  _setText = _display displayCtrl 1004;


_line1 = "<img size='2.5' image='sagui_cp4_neu.paa'/>";
If ((getMarkerColor "spawntext_4") == "colorOPFOR") then {_line1 = "<img size='2.5' image='sagui_cp4_opf.paa'/>"};
If ((getMarkerColor "spawntext_4") == "colorBLUFOR") then {_line1 = "<img size='2.5' image='sagui_cp4_blu.paa'/>"};

_setText ctrlSetStructuredText parseText (_line1);

sleep 1; 
    }; 
};

//-----------------------------------------------
("fnf_SAGUI_CST_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_CST_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_CST_structtext" isEqualTo displayNull) exitWith {hint "Scoreboard display not defined in description.ext"};


fnf_SAGUI_CST_PFH = [] spawn { 
    while {true} do {
  params ["_handle"];

  //Update text in the displays to match the points markers
  _display = uiNameSpace getVariable "fnf_SAGUI_CST_structtext";
  _setText = _display displayCtrl 1004;


_line1 = "<img size='2.5' image='sagui_cst_neu.paa'/>";
If ((getMarkerColor "spawntext_5") == "colorOPFOR") then {_line1 = "<img size='2.5' image='sagui_cst_opf.paa'/>"};
If ((getMarkerColor "spawntext_5") == "colorBLUFOR") then {_line1 = "<img size='2.5' image='sagui_cst_blu.paa'/>"};

_setText ctrlSetStructuredText parseText (_line1);

sleep 1; 
    }; 
};


//-----------------------------------------------
			// ==========================================
// LOOP 1: POWERPLAY ACTIVE DISPLAY
// ==========================================
("fnf_SAGUI_PPL_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_PPL_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_PPL_structtext" isEqualTo displayNull) exitWith {
    hint "Scoreboard display not defined in description.ext";
};

fnf_SAGUI_PPL_PFH = [] spawn {
    disableSerialization; // Mandatory for vanilla UI thread execution
    
    while {true} do {
        _display = uiNameSpace getVariable "fnf_SAGUI_PPL_structtext";
        if (isNull _display) exitWith {}; // Safety exit if display closes
        
        _setText = _display displayCtrl 1004;
        _side = missionNamespace getVariable ["fnf_attackingSide", sideEmpty];
        _squadcolour = [0, 0, 0, 0.6];

        switch (_side) do {
            case WEST: { _squadcolour = [0, 0.3, 0.6, 0.6]; };
            case EAST: { _squadcolour = [0.5, 0, 0, 0.6]; };    
        };

        _line1 = "<t size='3' valign='middle' align='center'>Powerplay Active</t>";
      
        if (missionNamespace getVariable ["fnf_powerplayActive", false]) then {
            _setText ctrlSetStructuredText parseText _line1;
            _setText ctrlSetBackgroundColor _squadcolour;
        } else {
            _setText ctrlSetStructuredText parseText "";
            _setText ctrlSetBackgroundColor;
        };

        sleep 0.1; // Handled smoothly on a 0.1-second tick rate
    };
};


// ==========================================
// LOOP 2: POWERPLAY COUNTDOWN DISPLAY
// ==========================================
("fnf_SAGUI_PPLCD_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_PPLCD_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_PPLCD_structtext" isEqualTo displayNull) exitWith {
    hint "Scoreboard display not defined in description.ext";
};

fnf_SAGUI_PPLCD_PFH = [] spawn {
    disableSerialization;
    
    while {true} do {
        _display = uiNameSpace getVariable "fnf_SAGUI_PPLCD_structtext";
        if (isNull _display) exitWith {};
        
        _setText = _display displayCtrl 1004;
        _setText ctrlSetBackgroundColor;

        _side = missionNamespace getVariable ["fnf_attackingSide", sideEmpty];
        _squadcolour = [0, 0, 0, 0.6];

        switch (_side) do {
            case WEST: { _squadcolour = [0, 0.3, 0.6, 0.6]; };
            case EAST: { _squadcolour = [0.5, 0, 0, 0.6]; };    
        };
      
        _thetext = missionNamespace getVariable ["fnf_powerplayCountdown", ""]; 
        _line1 = format["<t size='1' valign='bottom' align='left'>Powerplay</t><br/><t size='2' valign='bottom' align='left'>%1</t>", _thetext];
      
        if (missionNamespace getVariable ["fnf_powerplayActive", false]) then {
            _setText ctrlSetStructuredText parseText _line1;
        } else {
            _setText ctrlSetStructuredText parseText "";
        };

        sleep 0.1;
    };
};


// ==========================================
// LOOP 3: TERMINAL COUNTDOWN DISPLAY
// ==========================================
("fnf_SAGUI_PPLCD2_Rsc" call BIS_fnc_rscLayer) cutRsc ["fnf_SAGUI_PPLCD2_structtext", "PLAIN"];

if (uiNameSpace getVariable "fnf_SAGUI_PPLCD2_structtext" isEqualTo displayNull) exitWith {
    hint "Scoreboard display not defined in description.ext";
};

// FIXED: Variable name updated to unique 'fnf_SAGUI_PPLCD2_PFH' so it doesn't overwrite Loop 2
fnf_SAGUI_PPLCD2_PFH = [] spawn { 
    disableSerialization;
    
    while {true} do {
        _display = uiNameSpace getVariable "fnf_SAGUI_PPLCD2_structtext";
        if (isNull _display) exitWith {};
        
        _setText = _display displayCtrl 1004;
        _setText ctrlSetBackgroundColor;

        _side = missionNamespace getVariable ["fnf_attackingSide", sideEmpty];
        _squadcolour = [0, 0, 0, 0.6];

        switch (_side) do {
            case WEST: { _squadcolour = [0, 0.3, 0.6, 0.6]; };
            case EAST: { _squadcolour = [0.5, 0, 0, 0.6]; };    
        };
      
        _thetext = missionNamespace getVariable ["fnf_terminalCountdown", ""]; 
        _line1 = format["<t size='1' valign='bottom' align='left'> Terminal</t><br/><t size='2' valign='bottom' align='left'>%1</t>", _thetext];
      
        if (missionNamespace getVariable ["fnf_powerplayActive", false]) then {
            _setText ctrlSetStructuredText parseText _line1;
        } else {
            _setText ctrlSetStructuredText parseText "";
        };

        sleep 1.0; // Changed from 0.1 to 1.0 second loop since it matched CBA's original ', 1]' setting
    };
};     



