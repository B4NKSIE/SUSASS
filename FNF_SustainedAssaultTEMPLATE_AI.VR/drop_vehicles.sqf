// some code taken from BIS_fnc_supplyDrop
params ["_veh", "_objectData"];

sleep selectRandom [0.5, 1, 2, 3, 4];

private ["_objectClass", "_objectCustomization"];
switch (typeName _objectData) do {
  case "ARRAY": { // if array, we've included customization data (for main assets airdrop)
    _objectClass = _objectData#0;
    _objectCustomization = _objectData#1;
  };
  case "STRING": {
    _objectClass = _objectData;
  };
};

_dropPos = position _veh;
_pos = [(_dropPos select 0), (_dropPos select 1), (_dropPos select 2) - 20];
private _crate = createVehicle [_objectClass, _pos, [], 0, "NONE"];
_crate setVelocity [(((velocity _veh) select 0) / 2),(((velocity _veh) select 1) / 2),((velocity _veh) select 2)-25];
_crate setDir (direction _veh);
//if (!isNil "_objectCustomization") then {
  //_crate call _objectCustomization;
//};

_cratePos = position _crate;

private _paraSide = switch ([_crate, true] call BIS_fnc_objectSide) do {
  case east: {"O"};
  case independent: {"I"};
  default {"B"}
};
private _paraName = format["%1_Parachute_02_F", _paraSide];

private _para = createVehicle [_paraName, _cratePos, [], 0, "NONE"];
_para setDir (direction _veh);
_para setVelocity [((velocity _crate) select 0),((velocity _crate) select 1) ,((velocity _crate) select 2) ];

_para setVectorUp;
_crate setVectorUp;
_crate attachTo [_para,[0,0,0]];


// ====================================================================
// VANILLA REWRITE 1: Monitoring Parachute Descent & Ground Detachment
// ====================================================================
[_crate, _para] spawn {
    params ["_crate", "_para"];
    
    // Step A: Wait until velocity meets threshold or parachute fails
    waitUntil {
        _para setVectorUp;
        _crate setVectorUp;
        ((((position _crate) select 2) < 5) || (isNil "_para"))
    };
    
    // Step B: Start monitoring for close-to-ground landing thresholds
    waitUntil {
        sleep 0.05; // Tight sleep loop to ensure it catches fast descents perfectly
        ((getPos _crate) select 2) < 2 ||
        ((velocity _crate) select 2) > -0.2 ||
        isNull _para ||
        (count (lineIntersectsWith [getPosASL _crate, (getPosASL _crate) vectorAdd [0, 0, -0.5], _crate, _para])) > 0 || 
        (getPosATL _crate select 2) < 0.5
    };
    
    // Execution Layer on Detachment
    _crate allowDamage false;
    _para disableCollisionWith _crate;
    _crate setVectorUp;
    detach _crate;
    
    _safePos = ((getPos _crate) select) findEmptyPosition [0, 50, "Land_Offices_01_V1_F"];
    if (count _safePos > 0) then {
        _safePos set [2, 0.6];
        _crate setPos _safePos;
    };

    // Replaces trailing CBA_fnc_waitAndExecute with simple native thread delay
    [_crate] spawn { 
        sleep 10; 
        (_this select 0) allowDamage true; 
    };
};


// ====================================================================
// VANILLA REWRITE 2: Ground Landing Detection & Weapon Loot Population
// ====================================================================
[_crate, _para] spawn {
    params ["_crate", "_para"];
    
    // Wait until completely on the deck
    waitUntil {
        (getPosATL _crate select 2) < 0.5
    };
    
    // Add smoke/flare/chemlights to aid in retrieval
    _sniper = ["srifle_GM6_F", "optic_SOS", "5Rnd_127x108_Mag", 3];
    _at = ["rhs_weap_maaws", "rhs_optic_maaws", "rhs_mag_maaws_HE", 1];
    _vss = ["rhs_weap_vss", "rhs_acc_pkas", "rhs_20rnd_9x39mm_SP6", 5];
    _shotgun = ["UK3CB_AA12", "optic_Yorris", "uk3cb_aa12_20rnd_12g_buckshot_magazine", 3];
    _stoner = ["LMG_Mk200_F", "optic_Yorris", "200Rnd_65x39_cased_Box", 2];
    _p90 = ["SMG_03C_black", "", "50Rnd_570x28_SMG_03", 3];
    _demo = ["", "", "SatchelCharge_Remote_Mag", 2];
    _apmine = ["", "", "APERSMine_Range_Mag", 2];
    _tripmine = ["", "", "APERSTripMine_Wire_Mag", 2];

    _weapon = selectRandom [_sniper, _at, _vss, _shotgun, _stoner, _p90, _demo, _apmine, _tripmine];
    _grenade = selectRandom ["ACE_M14", "rhssaf_mag_br_m75", "ACE_CTS9", "rhs_grenade_m1939l_mag", "rhs_grenade_m15_mag", "rhs_mag_mk3a2", "rhs_grenade_sthgr43_mag"];

    _gun = (_weapon select 0);
    _optic = (_weapon select 1);
    _ammo = (_weapon select 2);
    _ammocount = (_weapon select 3);

    _crate addWeaponWithAttachmentsCargoGlobal [[_gun, "", "", _optic, [_ammo, -1], [], ""], 1];
    _crate addMagazineCargoGlobal [_ammo, _ammocount];
    _crate addItemCargoGlobal ["SmokeShell", 2];
    _crate addItemCargoGlobal [_grenade, 2];

    (boundingBoxReal _crate) params ["_min", "_max", "_diameter"];
    private _midHeight = (_min#2 + _max#2) / 2;
    _crateCorners = [
      [_min#0, _min#1, _midHeight],
      [_min#0, _max#1, _midHeight],
      [_max#0, _min#1, _midHeight],
      [_max#0, _max#1, _midHeight]
    ];

    private _attachedAids = [];
    
    // Spawn tracking visual markers at container corners
    {
        _chemlight = "SmokeShellRed" createVehicle (_crate modelToWorld _x);
        _attachedAids pushBack _chemlight;
    } forEach _crateCorners;

    // Replaces CBA_fnc_waitAndExecute visual aid tracking garbage collector (300 seconds)
    [_attachedAids] spawn {
        sleep 300;
        {
            deleteVehicle _x;
        } forEach ((_this select 0) select {!isNull _x});
    };
};
