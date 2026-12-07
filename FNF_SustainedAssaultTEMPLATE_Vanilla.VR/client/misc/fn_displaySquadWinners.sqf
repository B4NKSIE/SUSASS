

disableSerialization;

finalcuttime = 10;

missionNamespace setvariable ["fnf_powerplayActive", false, true]; 

_squadname = missionNamespace getvariable "fnf_winningsquad"; 

if (_squadname == "None") exitWith {};

_iter = 1;

winnergate setDir 0;
winnergate hideObjectGlobal  false;
body1 hideObjectGlobal false;
body2 hideObjectGlobal  false;
para1 hideObjectGlobal  false;
amb1 hideObjectGlobal false;
dead1 hideObjectGlobal  false;
dead2 hideObjectGlobal  false;
dead3 hideObjectGlobal  false; 


		player1 = objNull;
		player2 = objNull;
		player3 = objNull;
		player4 = objNull;
		player5 = objNull;
		player6 = objNull;
     

		{   
			_thisgroup = str(group _x);
            If (_thisgroup == _squadname) exitWith {
				If (side _x == west) then {missionNamespace setvariable ["fnf_winningsquadside", "opfor", true];};
				If (side _x == east) then {missionNamespace setvariable ["fnf_winningsquadside", "blufor", true];};
			};	
		} forEach allUnits;

        _sidelabel = missionNamespace getVariable "fnf_winningsquadside";
		mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");
			
		
			PLAYERLOADOUTVAR = "RI";		  
			#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
			private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
			private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;
			private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;		    

			//dead1 addheadgear selectRandom _cfgHeadgear;		  
		    dead1 forceAddUniform selectRandom _cfgUniform;
			dead1 addvest selectRandom _cfgVest;
		    

			dead2 addheadgear selectRandom _cfgHeadgear;		  
		    dead2 forceAddUniform selectRandom _cfgUniform;
			dead2 addvest selectRandom _cfgVest;
		    

            dead3 addheadgear selectRandom _cfgHeadgear;		  
		    dead3 forceAddUniform selectRandom _cfgUniform;
			dead3 addvest selectRandom _cfgVest;
		    

			
			[dead1, "Acts_CivilShocked_1"] remoteExec ["switchMove", 0];	
			[dead2, "Acts_CivilInjuredHead_1"] remoteExec ["switchMove", 0];
			[dead3, "Acts_CivilInjuredChest_1"] remoteExec ["switchMove", 0];
			[para1, "Acts_TreatingWounded03"] remoteExec ["switchMove", 0];			

            _avatars = [];
			_names = [];

				{   

					_thisgroup = str(group _x);
					
					If (_thisgroup == _squadname) then {
									_startdir = round getdir winnergate;
									_oppdir = _startdir;
									finalcuttime = finalcuttime -1;
									

									if (_startdir ==0) then {_oppdir = 180};
									if (_startdir ==180) then {_oppdir = 0};
									if (_startdir >180) then {_oppdir = _startdir - 200 + 20};
									if (_startdir <180) then {_oppdir = _startdir + 200 - 20};

									_pos = winnergate getRelPos [-10, 2]; 
									_height = (getPosATL winnergate select 2); 


									switch (_iter) do {
									case 1: {
										
									//_x setPosATL [(_pos select 0), (_pos select 1), _height];

									"B_survivor_F" createUnit [
										_pos,
										creategroup west,
										"player1 = this; 
										this disableai ""all""",
										0.6,
										"corporal"
									];

																

									if ((alive _x) && (isplayer _x))  then {
									player1 addWeapon primaryWeapon _x;
									player1 selectWeapon primaryWeapon player1; 
									player1 forceAddUniform uniform _x;
									player1 addvest vest _x;
									player1 setface face _x;		  
									player1 addheadgear headgear _x;
									} else 
									{    
										private "_sideLabel";
										switch (side _x) do {
										case east: {_sideLabel = "opfor"; player1 addWeapon "rhs_weap_ak103";};
										case west: {_sideLabel = "blufor"; player1 addWeapon "UK3CB_M16A3";};
										case independent: {_sideLabel = "indfor"};
										};
										player1 selectWeapon primaryWeapon player1; 
										mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");

										PLAYERLOADOUTVAR = "SL";		  
										#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
										private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
										private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;
										private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;		    

										player1 addheadgear selectRandom _cfgHeadgear;		  
										player1 forceAddUniform selectRandom _cfgUniform;
										player1 addvest selectRandom _cfgVest;
										player1 setface face _x;		  
											
									};
									

									removegoggles player1;


									player1 disableAI "ALL";
									player1 setDir _oppdir;
                                    _avatars pushback player1;
									_names pushback name _x;


									};
									case 2: {


									_pos = player1 getRelPos [0.5, 90]; 
									"B_survivor_F" createUnit [
										_pos,
										creategroup west,
										"player2 = this; 
										this disableai ""all""",
										0.6,
										"corporal"
									];
									
																

									if ((alive _x) && (isplayer _x)) then {
									player2 addWeapon primaryWeapon _x;
									player2 selectWeapon primaryWeapon player2; 
									player2 forceAddUniform uniform _x;
									player2 setface face _x;	
									player2 addvest vest _x;	  
									player2 addheadgear headgear _x;
									} else 
									{    
										private "_sideLabel";
										switch (side _x) do {
										case east: {_sideLabel = "opfor"; player2 addWeapon "rhs_weap_ak103";};
										case west: {_sideLabel = "blufor"; player2 addWeapon "UK3CB_M16A3";};
										case independent: {_sideLabel = "indfor"};
										};
										player2 selectWeapon primaryWeapon player2; 
										mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");

										PLAYERLOADOUTVAR = "RI";		  
										#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
										private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
										private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;
										private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;
										

										player2 addheadgear selectRandom _cfgHeadgear;		  
										player2 forceAddUniform selectRandom _cfgUniform;
										player2 addvest selectRandom _cfgVest;
										player2 setface face _x;		  
											
									};


									removegoggles player2;
									player2 disableAI "ALL";
									player2 setDir _oppdir;
                                    _avatars pushback player2;
									_names pushback name _x;
									
									//[player2, "Acts_Dance_01"] remoteExec ["switchMove", 0];	
									
									//["player2", name _x] remoteExec ["fnf_fnc_SAOutroCam"];
									//sleep 3;

										//cutText ["", "WHITE OUT", 0.1];

									
									};


									case 3: {

									_pos = player1 getRelPos [0.5, 270]; 
									"B_survivor_F" createUnit [
										_pos,
										creategroup west,
										"player3 = this; 
										this disableai ""all""",
										0.6,
										"corporal"
									];
								
					

									if ((alive _x) && (isplayer _x)) then {
									player3 addWeapon primaryWeapon _x;
									player3 selectWeapon primaryWeapon player3; 
									player3 forceAddUniform uniform _x;
									player3 addvest vest _x;
									player3 setface face _x;		  
									player3 addheadgear headgear _x;
									} else 
									{    
										private "_sideLabel";
										switch (side _x) do {
										case east: {_sideLabel = "opfor"; player3 addWeapon "rhs_weap_ak103";};
										case west: {_sideLabel = "blufor"; player3 addWeapon "UK3CB_M16A3";};
										case independent: {_sideLabel = "indfor"};
										};
										player3 selectWeapon primaryWeapon player3; 
										mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");

										PLAYERLOADOUTVAR = "RI";		  
										#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
										private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
										private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;
										private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;
										

										player3 addheadgear selectRandom _cfgHeadgear;
										player3 forceAddUniform selectRandom _cfgUniform;
										player3 addvest selectRandom _cfgVest;
										player3 setface face _x;		  
											
									};
									removegoggles player3;
									player3 disableAI "ALL";
									player3 setDir _oppdir;	
									_avatars pushback player3;
									_names pushback name _x;								
									//[player3, "Acts_RU_Briefing_Move"] remoteExec ["switchMove", 0];
									

                                    //["player3", name _x] remoteExec ["fnf_fnc_SAOutroCam"];
									//sleep 3;
									//player3 switchmove "";


									};
									case 4: {

									_pos = player1 getRelPos [1, 90];  
									
									"B_survivor_F" createUnit [
										_pos,
										creategroup west,
										"player4 = this; 
										this disableai ""all""",
										0.6,
										"corporal"
										];
										
									
									

									if ((alive _x) && (isplayer _x)) then {
									player4 addWeapon primaryWeapon _x;
									player4 selectWeapon primaryWeapon player4; 
									player4 forceAddUniform uniform _x;
									player4 addvest vest _x;
									player4 setface face _x;		  
									player4 addheadgear headgear _x;
									} else 
									{    
										private "_sideLabel";
										switch (side _x) do {
										case east: {_sideLabel = "opfor"; player4 addWeapon "rhs_weap_ak103";};
										case west: {_sideLabel = "blufor"; player4 addWeapon "UK3CB_M16A3";};
										case independent: {_sideLabel = "indfor"};
										};
										player4 selectWeapon primaryWeapon player4; 
										mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");

										PLAYERLOADOUTVAR = "RI";		  
										#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
										private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
										private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;	
										private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;	    

										player4 addheadgear selectRandom _cfgHeadgear;		  
										player4 forceAddUniform selectRandom _cfgUniform;
										player4 addvest selectRandom _cfgVest;
										player4 setface face _x;		  
											
									};
									removegoggles player4;
									player4 disableAI "ALL";
									player4 setDir _oppdir;
									_avatars pushback player4;
									_names pushback name _x;	
									//[player4, "Acts_Pointing_Up"] remoteExec ["switchMove", 0];
									
									



									 //["player4", name _x] remoteExec ["fnf_fnc_SAOutroCam"];
									//sleep 3;

									

									};
									
									case 5: {
										_pos = player1  getRelPos [0.5, 270]; 
									

									"B_survivor_F" createUnit [
										_pos,
										creategroup west,
										"player5 = this; 
										this disableai ""all""",
										0.6,
										"corporal"
									];
									
									
									if ((alive _x) && (isplayer _x)) then {
									player5 addWeapon primaryWeapon _x;
									player5 selectWeapon primaryWeapon player5; 
									player5 forceAddUniform uniform _x;
									player5 addvest vest _x;
									player5 setface face _x;		  
									player5 addheadgear headgear _x;
									} else 
									{    
										private "_sideLabel";
										switch (side _x) do {
										case east: {_sideLabel = "opfor"; player5 addWeapon "rhs_weap_ak103";};
										case west: {_sideLabel = "blufor"; player5 addWeapon "UK3CB_M16A3";};
										case independent: {_sideLabel = "indfor"};
										};
										player5 selectWeapon primaryWeapon player5; 
										mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");

										PLAYERLOADOUTVAR = "RI";		  
										#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
										private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
										private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;	
										private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;	    

										player5 addheadgear selectRandom _cfgHeadgear;		  
										player5 forceAddUniform selectRandom _cfgUniform;
										player5 addvest selectRandom _cfgVest;
										player5 setface face _x;		  
											
									};
									removegoggles player5;
									player5 disableAI "ALL";
									player5 setDir _oppdir;
									_avatars pushback player5;
									_names pushback name _x;	

									//[player5, "Acts_trailer_nodCommander"] remoteExec ["switchMove", 0];

									//["player5", name _x] remoteExec ["fnf_fnc_SAOutroCam"];
									//sleep 3;


									};

									case 6: {
									_pos = player4  getRelPos [0.5, 270];
									
									"B_survivor_F" createUnit [
										_pos,
										creategroup west,
										"player6 = this; 
										this disableai ""all""",
										0.6,
										"corporal"
									];


									if ((alive _x) && (isplayer _x)) then {
									player6 addWeapon primaryWeapon _x;
									player6 selectWeapon primaryWeapon player6; 
									player6 forceAddUniform uniform _x;
									player6 addvest vest _x;
									player6 setface face _x;		  
									player6 addheadgear headgear _x;
									} else 
									{    
										private "_sideLabel";
										switch (side _x) do {
										case east: {_sideLabel = "opfor"; player6 addWeapon "rhs_weap_ak103";};
										case west: {_sideLabel = "blufor"; player6 addWeapon "UK3CB_M16A3";};
										case independent: {_sideLabel = "indfor"};
										};
										player6 selectWeapon primaryWeapon player6; 
										mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");

										PLAYERLOADOUTVAR = "RI";		  
										#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
										private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
										private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;	
										private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;	    

										player6 addheadgear selectRandom _cfgHeadgear;		  
										player6 forceAddUniform selectRandom _cfgUniform;
										player6 addvest selectRandom _cfgVest;
										player6 setface face _x;		  
											
									};
									removegoggles player6;
									player6 disableAI "ALL";
									player6 setDir _oppdir;
									_avatars pushback player6;	
									_names pushback name _x;
						
									//[player6, "Acts_Dance_02"] remoteExec ["switchMove", 0];


									//["player6", name _x] remoteExec ["fnf_fnc_SAOutroCam"];
									//sleep 3;

									};
                                };
								
										
									_iter = _iter + 1;
						
						};

	    } forEach allUnits;


		sleep 1;

		[dead1, "Acts_CivilShocked_1"] remoteExec ["switchMove", 0];	
		[dead2, "Acts_CivilInjuredHead_1"] remoteExec ["switchMove", 0];
		[dead3, "Acts_CivilInjuredChest_1"] remoteExec ["switchMove", 0];
		[para1, "Acts_TreatingWounded03"] remoteExec ["switchMove", 0];	
            
		remoteExec ["fnf_fnc_SAOutroWinBar"];

		if (player1 != objNull) then {player1 hideObjectGlobal true;};
		if (player2 != objNull) then {player2 hideObjectGlobal true;};
		if (player3 != objNull) then {player3 hideObjectGlobal true;};
		if (player4 != objNull) then {player4 hideObjectGlobal true;};
		if (player5 != objNull) then {player5 hideObjectGlobal true;}; 
		if (player6 != objNull) then {player6 hideObjectGlobal true;}; 

       
		
		{

			_movetouse = "Acts_SupportTeam_Right_FromKneelLoop";
			_camtouse = "player1";

			switch (_foreachindex) do {
			 case 0: {_camtouse = "player1";
			
			        
			 		_movetouse = "Acts_SupportTeam_Right_FromKneelLoop";
					player1 hideObjectGlobal false;


			 		 };
			 case 1: {
						_camtouse = "player2";
						_movetouse = "Acts_Dance_01";
			 		 };
			 case 2: {
						_camtouse = "player3";
						_movetouse = "Acts_RU_Briefing_Move";
			 		 };
			 case 3: {
						_camtouse = "player4";
						_movetouse = "Acts_Pointing_Up";
			 		 };
			 case 4: {
						_camtouse = "player5";
						_movetouse = "HubBriefing_scratch";
			 		 };
			 case 5: {
						_camtouse = "player6";
						_movetouse = "Acts_Dance_02";
			 		 };

			};
			
					
            [_x, _movetouse] remoteExec ["switchMove", 0];	

			[_camtouse, _names select _foreachindex] remoteExec ["fnf_fnc_SAOutroCam"];
			sleep 0.1;
			switch (_foreachindex) do {
			 case 1: {						
						
						player2 hideObjectGlobal false;
						player1 hideObjectGlobal true;
			 		 };
			 case 2: {						
						
						player3 hideObjectGlobal false;
						player1 hideObjectGlobal true;
						player2 hideObjectGlobal true;

			 		 };
			 case 3: {						
						
						player4 hideObjectGlobal false;
						player1 hideObjectGlobal true;
						player2 hideObjectGlobal true;
						player3 hideObjectGlobal true;
			 		 };
			 case 4: {						
						
						player5 hideObjectGlobal false;
						player1 hideObjectGlobal true;
						player2 hideObjectGlobal true;
						player3 hideObjectGlobal true;
						player4 hideObjectGlobal true;
			 		 };
			 case 5: {						
						
						player6 hideObjectGlobal false;
						player1 hideObjectGlobal true;
						player2 hideObjectGlobal true;
						player3 hideObjectGlobal true;
						player4 hideObjectGlobal true;
						player5 hideObjectGlobal true;
			 		 };					 
			};
			sleep 2.9;

		} forEach _avatars;
 
        _pos = player1 getRelPos [-2, (getDir player1)]; 
        player1 setPosATL _pos;    


		if (player1 != objNull) then {player1 hideObjectGlobal false;};
		if (player2 != objNull) then {player2 hideObjectGlobal false;};
		if (player3 != objNull) then {player3 hideObjectGlobal false;};
		if (player4 != objNull) then {player4 hideObjectGlobal false;};
		if (player5 != objNull) then {player5 hideObjectGlobal false;}; 
		if (player6 != objNull) then {player5 hideObjectGlobal false;};      
		
		if (player1 != objNull) then {player1 switchmove ""};
	    if (player2 != objNull) then {player2 switchmove ""};
		if (player3 != objNull) then {player3 switchmove ""};
		if (player4 != objNull) then {player4 switchmove ""};
		if (player5 != objNull) then {player5 switchmove ""};
		if (player6 != objNull) then {player6 switchmove ""};

		if (player1 != objNull) then {_pos = player1 getRelPos [-1, (getDir player1)]; player1 setPosATL _pos;};
	    if (player2 != objNull) then {_pos = player1 getRelPos [0.8, 90]; player2 setPosATL _pos;};
		if (player3 != objNull) then {_pos = player1 getRelPos [0.8, 270]; player3 setPosATL _pos;};
		if (player4 != objNull) then {_pos = player1 getRelPos [1.2, 90]; player4 setPosATL _pos;};
		if (player5 != objNull) then {_pos = player1 getRelPos [1, 270]; player5 setPosATL _pos;};
		if (player6 != objNull) then {_pos = player1 getRelPos [1.5, 90]; player6 setPosATL _pos;};
		if (player1 != objNull) then {_pos = player1 getRelPos [-1, (getDir player1)]; player1 setPosATL _pos;};


        
		["enemy", "nothing"] remoteExec ["fnf_fnc_SAOutroCam"];


		nul = [fnf_sector_1] spawn {
		sleep 5;	
		if (player1 != objNull) then {[player1, "c4coming2cDf_genericstani2"] remoteExec ["switchMove", 0];};
	    if (player2 != objNull) then {[player2, "AidlPercMstpSlowWrflDnon_G01_combat"] remoteExec ["switchMove", 0]};
		if (player3 != objNull) then {[player3, "c4coming2cDf_genericstani1"] remoteExec ["switchMove", 0]};
		if (player4 != objNull) then {[player4, "c4coming2cDf_genericstani4"] remoteExec ["switchMove", 0]};
		if (player5 != objNull) then {[player5, "Acts_SupportTeam_Left_FromKneelLoop"] remoteExec ["switchMove", 0]};
		if (player6 != objNull) then {[player6, "Acts_SupportTeam_Right_FromKneelLoop"] remoteExec ["switchMove", 0]};
		};

        
		sleep 5.5;
		["out", "nothing"] remoteExec ["fnf_fnc_SAOutroCam"];
          
		//_c cameraEffect ["terminate", "back"];
		//camDestroy _c;

		true;

