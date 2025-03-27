private _opforplayers = playersNumber east;
private _bluforplayers = playersNumber west;
private _totalplayers = (_opforplayers + _bluforplayers);
private _playerdiff = (_opforplayers - _bluforplayers);

private _unbalancedside = civilian;

if (_playerdiff > 1) then {_unbalancedside = east};
if (_playerdiff < -1) then {_unbalancedside = west};


If (playerside == _unbalancedside) then {

	If (local player) then {
	endMission "Unbalanced";
	};

};

call fnf_fnc_squadscoreboard;

nul = [fnf_sector_1] spawn {

while {true} do {
			if (player inArea fnf_sector_1) then {[group player, 1, true] call fnf_fnc_addSquadPoints;	
			
			};

			sleep 6;
			}; 
};


nul = [Sector1] spawn {_missionText = getMissionConfigValue ["onLoadName","Sustained Assault"]; 
titleText ["<img size='15' image='susasslogo.paa'/><br/><t color='#ffffff' size='3'>" + _missionText  + "</t><br/>", "BLACK IN", 8, false, true];


};

/*
while {true} do {
	//titleText ["<br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><t color='#ffffff' size='1'>Squad Score: " + str(fnf_squadscoreboard get str(group player)) + "</t><br/>", "PLAIN", -1, true, true];
	//"<br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><t color='#ffffff' size='1'>Squad Score: " + str(fnf_squadscoreboard get str(group player)) + "</t><br/>" call BIS_fnc_titleText;	
    _mysquad = str(group player) call fnf_fnc_returnSquadName;
	[["", 0, 0,0], [_mysquad + ": " + str(fnf_squadscoreboard get str(group player)) + " SP", 0, 0, 0], ["Leaders: " + (missionNamespace getvariable "fnf_winningsquad"), 0, 10, 0]] spawn BIS_fnc_EXP_camp_SITREP;
sleep 10;
}; */

