_startPos = getMarkerPos "planestart";
_startDropPos = getMarkerPos selectRandom ["OPFSpawnFlag_1", "OPFSpawnFlag_2", "OPFSpawnFlag_3", "OPFSpawnFlag_4"];
_dropTarget = _startDropPos;
_dropTargetAdjusted = _dropTarget;
_endDropPos = getMarkerPos "planeend"; 
_endPos = getMarkerPos "planeend"; 

_height = 100;

_objects = [["B_supplyCrate_F", 1]];

_side = CIVILIAN;

_vehicleCount = 1;

_class = "RHS_C130J_Cargo";

_dropSpread = 100;

_speed = "NORMAL";

_isRequired = true;

//Set spawn height
_startPos set [2, _height];

//The starting direction of the vehicle
_direction = 45;
_directionRev = 230;

private _totalObjectCount = 0;
{
  for "_e" from 1 to (_x#1) do {
    _totalObjectCount = _totalObjectCount + 1;
  };
} forEach _objects;

private _formation = "WEDGE";

private _mainVehicleGroup = createGroup [_side, true];
_mainVehicleGroup allowFleeing 0;
_mainVehicleGroup setCombatMode "BLUE";
_mainVehicleGroup setBehaviourStrong "CARELESS";
_mainVehicleGroup setFormation _formation;

for "_i" from 1 to _vehicleCount do {
  //Spawn the vehicles
  private _thisStartPos = _startPos getPos [100 + (_i*200), _directionRev];
  _thisStartPos set [2, _height];

  _vehicleContainer = [_thisStartPos, _direction, _class, _mainVehicleGroup] call BIS_fnc_spawnVehicle;
  _vehicleContainer params ["_vehicle", "_vehicleCrew", "_vehicleGroup"];
  _vehicleGroupLeader = leader _vehicleGroup;
  _vehicle setVectorUp;
  _vehicle setVelocityModelSpace;

  _vehicle setVariable ["dropTarget", _dropTarget];
  _vehicle setVariable ["dropSpread", _dropSpread];

  _vehicleObjects = _objects;
  _vehicle setVariable ["objectsToDrop", _vehicleObjects];
  _vehicle setVariable ["requiredItems", _isRequired];

  // Fly height and speed
  _vehicle flyInHeight _height;
  _vehicle forceSpeed 75;
};

// The vehicle/group should ignore it's surroundings
{
  _x disableAi "TARGET";
  _x disableAi "AUTOTARGET";
  _x setCaptive true;
  _x allowDamage false;
} forEach (units _mainVehicleGroup);

// DROP POS
private "_startDropWaypoint";
_startDropWaypoint = _mainVehicleGroup addWaypoint [_startDropPos, -1];

//Set waypoint properties
_startDropWaypoint setWaypointName "Start Drop";
_startDropWaypoint setWaypointType "MOVE";
_startDropWaypoint setWaypointBehaviour "CARELESS";
_startDropWaypoint setWaypointCombatMode "BLUE";
_startDropWaypoint setWaypointSpeed _speed;
_startDropWaypoint setWaypointFormation _formation;

// ====================================================================
// VANILLA REWRITE: Waypoint statements updated to native thread formats
// ====================================================================
_startDropWaypoint setWaypointStatements [
  "true",
  "
  if (!isServer) exitWith {};
 
  _vehicles = thisList apply {vehicle _x} select {_x isKindOf 'Air'};
  _vehicles = _vehicles arrayIntersect _vehicles;
  _vehiclesCount = count _vehicles;
  {
    private _vehicle = _x;
    private _dropTarget = _vehicle getVariable 'dropTarget';
    private _dropSpread = _vehicle getVariable 'dropSpread';
    private _isRequired = _vehicle getVariable 'requiredItems';
    
    [_vehicle, _dropTarget, _dropSpread, _isRequired, _vehiclesCount] spawn {
      params ['_vehicle', '_dropTarget', '_dropSpread', '_isRequired', '_vehiclesCount'];
      
      // Replaces CBA_fnc_waitUntilAndExecute condition
      waitUntil {
        _vehicle distance2D _dropTarget  _dropSpread) then {
            private _groundPlanePos = (getPos _vehicle); _groundPlanePos set;
            breakTo 'dropLoop'; // Replaces [_handle] call CBA_fnc_removePerFrameHandler
          };
          
          // Mimics original CBA variable sleep math framework smoothly
          private _sleepTimer = if (_isRequired) then {0.3} else {linearConversion [100, 500, speed _vehicle, 2.4, 0.3, true]};
          sleep _sleepTimer;
        };
      };
    };
  } forEach _vehicles;
  "
];

private "_endDropWaypoint";
_endDropWaypoint = _mainVehicleGroup addWaypoint [_endDropPos, -1];

//Set waypoint properties
_endDropWaypoint setWaypointType "MOVE";
_endDropWaypoint setWaypointBehaviour "CARELESS";
_endDropWaypoint setWaypointCombatMode "BLUE";
_endDropWaypoint setWaypointSpeed _speed;
_endDropWaypoint setWaypointFormation _formation;

// END POS
private "_waypoint";
_waypoint = _mainVehicleGroup addWaypoint [_endPos, -1];

//Set waypoint properties
_waypoint setWaypointType "MOVE";
_waypoint setWaypointBehaviour "CARELESS";
_waypoint setWaypointCombatMode "BLUE";
_waypoint setWaypointSpeed _speed;
_waypoint setWaypointFormation _formation;

//The waypoint statements
//Once unit completes waypoint we clean up crew/vehicle/group
_waypoint setWaypointStatements [
  "true",
  "private _group = group this;
  if (local _group) then
  {
    _vehicles = thisList apply {vehicle _x} select {_x isKindOf 'Air'};
    _vehicles = _vehicles arrayIntersect _vehicles;
    {
      private _vehicle = _x;
      { _vehicle deleteVehicleCrew _x } forEach crew _vehicle;
      deleteVehicle _vehicle;
    } forEach _vehicles;

    { deleteVehicle _x } forEach units _group;
    deleteGroup _group;
  }"
];

//Valid
if (!isNull _mainVehicleGroup) then {
  true;
} else {
  false;
};
