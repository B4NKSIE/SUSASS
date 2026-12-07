params ["_scene", "_name"];

 

if (_scene == "player1") then {
                                    cutText ["", "BLACK IN", 0.5];
									_pos = player1 getRelPos [1, 0];
									_height = (getPosATL player1 select 2);

										_c = "camera" camcreate [(_pos select 0)-0.2, (_pos select 1)-1, _height  + 1.5];
										_c cameraeffect ["external", "back"];   
										showcinemaborder true;
																		
										_dir = direction player1;

										 _missionText = _name;
										[_missionText] call fnf_fnc_displayName;									
																			
			
										_c camSetFov 0.7;
										_c camPrepareTarget  [(_pos select 0), (_pos select 1), _height  + 1];;
										_c camCommitPrepared 0; // needed for relative position
										waitUntil {camCommitted _c};



										_pos = player1 getRelPos [1, 0];
										_c camPreparePos [(_pos select 0)-0.2, (_pos select 1)-0.5, _height  + 1.5];
										_c camPrepareTarget player1;
										_c camSetFov 0.6;
										_c camCommitPrepared 1;
										waitUntil {camCommitted _c};

										_c camSetFov 0.3;
										_c camCommitPrepared 1;									
										
										waitUntil {camCommitted _c};


};

if (_scene == "player2") then {		
	 								cutText ["", "BLACK IN", 0.5];
								     _height = (getPosATL player2 select 2);
									_pos = winnergate getRelPos [-11, 18];

										_c = "camera" camcreate [(_pos select 0)-0.2, (_pos select 1)-1, _height  + 1.5];
										_c cameraeffect ["external", "back"];   
										showcinemaborder true;									
									
									_c camPrepareTarget player2;
									_c camSetFov 1;
									_c camPreparePos [(_pos select 0), (_pos select 1), _height  + 1.5];
									_c camCommitPrepared 0;
									waitUntil {camCommitted _c};
									
										_dir = direction player2;

										_missionText = _name;
										[_missionText] call fnf_fnc_displayName;

										_pos = winnergate getRelPos [-11, 0];	
										_c camPreparePos [(_pos select 0), (_pos select 1), _height  + 1.5];
										_c camSetFov 0.3;
										_c camCommitPrepared 3;
									
										waitUntil {camCommitted _c};


};

if (_scene == "player3") then {		
	
						_height = (getPosATL player3 select 2);
						_pos = winnergate getRelPos [-11, 356];

										_c = "camera" camcreate [(_pos select 0)-0.2, (_pos select 1)-1, _height  + 1.5];
										_c cameraeffect ["external", "back"];   
										showcinemaborder true;
	

						cutText ["", "BLACK IN", 0.5];

										_c camSetFov 0.7;
										_c camPreparePos [(_pos select 0), (_pos select 1)-1, _height  + 1.5];
										_c camPrepareTarget player3;
										_c camCommitPrepared 0; // needed for relative position
										waitUntil {camCommitted _c}; 

									
										_dir = direction player3;

										
   
										
										_missionText = _name;
										[_missionText] call fnf_fnc_displayName;

								
										_c camPreparePos [(_pos select 0), (_pos select 1)-0.5, _height  + 1.5];
										_c camSetFov 0.6;
										_c camCommitPrepared 3;
										waitUntil {camCommitted _c};	    


};

if (_scene == "player4") then {		
	
									_height = (getPosATL player4 select 2);
									_pos = winnergate getRelPos [-13, 14];

										_c = "camera" camcreate [(_pos select 0)-0.2, (_pos select 1)-1, _height  + 1.5];
										_c cameraeffect ["external", "back"];   
										showcinemaborder true;
									_c camPrepareTarget player4;
									_c camSetFov 0.2;
									_c camPreparePos [(_pos select 0)-1, (_pos select 1), _height  + 1.5];;
									_c camCommitPrepared 0;
									waitUntil {camCommitted _c};

										cutText ["", "BLACK IN", 0.5];

									
										_dir = direction player4;

										_missionText = _name;
										[_missionText] call fnf_fnc_displayName;


										_pos = getPos player4;
										_c camPrepareTarget [(_pos select 0), (_pos select 1), _height + 2];
										_c camSetFov 1;
										_c camCommitPrepared 3;
										waitUntil {camCommitted _c};

		
};

if (_scene == "player5") then {		
	
									_height = (getPosATL player5 select 2);
									_pos = winnergate getRelPos [-13, 350];

										_c = "camera" camcreate [(_pos select 0)-0.2, (_pos select 1)-1, _height  + 1.5];
										_c cameraeffect ["external", "back"];   
										showcinemaborder true;
										_c camSetFov 0.7;
										_c camPreparePos [(_pos select 0), (_pos select 1), _height  + 1.5];
										_c camPrepareTarget player5;
										_c camCommitPrepared 0; // needed for relative position
										waitUntil {camCommitted _c};  

										cutText ["", "BLACK IN", 0.5];
										
										_missionText = _name;
										[_missionText] call fnf_fnc_displayName;
									
										_dir = direction player5;


										_pos = player5 getRelPos [1, 0];
										_c camPreparePos [(_pos select 0)+1, (_pos select 1), _height  + 1.5];
										_c camSetFov 0.7;
										_c camCommitPrepared 3;
										waitUntil {camCommitted _c};
		
};

