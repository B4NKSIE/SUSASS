params ["_groupname"];


   switch (_groupname) do {
        case "B Command": {
          _groupname = "BLUFOR HQ"
        };
        case "B Alpha 1": {
          _groupname = "BLUFOR Alpha"
        };
        case "B Bravo": {
          _groupname = "BLUFOR Bravo"
        };
        case "B Charlie": {
          _groupname = "BLUFOR Charlie"
        };
        case "B Delta": {
          _groupname = "BLUFOR Delta"
        };
        case "O Command ": {
          _groupname = "OPFOR HQ"
        };
        case "O Alpha ": {
          _groupname = "OPFOR Alpha"
        };
        case "O Bravo ": {
          _groupname = "OPFOR Bravo"
        };
        case "O Charlie ": {
          _groupname = "OPFOR Charlie"
        };
        case "O Delta ": {
          _groupname = "OPFOR Delta"
        };
 
    };

  

_groupname;	
