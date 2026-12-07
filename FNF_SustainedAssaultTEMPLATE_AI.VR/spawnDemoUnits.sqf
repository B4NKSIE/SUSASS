_addUniform = {
  _Who = _this select 0;
  _Side = _this select 1;
  _LOADOUTROLE = _this select 2;


		if (!hasInterface) exitWith {};

		if (playerSide isEqualTo civilian) exitWith {
		fnf_selector_optics = [];
		fnf_selector_weapons = [];
		fnf_selector_explosives = [];
		fnf_selector_grenades = [];
		missionNamespace setVariable ["fnf_loadoutAssigned",true];
		  [
            "[%1] Player %2 loaded as civilian, loadout scripts cancelled",
            [time, "HH:MM:SS"] call BIS_fnc_secondsToString,
            name _Who
        ] call BIS_fnc_logFormatServer;
		};

		_Who disableAI "ALL";

		{_Who unlinkItem _x} forEach (assignedItems _Who);
		{
		_Who unassignItem _x;
		_Who removeItem _x;
		} forEach [
		"NVGoggles",
		"NVGoggles_OPFOR",
		"NVGoggles_INDEP"
		];
		removeAllItems _Who;
		removeAllWeapons _Who;
		removeUniform _Who;
		removeVest _Who;
		removeBackpack _Who;
		removeHeadgear _Who;
		removeGoggles _Who;

		if (!isNil {(_Who getVariable "fnfLoadout")}) then {
		diag_log text format["[FNF] (loadout) INFO: Player role is %1.", (_Who getVariable "fnfLoadout")];
		};
		if (isNil {_LOADOUTROLE}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Invalid role assignment. Please notify staff and select another slot.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Slot has no role assigned."];
			[] spawn {
			sleep 10;
			endMission "END1";
			};
		}] call CBA_fnc_waitUntilAndExecute;
		};

		#define PLAYERLOADOUTVAR _LOADOUTROLE

		private "_sideLabel";

		_sideLabel = _Side;

		mySideUniformSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Uniform");
		mySideGearSelection = missionNamespace getVariable ("fnf_" + _sideLabel + "Gear");


		// if MATA and the configured MAT for player's squad is not reloadable, assign Rifleman (RI) kit instead.
		if (PLAYERLOADOUTVAR in ["MAT1","MATA1","MAT2","MATA2"]) then {
		[PLAYERLOADOUTVAR] call fnf_loadout_fnc_setMAT;
		if (
			!fnf_loadout_mediumantitank_isReloadable &&
			PLAYERLOADOUTVAR in ["MATA1","MATA2"]
		) then {
			PLAYERLOADOUTVAR = "RI";
			player setVariable ["fnfLoadout", "RI"];
		};
		};


		if (PLAYERLOADOUTVAR == "SHQAUX") exitWith {
		[player, PLAYERLOADOUTVAR] call fnf_loadout_fnc_handleSHQAUX;
		};



		#define LOADOUTROLE(_str) (PLAYERLOADOUTVAR isEqualTo _str)
		#define CFGUNIFORM missionConfigFile >> "CfgFNFLoadouts" >> "UNIFORMS" >> mySideUniformSelection >> PLAYERLOADOUTVAR
		#define CFGGEAR missionConfigFile >> "CfgFNFLoadouts" >> "GEAR" >> mySideGearSelection >> PLAYERLOADOUTVAR
		#define CFGCOMMON missionConfigFile >> "CfgFNFLoadouts" >> "common"
		#define CFGOPTICS missionConfigFile >> "CfgFNFLoadouts" >> "optics"

		private _cfgUniform = (CFGUNIFORM >> "uniform") call BIS_fnc_getCfgDataArray;
		private _cfgVest = (CFGUNIFORM >> "vest") call BIS_fnc_getCfgDataArray;
		private _cfgHeadgear = (CFGUNIFORM >> "headgear") call BIS_fnc_getCfgDataArray;
		private _cfgBackpack = (CFGUNIFORM >> "backpack") call BIS_fnc_getCfgDataArray;
		private _cfgBackpackItems = (CFGGEAR >> "backpackItems") call BIS_fnc_getCfgDataArray;
		private _cfgLaunchers = (CFGGEAR >> "launchers") call BIS_fnc_getCfgDataArray;
		private _cfgSidearms = (CFGGEAR >> "sidearms") call BIS_fnc_getCfgDataArray;
		private _cfgMagazines = (CFGGEAR >> "magazines") call BIS_fnc_getCfgDataArray;
		private _cfgItems = (CFGGEAR >> "items") call BIS_fnc_getCfgDataArray;
		private _cfgLinkedItems = (CFGGEAR >> "linkedItems") call BIS_fnc_getCfgDataArray;
		private _cfgWeaponChoices = (CFGGEAR >> "weaponChoices") call BIS_fnc_getCfgDataArray;
		private _cfgAttachments = (CFGGEAR >> "attachments") call BIS_fnc_getCfgDataArray;
		private _cfgExplosiveChoices = (CFGGEAR >> "explosiveChoices") call BIS_fnc_getCfgDataArray;
		private _cfgGrenadeChoices = (CFGGEAR >> "grenadeChoices") call BIS_fnc_getCfgDataArray;
		// Side key - 0 = no, 1 = side, 2 = global
		private _cfgGiveSideKey = (CFGGEAR >> "giveSideKey") call BIS_fnc_getCfgData;
		private _cfgGiveSRRadio = (CFGGEAR >> "giveSRRadio") call BIS_fnc_getCfgDataBool;
		private _cfgGiveLRRadio = (CFGGEAR >> "giveLRRadio") call BIS_fnc_getCfgDataBool;
		// private _cfgHandgunAttachments = getArray (_cfgPath >> "handgunAttachments");

		_pairs = [
		["uniform", _cfgUniform],
		["vest", _cfgVest],
		["headgear", _cfgHeadgear],
		["backpack", _cfgBackpack],
		["backpackItems", _cfgBackpackItems],
		["launchers", _cfgLaunchers],
		["sidearms", _cfgSidearms],
		["magazines", _cfgMagazines],
		["items", _cfgItems],
		["linkedItems", _cfgLinkedItems],
		["weaponChoices", _cfgWeaponChoices],
		["attachments", _cfgAttachments],
		["explosiveChoices", _cfgExplosiveChoices],
		["grenadeChoices", _cfgGrenadeChoices],
		["giveSideKey", _cfgGiveSideKey],
		["giveSRRadio", _cfgGiveSRRadio],
		["giveLRRadio", _cfgGiveLRRadio]
		];
		_cfgLoaded = [_pairs, []] call CBA_fnc_hashCreate;
		fnf_loadout = [_cfgLoaded, false] call CBA_fnc_deserializeNamespace;

		// Wearable
		fnf_loadout_uniform = if (_cfgUniform isEqualTo []) then { "" } else { selectRandom _cfgUniform };
		fnf_loadout_vest = if (_cfgVest isEqualTo []) then { "" } else { selectRandom _cfgVest };
		fnf_loadout_backpack = if (_cfgBackpack isEqualTo []) then { "" } else { selectRandom _cfgBackpack };
		fnf_loadout_headgear = if (_cfgHeadgear isEqualTo []) then { "" } else { selectRandom _cfgHeadgear };


		if (mySideUniformSelection == "RHS_UNI_GEN_BANKROBBERS_2020") then [
		{_Who addGoggles selectRandom ["G_Balaclava_blk","UK3CB_G_Balaclava_DES","G_Balaclava_oli","UK3CB_G_Balaclava_Win"]; },
		
		{}];

		if (mySideUniformSelection == "RHS_UNI_GEN_SPECIALFORCES_BLK_2020") then [
  		{_Who addGoggles "G_Balaclava_blk"; },
  
  		{}];
        
		if (mySideUniformSelection == "RHS_UNI_GEN_CARTEL_2020") then [
  		{_Who addGoggles selectRandom ["","G_Aviator"]; },
  
  		{}];

		if (mySideUniformSelection == "RHS_UNI_GEN_STATEPOLICE_2020") then [
  		{_Who addGoggles selectRandom ["","G_Aviator"]; },
  
  		{}];

		if (mySideUniformSelection == "RHS_UNI_GEN_RANCHERS_2020") then [
		{_Who  addGoggles selectRandom ["UK3CB_G_Gloves_Black_Shemagh_White", "UK3CB_G_Neck_Shemag_Oli", "G_Aviator"]; },
		
		{}];

		if (mySideUniformSelection == "RHS_UNI_GEN_PREPPERS_2020") then [
		{_Who  addGoggles selectRandom ["rhs_balaclava","", "G_Balaclava_combat", "G_Balaclava_oli", "rhs_googles_yellow"]; },
		
		{}];

		if (mySideUniformSelection == "RHS_UNI_GEN_CLEANUP_2020") then [
			{_Who addGoggles selectRandom ["UK3CB_G_Balaclava2_DES"]; },
			
			{}];

			if (mySideUniformSelection == "RHS_UNI_GEN_CRAZIES_2020") then [
			{_Who addGoggles selectRandom ["G_Balaclava_Halloween_01", "G_Balaclava_Flames1", "G_Balaclava_Scarecrow_01", "G_Balaclava_Skull1", "G_Bandanna_beast", "G_Bandanna_CandySkull", "rhsusf_oakley_goggles_clr", "rhssaf_veil_Green"]; },
			
			{}];


		if (isNil {
		[
			_Who,
			fnf_loadout_uniform,
			fnf_loadout_vest,
			fnf_loadout_backpack,
			fnf_loadout_headgear
		] call fnf_loadout_fnc_addUniform
		}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process uniform settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process uniform settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};


		if (isNil {
		[
			_Who,
			_cfgMagazines,
			_cfgItems,
			_cfgBackpackItems,
			_cfgLinkedItems
		] call fnf_loadout_fnc_giveGear
		}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process gear settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process gear settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};


		if (isNil {[_Who, _cfgWeaponChoices] call fnf_loadout_fnc_givePrimaryWeapon}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process primary weapon settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process primary weapon settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, _cfgWeaponChoices, 0] call fnf_loadout_fnc_prepWeaponsSelector}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process weapon selector settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process weapon selector settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, _cfgSidearms] call fnf_loadout_fnc_giveSidearmWeapon}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process sidearm weapon settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process sidearm weapon settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, _cfgSidearms, 1] call fnf_loadout_fnc_prepWeaponsSelector}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process weapon selector settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process weapon selector settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, getNumber(CFGGEAR >> "giveSilencer")] call fnf_loadout_fnc_giveSilencer}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process silencer settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process silencer settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, fnf_addNVG, getText(CFGCOMMON >> "NVG")] call fnf_loadout_fnc_giveNVG}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process NVG settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process NVG settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};


		if (isNil {[_Who, PLAYERLOADOUTVAR] call fnf_loadout_fnc_giveAT}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process AT settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process AT settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};


		if (isNil {[_Who, PLAYERLOADOUTVAR, CFGOPTICS] call fnf_loadout_fnc_prepOpticsSelector}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process optics settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process optics settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};


		if (isNil {[_Who, _cfgExplosiveChoices] call fnf_loadout_fnc_giveCECharges}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process CE explosives settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process CE explosives settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, _cfgGrenadeChoices] call fnf_loadout_fnc_giveCEGrenades}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process CE grenade settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process CE grenade settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		if (isNil {[_Who, PLAYERLOADOUTVAR] call fnf_loadout_fnc_setAttributes}) exitWith {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process ACE attribute settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process ACE attribute settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		// get this before loading, so Diary displays /all/ of them
		_playerMagazines = magazines player;


		if (isNil {[_Who, PLAYERLOADOUTVAR] call fnf_loadout_fnc_loadWeapons}) then {
		[{time > 2}, {
			// ["<t align='center'>Error:<br/>Failed to auto-load weapons.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to auto-load weapons."];
		}] call CBA_fnc_waitUntilAndExecute;
		};

		// set rank from fnf_loadout_roles (for Nametags)
		[PLAYERLOADOUTVAR] call fnf_loadout_fnc_setRank;

		// for Vietnam, customize faces based on uniform set

		_possibleCategories = [
		"WhiteHead",
		"CamoHead",
		"LivonianHead",
		"GreekHead",
		"AsianHead",
		"AfricanHead",
		"TanoanHead",
		"PersianHead",
		"RussianHead"
		];

		fnf_faces_categories = createHashMap;
		{
		private _categoryName = _x;
		private _faces = [];
		private _searchString = format[
			"configName _x find '%1' > -1 && configName _x find 'sick' == -1",
			_categoryName
		];

		if (mySideUniformSelection find "VN_" > -1) then {
			_searchString = format["%1 && configName _x find 'vn' == 0", _searchString];
		};

		_faces = _searchString configClasses (configFile >> "CfgFaces" >> "Man_A3") apply {
			[configName _x, getText (_x >> "displayName")]
		};

		(fnf_faces_categories getOrDefault [_categoryName, [], true]) pushBack _faces;
		} forEach _possibleCategories;

		fnf_faces_categories = fnf_faces_categories toArray false;
		// fnf_faces_categories = [fnf_faces_categories, []] call CBA_fnc_hashCreate;
		// text ([fnf_faces_categories] call CBA_fnc_encodeJson);


		private "_primaryCategory";


		switch (true) do {
				case (mySideUniformSelection find "_MEC_" > -1);
				case (mySideUniformSelection find "_TRIBAL_" > -1);
				case (mySideUniformSelection find "_TURKISH_" > -1);
				case (mySideUniformSelection find "_IRANIAN_" > -1);
				case (mySideUniformSelection find "_AFGH_" > -1);
				case (mySideUniformSelection find "_IRAQI_INSURGENTS_" > -1);
				case (mySideUniformSelection find "_CIVILIANDESERT_" > -1);
				case (mySideUniformSelection find "_IRAQI_" > -1): {_primaryCategory = "PersianHead"};


				case (mySideUniformSelection find "_GER_" > -1);
				case (mySideUniformSelection find "_DE_" > -1);
				case (mySideUniformSelection find "_FRANCE_" > -1);
				case (mySideUniformSelection find "_FR_" > -1);
				case (mySideUniformSelection find "_BE_" > -1);
				case (mySideUniformSelection find "_AUSTRIA_" > -1);
				case (mySideUniformSelection find "_SWISS_" > -1);
				case (mySideUniformSelection find "_RHODESIA_" > -1);
				case (mySideUniformSelection find "_AUSTRALIA" > -1);
				case (mySideUniformSelection find "_ANZAC" > -1);
				case (mySideUniformSelection find "_UK_" > -1);
				case (mySideUniformSelection find "_CANADIAN_" > -1);
				case (mySideUniformSelection find "_US_" > -1): {_primaryCategory = "WhiteHead"};


				case (mySideUniformSelection find "_GREEKFORCES_" > -1);
				case (mySideUniformSelection find "_NL_" > -1);
				case (mySideUniformSelection find "_CROATIAN_" > -1);
				case (mySideUniformSelection find "_CZECHFORCES_" > -1);
				case (mySideUniformSelection find "_SERBIANFORCES_" > -1);
				case (mySideUniformSelection find "_YUGOSLAVIA_" > -1);
				case (mySideUniformSelection find "_ID_INSURGENTS_" > -1);
				case (mySideUniformSelection find "_BALKANLEAGUE_" > -1);
				case (mySideUniformSelection find "_AAF_" > -1);
				case (mySideUniformSelection find "_UKRAINIAN_" > -1): {_primaryCategory = "LivonianHead"};
                
				case (mySideUniformSelection find "_JUNGLEMILITIA_" > -1);
				case (mySideUniformSelection find "_CIVILIANSUMMER_" > -1);
				case (mySideUniformSelection find "_AFRICAN_" > -1): {_primaryCategory = "AfricanHead"};

				case (mySideUniformSelection find "_RU_" > -1);
				case (mySideUniformSelection find "_PL_" > -1): {_primaryCategory = "RussianHead"};

				case (mySideUniformSelection find "_VIETNAMESE_" > -1);
				case (mySideUniformSelection find "_TAIWAN_" > -1);
				case (mySideUniformSelection find "_CHINA_" > -1);
				case (mySideUniformSelection find "_PATHETLAO" > -1);
				case (mySideUniformSelection find "_RLA" > -1);
				case (mySideUniformSelection find "_ROK" > -1);
				case (mySideUniformSelection find "_NAVSOG_" > -1): {_primaryCategory = "AsianHead"};

				case (mySideUniformSelection find "_PAVN_" > -1);
				case (mySideUniformSelection find "_NLF_" > -1);
				case (mySideUniformSelection find "_SVA_" > -1): {_primaryCategory = "vietnamese"};

				default {_primaryCategory = "WhiteHead"};
		};

		_primaryCats = fnf_faces_categories select {_x#0 find _primaryCategory > -1} apply {_x#1#0} select 0;
		_otherCats = fnf_faces_categories select {_x#0 find _primaryCategory == -1} apply {_x#1#0} apply {selectRandom(_x)};


		private _myFace = [selectRandom _primaryCats, selectRandom(_otherCats)] selectRandomWeighted [0.8, 0.15];
		_myFace params ["_faceCfgName", "_faceDisplayName"];
		diag_log text format["[FNF] (loadout) INFO: Assigned face ""%1""", _faceDisplayName];
		[_who, _faceCfgName] remoteExec ["setFace", 0, _who];



		// reset selector init
		[(typeOf _Who), 1, ["ACE_SelfActions","Gear_Selector"]] call ace_interact_menu_fnc_removeActionFromClass;
		call fnf_selector_fnc_init;


		if (uniform _Who != "") then {
		_Who setVariable ["fnf_lastLoadout", PLAYERLOADOUTVAR];
		[true] call fnf_briefing_fnc_parseGear;
		missionNamespace setVariable ["fnf_loadoutAssigned",true];

		[
			"[%1] Loadout assigned",
			[(cba_missionTime),"HH:MM:SS"] call BIS_fnc_secondsToString,
			name _Who
		] call BIS_fnc_logFormatServer;
		} else {
		[{time > 2}, {
			["<t align='center'>Error:<br/>Failed to process uniform settings.</t>", "error", 20] call fnf_ui_fnc_notify;
			diag_log text format["[FNF] (loadout) ERROR: Failed to process uniform settings."];
		}] call CBA_fnc_waitUntilAndExecute;
		};



};


// ********************************************************************************************************************************



_side2 = "indfor";
_side1 = "indfor";
_startdir = round getdir player;
player setdir _startdir;
_oppdir = _startdir;

if (isNil "man_1") then {} else {deletevehicle man_1};
if (isNil "man_2") then {} else {deletevehicle man_2};
if (isNil "man_3") then {} else {deletevehicle man_3};
if (isNil "man_4") then {} else {deletevehicle man_4};
if (isNil "man_5") then {} else {deletevehicle man_5};
if (isNil "man_6") then {} else {deletevehicle man_6};

if (isNil "banner1") then {} else {deletevehicle banner1};
if (isNil "banner2") then {} else {deletevehicle banner2};
if (isNil "bannercentre") then {} else {deletevehicle bannercentre};
if (isNil "grasscutter") then {} else {deletevehicle grasscutter};


if (_startdir ==0) then {_oppdir = 180};
if (_startdir ==180) then {_oppdir = 0};
if (_startdir >180) then {_oppdir = _startdir - 200 + 20};
if (_startdir <180) then {_oppdir = _startdir + 200 - 20};


  switch (fnf_attackingSide) do {
    case west: {_side2 = "blufor";};
    case east: {_side2 = "opfor";};
    case independent: {_side2 = "indfor";};
  };

  switch (fnf_defendingSide) do {
    case west: {_side1 = "blufor";};
    case east: {_side1 = "opfor";};
    case independent: {_side1 = "indfor";};
  };

_position = player getRelPos [5, 340];

banner1 = "UserTexture10m_f" createVehicle _position;
  switch (fnf_attackingSide) do {
    case west: {banner1 setObjectTexture [0, "\A3\Data_F\Flags\flag_blue_CO.paa"];};
    case east: {banner1 setObjectTexture [0, "\A3\Data_F\Flags\flag_red_CO.paa"];};
    case independent: {banner1 setObjectTexture [0, "\A3\Data_F\Flags\flag_green_CO.paa"];};
  };

//banner1 setObjectScale 0.5;
banner1 setPosATL (player modelToWorld [-5,10,2]);

//banner1 setPosATL position banner1; 

_position = player getRelPos [5, 0];
bannercentre = "Banner_01_f" createVehicle _position;
bannercentre setPosATL (player modelToWorld [0,3,0.2]);
//[bannercentre, 0.8, "ATL"] call BIS_fnc_setHeight;
bannercentre hideObjectGlobal true;

grasscutter = "land_cluttercutter_Large_f" createVehicle position bannercentre;


_position = player getRelPos [5, 20];

banner2 = "UserTexture10m_f" createVehicle _position;
  switch (fnf_defendingSide) do {
    case west: {banner2 setObjectTexture [0, "\A3\Data_F\Flags\flag_blue_CO.paa"];};
    case east: {banner2 setObjectTexture [0, "\A3\Data_F\Flags\flag_red_CO.paa"];};
    case independent: {banner2 setObjectTexture [0, "\A3\Data_F\Flags\flag_green_CO.paa"];};
  };
//
//banner2 setObjectScale 0.5;
banner2 setPosATL (player modelToWorld [5,10,2]);
//banner2 setPosATL position banner2;


banner1 setdir _startdir;
banner2 setdir _startdir;
bannercentre setdir _oppdir;

// ********************************************************************************************************************************

_position = banner1 getRelPos [-2, 0];

"B_RangeMaster_F" createUnit [
	_position,
	group player,
	"man_1 = this; 
  this disableai ""all""",
	0.6,
	"corporal"
];

_azimuth = man_1 getDir bannercentre;
man_1 setPosATL (player modelToWorld [-1.2,5.5,0]);
man_1 setDir _azimuth;
[man_1, _Side2, "PL"] call _addUniform;



"B_RangeMaster_F" createUnit [
	man_1 getRelPos [-2, 0],
	group player,
	"man_2 = this; 
  this disableai ""all""",
	0.6,
	"corporal"
];

_azimuth = man_2 getDir banner2;
man_2 setPosATL (player modelToWorld [-0.9,7,0]);
man_2 setDir _azimuth;
[man_2, _Side2, "RI"] call _addUniform;


"B_RangeMaster_F" createUnit [
	man_1 getRelPos [-3, 90],
	group player,
	"man_3 = this; 
  this disableai ""all""",
	0.6,
	"corporal"
];

_azimuth = man_2 getDir banner1;
man_3 setPosATL (player modelToWorld [-3.2,8,0]);
man_3 setDir _azimuth;
[man_3, _Side2, "MG"] call _addUniform;


// ********************************************************************************************************************************

_position = banner1 getRelPos [2, 0];

"B_RangeMaster_F" createUnit [
	_position,
	group player,
	"man_4 = this; 
  this disableai ""all""",
	0.6,
	"corporal"
];


man_4 setPosATL (player modelToWorld [1.2,5.5,0]);
man_4 setDir _oppdir;
_azimuth = man_4 getDir bannercentre;
[man_4, _Side1, "PL"] call _addUniform;
man_4 setDir _azimuth;

_position = banner1 getRelPos [-2, 0];

"B_RangeMaster_F" createUnit [
	_position,
	group player,
	"man_5 = this; 
  this disableai ""all""",
	0.6,
	"corporal"
];

_azimuth = man_5 getDir banner2;
man_5  setPosATL (player modelToWorld [3.2,8,0]);
man_5 setDir _oppdir;
_azimuth = man_5 getDir banner2;
man_5 setDir _azimuth;
[man_5, _Side1, "MG"] call _addUniform;

_position = banner1 getRelPos [-2, 0];

"B_RangeMaster_F" createUnit [
	_position,
	group player,
	"man_6 = this; 
  this disableai ""all""",
	0.6,
	"corporal"
];


man_6  setPosATL (player modelToWorld [0.9,7,0]);
man_6 setDir _oppdir;
_azimuth = man_6 getDir man_2;
[man_6, _Side1, "RI"] call _addUniform;
man_6 setDir _azimuth;

man_2 switchmove "AidlPercMstpSrasWrflDnon_AI";
man_3 switchmove "AidlPercMstpSrasWrflDnon_AI";
man_5 switchmove "AidlPercMstpSrasWrflDnon_AI";
man_6 switchmove "AidlPercMstpSrasWrflDnon_AI";


// ********************************************************************************************************************************

_prefix = "shiny_screenshot_";

if (isNil{shiny_screenshotClearHudValues}) then {
	shiny_screenshotClearHudValues = [
		// [variable Name, empty Value, (optional) ini Value]
		["showHUD", [false,false,false,false,false,false,false,false,false,false,false], shownHUD],
		["diwako_dui_compass_style", ["", "", ""]],
		["diwako_dui_compass_opacity", 0],
		["diwako_dui_enable_compass_dir", 0],
		["diwako_dui_nametags_enabled", false],
		["diwako_dui_namelist", false]
	];
};

_shiny_setter = {
	params ["_name", "_val"];
	
	if (_name == "showHUD") then {
		showHUD _val;
	} else {
		missionNamespace setVariable [_name, _val];
	}
};

// hide HUD
		{
			_varName = _x select 0;
			_varVal = missionNamespace getVariable _varName;

			if (!isNil {_x select 2}) then {
				_varVal = _x select 2;
			};

			missionNamespace setVariable [format ["%1%2",_prefix, _varName], _varVal];
			[_varName, _x select 1] call _shiny_setter;
		} foreach shiny_screenshotClearHudValues;


private _camera = "camera" camCreate [0, 0, 0];
_camera camPrepareTarget bannercentre;
_camera camCommitPrepared 0; // needed for relative position
_camera camPrepareRelPos [0, 1, -0.1];
_camera cameraEffect ["external", "back"];
_camera camSetFov 0.5;
_camera camCommitPrepared 0;
waitUntil { camCommitted _camera };



_missionText = getMissionConfigValue ["onLoadName","No Mission Name Set"];
titleText ["<br/><br/><br/><br/><br/><br/><br/><br/><br/><img size='12' image='susasslogo.paa'/><br/><t color='#ffffff' size='3'>" + _missionText  + "</t><br/>", "PLAIN", 12, true, true];


sleep 20;
//screenshot "";		
//sleep 5;
_camera cameraEffect ["terminate", "back"];
camDestroy _camera;

		{
			_varName = _x select 0;
			_varVal = missionNamespace getVariable (format ["%1%2", _prefix, _varName]);
			[_varName, _varVal] call _shiny_setter;
		} foreach shiny_screenShotClearHudValues;

deletevehicle man_1;
deletevehicle man_2;
deletevehicle man_3;
deletevehicle man_4;
deletevehicle man_5;
deletevehicle man_6;

deletevehicle banner1;
deletevehicle banner2;
deletevehicle bannercentre;
deletevehicle grasscutter;