if (_scene == "player6") then {		
	
									_height = (getPosATL player6 select 2);
									_pos = winnergate getRelPos [-14, 6];

										_c = "camera" camcreate [(_pos select 0)-0.2, (_pos select 1)-1, _height  + 1.5];
										_c cameraeffect ["external", "back"];   
										showcinemaborder true;
										_c camSetFov 0.6;
										_c camPreparePos [(_pos select 0), (_pos select 1), _height  + 1.5];
										_c camPrepareTarget player6;
										_c camCommitPrepared 0; // needed for relative position
										waitUntil {camCommitted _c};   


										cutText ["", "BLACK IN", 0.5];

									
										_dir = direction player6;

										_missionText = _name;
										[_missionText] call fnf_fnc_displayName;

										_pos = player6 getRelPos [1, 0];
										_c camPreparePos [(_pos select 0), (_pos select 1), _height  + 1.5];
										_c camSetFov 0.9;
										_c camCommitPrepared 0;
										waitUntil {camCommitted _c};
		
};


if (_scene == "enemy") then {	
		
		_c = "camera" camcreate [0,0,0];
		_c cameraeffect ["external", "back"];   
		showcinemaborder true;
		cutText ["", "BLACK IN", 0.5];

		_pos = dead2 getRelPos [-4, 200];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2) + 1];
		_c camSetFov 0.7;
		_c camPrepareTarget dead2;
		_c camCommitPrepared 0;
        waitUntil {camCommitted _c}; 

		_pos = dead2 getRelPos [-3, 200];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2) + 1];
		_c camSetFov 0.7;
		_c camPrepareTarget dead2;
		_c camCommitPrepared 1.5;
        waitUntil {camCommitted _c}; 


		////
		cutText ["", "BLACK IN", 0.5];
		_pos = dead1 getRelPos [-3, 190];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2)+ 2];
		_c camSetFov 0.2;
		_pos = (getPosATL dead1);
		_c camPrepareTarget [(_pos select 0), (_pos select 1) , (_pos select 2) + 0.2];
		_c camCommitPrepared 0;
        waitUntil {camCommitted _c}; 

		_pos = dead1 getRelPos [-3, 190];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2) + 1];
		_c camSetFov 0.2;
		_pos = (getPosATL dead1);	
		_c camPrepareTarget [(_pos select 0), (_pos select 1) , (_pos select 2) + 0.4];
		_c camCommitPrepared 1.5;
        waitUntil {camCommitted _c}; 
        
        ////
        
		cutText ["", "BLACK IN", 0.5];
		_pos = dead1 getRelPos [-5, 190];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2)+ 1];
		_c camSetFov 0.6;
		_pos = (getPosATL dead3);
		_c camPrepareTarget [(_pos select 0), (_pos select 1) , (_pos select 2) + 0.2];
		_c camCommitPrepared 0;
        waitUntil {camCommitted _c}; 

		_pos = dead1 getRelPos [-7, 190];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2) + 1];
		_c camSetFov 0.7;
		_pos = (getPosATL dead3);	
		_c camPrepareTarget [(_pos select 0), (_pos select 1) , (_pos select 2) + 0.2];
		_c camCommitPrepared 2.5;
        waitUntil {camCommitted _c}; 
       


};		
 

if (_scene == "out") then {	
		////
	
		_c = "camera" camcreate [0,0,0];
		_c cameraEffect ["external", "back"];
        cutText ["", "BLACK IN", 0.5];
		_dir = getDir player1;   
	 	_pos = player1 getRelPos [-10, _dir];
		_c camPreparePos [(_pos select 0), (_pos select 1), (_pos select 2) + 1.6];
		_camfocus = getPosATL player1;
		_c camPrepareTarget  [(_camfocus select 0), (_camfocus select 1), (_camfocus select 2) + 1.6];
		_c camSetFov 0.4;
		_c camCommitPrepared 0;
        waitUntil {camCommitted _c};
	
		_pos = player1 getRelPos [-8, _dir];		
		_c camPreparePos [(_pos select 0), (_pos select 1) , (_pos select 2) + 0.7];
		_c camSetFov 0.3;
		_c camCommitPrepared 10;
        waitUntil {camCommitted _c}; 

		cutText ["", "BLACK OUT", 3];

		nul = [Sector1] spawn {_missionText = getMissionConfigValue ["onLoadName","Sustained Assault"]; 
		titleText ["<img size='15' image='susasslogo.paa'/><br/><t color='#ffffff' size='3'>" + _missionText  + "</t><br/>", "PLAIN", 5, true, true];};
};		