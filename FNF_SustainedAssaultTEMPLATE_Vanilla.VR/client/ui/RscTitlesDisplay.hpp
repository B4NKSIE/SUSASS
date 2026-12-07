class RscTitles {
  class timeleftStructText { 
    idd = 9913;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "timeleftStructText";
    onLoad = "uiNamespace setVariable ['timeleftStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['timeleftStructText', nil]";
    class controls {
      class structuredText3 {
        access = 0;
        type = 13;
        idc = 1003;
        style = 0x00;
        lineSpacing = 1;
        x = 0 * safezoneW + safezoneX;
        y = 0.980 * safezoneH + safezoneY;
        h = 0.020 * safezoneH;
        w = 0.17 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.85};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            align = "CENTER";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
    };
  };
  class killcountStructText {
    idd = 9914;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "killcountStructText";
    onLoad = "uiNamespace setVariable ['killcountStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['killcountStructText', nil]";
    class controls {
      class structuredText4 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.855781 * safezoneW + safezoneX;
        y = 0.2 * safezoneH + safezoneY;
        h = 0.055 * safezoneH;
        w = 0.06 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.85};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
    };
  };
	class SquadScoreStructText
	{
		idd = 666;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "SquadScoreStructText";
    onLoad = "uiNamespace setVariable ['SquadScoreStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['SquadScoreStructText', nil]";
		class Controls
		{
			 class structuredText5 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.845 * safezoneW + safezoneX;
        y = 0.14 * safezoneH + safezoneY;        
        h = 0.1 * safezoneH;
        w = 0.121 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.2};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
		};
	};
  class SquadCountStructText
	{
		idd = 667;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "SquadCountStructText";
    onLoad = "uiNamespace setVariable ['SquadCountStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['SquadCountStructText', nil]";
		class Controls
		{
			 class structuredText6 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.845 * safezoneW + safezoneX;
        y = 0.11 * safezoneH + safezoneY;
        h = 0.03 * safezoneH;
        w = 0.121 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.2};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
		};
	};
  class SALogoStructText 
	{
		idd = 680;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "SALogoStructText";
    onLoad = "uiNamespace setVariable ['SALogoStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['SALogoStructText', nil]";
		class Controls
		{
			 class structuredText9 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.01 * safezoneW + safezoneX;
        y = 0.01 * safezoneH + safezoneY;
        h = 0.09 * safezoneH;
        w = 0.2 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
		};
	};
  class SquadWinStructText
	{
		idd = 667;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 20;
    fadein = 0;
    fadeout = 0;
    name = "SquadWinStructText";
    onLoad = "uiNamespace setVariable ['SquadWinStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['SquadWinStructText', nil]";
		class Controls
		{
			 class structuredText7 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = (safezoneW / 2) + safezoneX - ((0.3 * safezoneW)/2);
        y = 0.2 * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.3 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.2};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
		};
	};
  class SquadNameStructText
	{
		idd = 668;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 2.5;
    fadein = 0;
    fadeout = 0;
    name = "SquadNameStructText";
    onLoad = "uiNamespace setVariable ['SquadNameStructText', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['SquadNameStructText', nil]";
		class Controls
		{
			 class structuredText8 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = (safezoneW / 2) + safezoneX - ((0.3 * safezoneW)/2);
        y = 0.7 * safezoneH + safezoneY;
        h = 0.07 * safezoneH;
        w = 0.3 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
		};
	};

  class fnf_SAGUI_CP1_structtext
	{
		idd = 669;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_CP1_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_CP1_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_CP1_structtext', nil]";
		class Controls
		{
			 class structuredText16 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.976 * safezoneW + safezoneX;
        y = 0.243 * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.03 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            align = "center";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1";
        };
      };
		};
	};

 class fnf_SAGUI_CP2_structtext
	{
		idd = 669;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_CP2_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_CP2_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_CP2_structtext', nil]";
		class Controls
		{
			 class structuredText16 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.976 * safezoneW + safezoneX;
        y = (0.243 + 0.03) * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.03 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            align = "center";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1";
        };
      };
		};
	};

 class fnf_SAGUI_CP3_structtext
	{
		idd = 669;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_CP3_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_CP3_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_CP3_structtext', nil]";
		class Controls
		{
			 class structuredText16 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.976 * safezoneW + safezoneX;
        y = (0.243 + 0.06) * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.03 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            align = "center";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "14";
        };
      };
		};
	};
 
class fnf_SAGUI_CP4_structtext
	{
		idd = 669;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_CP4_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_CP4_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_CP4_structtext', nil]";
		class Controls
		{
			 class structuredText16 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.976 * safezoneW + safezoneX;
        y = (0.243 + 0.09) * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.03 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            align = "center";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "14";
        };
      };
		};
	};

class fnf_SAGUI_CST_structtext
	{
		idd = 669;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_CST_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_CST_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_CST_structtext', nil]";
		class Controls
		{
			 class structuredText16 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = 0.976 * safezoneW + safezoneX;
        y = (0.243 + 0.12) * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.03 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            align = "center";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "14";
        };
      };
		};
	};  

  class fnf_SAGUI_PPL_structtext
	{
		idd = 667;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_PPL_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_PPL_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_PPL_structtext', nil]";
		class Controls
		{ 
			 class structuredText7 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = (safezoneW / 2) + safezoneX - ((0.2 * safezoneW)/2);
        y = 0.01 * safezoneH + safezoneY;
        h = 0.05 * safezoneH;
        w = 0.2 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.2};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#FFFFFF";
            // align = "center";
            // valign = "middle";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "1.7";
        };
      };
		};
	};  

  class fnf_SAGUI_PPLCD_structtext
	{
		idd = 667;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_PPLCD_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_PPLCD_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_PPLCD_structtext', nil]";
		class Controls
		{
			 class structuredText7 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = (safezoneW / 2) + safezoneX - ((0.2 * safezoneW)/2);
        y = 0.024 * safezoneH + safezoneY;
        h = 0.04 * safezoneH;
        w = 0.05 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.2};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#E0E0E0";
            align = "left";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "0.8";
        };
      };
		};
	};  

  class fnf_SAGUI_PPLCD2_structtext
	{
		idd = 667;
    movingEnable = 0;
    enableSimulation = 1;
    enableDisplay = 1;
    duration = 9999;
    fadein = 0;
    fadeout = 0;
    name = "fnf_SAGUI_PPLCD2_structtext";
    onLoad = "uiNamespace setVariable ['fnf_SAGUI_PPLCD2_structtext', _this select 0];";
    onUnLoad = "uiNamespace setVariable ['fnf_SAGUI_PPLCD2_structtext', nil]";
		class Controls
		{
			 class structuredText7 {
        access = 0;
        type = 13;
        idc = 1004;
        style = 0x00;
        lineSpacing = 1;
        x = ((safezoneW / 2) + safezoneX - ((0.2 * safezoneW)/2)) + (0.17 * safezoneW);
        y = 0.024 * safezoneH + safezoneY;
        h = 0.04 * safezoneH;
        w = 0.05 * safezoneW; //w == h
        size = 0.020;
        colorBackground[] = {0,0,0,0.2};
        colorText[] = {1,1,1,1};
        text = "";
        font = "TahomaB";
        class Attributes {
            font = "TahomaB";
            color = "#E0E0E0";
            align = "left";
            valign = "bottom";
            shadow = true;
            shadowColor = "#000000";
            underline = false;
            size = "0.8";
        };
      };
		};
	};  


};
