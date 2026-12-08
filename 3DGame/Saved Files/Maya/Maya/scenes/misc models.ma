//Maya ASCII 2027 scene
//Name: misc models.ma
//Last modified: Mon, Dec 07, 2026 12:50:04 PM
//Codeset: 1252
requires maya "2027";
requires "mtoa" "5.6.2";
requires -nodeType "UsdDefaultSettings" -dataType "pxrUsdStageData" "mayaUsdPlugin" "0.37.0";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "5F06AB62-443E-F217-B942-D58973DEA88F";
createNode transform -s -n "persp";
	rename -uid "28145D86-43EA-352A-05F4-2BB8ABF1A4FB";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 13.377952823165726 25.947417177247885 -29.307115291649069 ;
	setAttr ".r" -type "double3" -24.938352728165778 518.19999999977222 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "80A05EAF-4025-6C7A-2EE9-75A77251C699";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 27.260443066577459;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" -0.015628144145011902 17.249998407907388 4.2298693472275772e-06 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "3A13F75F-405C-7CB8-CDBA-07B5814041F2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "DFDDDCBE-4B6D-5173-AB14-C18B7A58E42D";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "D19B9C0E-4563-0480-2531-3C89FD11AC1F";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "0A6AC12A-4706-F7F6-B660-5693150EB6DB";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "B466F692-4356-EB15-523D-F0B24477E647";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 5.3664404998782285 -8.231170120710372 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "2E4D40AA-4A61-1EB1-5B40-26B7A4B9B5E1";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 13.539890467617708;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "pCube1";
	rename -uid "D18512F8-404E-96DB-6B55-7187B7CDE766";
	setAttr ".t" -type "double3" 0 4.6043613543671063 0 ;
	setAttr ".s" -type "double3" 3.0436532877402906 1 3.0436532877402906 ;
createNode mesh -n "pCubeShape1" -p "pCube1";
	rename -uid "C6D89365-483E-0F15-7DF0-319B082A9A24";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.72916668653488159 0.125 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
createNode transform -n "pCylinder1";
	rename -uid "385ABEB8-42DA-0C39-7196-99B06737F3E7";
	setAttr ".t" -type "double3" -1.1697466032450192 3.7612652457674649 -8.3852743885757945 ;
	setAttr ".s" -type "double3" 1.8623820897866654 1 1.8623820897866654 ;
createNode mesh -n "pCylinderShape1" -p "pCylinder1";
	rename -uid "0D813844-480C-CEDC-5CBF-9BBB48A26000";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.76317360997200012 0.15343224257230759 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr ".dr" 1;
createNode transform -n "curve1";
	rename -uid "C1FEA223-4424-0E5F-087D-1598A88D92FF";
	setAttr ".t" -type "double3" -1.3183577902602122 0 -1.0750592991254129 ;
	setAttr ".s" -type "double3" 1 1 0.85571029162857148 ;
createNode nurbsCurve -n "curveShape1" -p "curve1";
	rename -uid "E643368B-4DE8-0D68-BE81-C189FF37170F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 10 0 no 3
		15 0 0 0 1 2 3 4 5 6 7 8 9 10 10 10
		13
		0 6.0028274735297584 -6.1401843502139251
		0 6.0027519047699816 -5.8962488142873237
		0 6.0026007672503896 -5.4083777424340811
		0 5.9310043588075247 -5.430913789130746
		0 6.9449160972087993 -5.2725468717464539
		0 8.0519613411297648 -5.9562084344432797
		0 8.2828039348650773 -8.0346452510414732
		0 8.4342865113476595 -10.383107037646024
		0 6.7974842733710794 -11.784022426986377
		0 5.9202166643843768 -11.686732586145888
		0 5.974993549232396 -11.76592565783116
		0 5.9773872898985232 -11.037764508479363
		0 5.9785841602315868 -10.673683933803463
		;
createNode transform -n "pPlane1";
	rename -uid "F1A0FCA4-4EB4-0D15-27E2-209E271BB301";
	setAttr ".t" -type "double3" -1.3168490236034978 6.0025569759811077 -6.2567106635468361 ;
	setAttr ".r" -type "double3" 90.628752404185647 -0.94959585485793352 -123.51185714393151 ;
	setAttr ".s" -type "double3" 0.1622102712794895 0.1622102712794895 0.19618518028367354 ;
	setAttr ".rp" -type "double3" 0 -1.982473978432959 -0.039410899865991722 ;
	setAttr ".rpt" -type "double3" 1.1560197243909442e-14 1.9824739784329757 -1.9434547774283597 ;
	setAttr ".sp" -type "double3" 0 -12.221630373930784 -0.2429618023268485 ;
	setAttr ".spt" -type "double3" 0 10.23915639549783 0.20355090246085694 ;
createNode mesh -n "pPlaneShape1" -p "pPlane1";
	rename -uid "197DABEF-49AB-4560-9341-AC8003CB4AE4";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.25608744542057649 0.89414316000127259 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
createNode transform -n "pCube2";
	rename -uid "5F0AF832-4389-7641-9EF9-DF837EBF62AE";
	setAttr ".t" -type "double3" 0 16.378085060043542 0 ;
	setAttr ".s" -type "double3" 1 2.3813771922513434 70.965431682374785 ;
createNode mesh -n "pCubeShape2" -p "pCube2";
	rename -uid "EBF1C35C-4506-92AD-6383-83BD2DB53750";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.5 0.4999997615814209 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "47589FBF-4BD8-D474-56B2-4A83119E10ED";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode UsdDefaultSettings -n "UsdDefaultRenderSettings";
	rename -uid "7742A007-48C8-FF35-B101-1D9821D635E6";
	setAttr ".srl" -type "string" "#usda 1.0\n(\n    renderSettingsPrimPath = \"/Render/SceneRenderSettings\"\n)\n\ndef Scope \"Render\"\n{\n    def RenderSettings \"SceneRenderSettings\"\n    {\n        custom string adskUsd:externalCamera = \"|persp\" (\n            displayName = \"External Camera\"\n        )\n        rel products = </Render/BeautyProduct>\n    }\n\n    def RenderVar \"color\"\n    {\n        uniform string sourceName = \"color\"\n    }\n\n    def RenderProduct \"BeautyProduct\"\n    {\n        rel orderedVars = </Render/color>\n        token productName = \"./default.png\"\n    }\n}\n\n";
	setAttr ".ssl" -type "string" "#usda 1.0\n\n";
	setAttr ".asp" -type "string" "UsdDefaultRenderSettings,/Render/SceneRenderSettings";
lockNode -l 1 ;
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "1B46A6BA-4775-1DA4-A3A4-5B8BCA176107";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "4F4F0416-4E21-AD70-778C-04B67C0174B7";
createNode displayLayerManager -n "layerManager";
	rename -uid "43244D10-4AFF-3D34-37E5-F6A5F8059895";
createNode displayLayer -n "defaultLayer";
	rename -uid "1B4B6E33-42F5-6232-D764-D2BE95505E54";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "19C4A3F2-4E03-09FA-FD7B-B1ACB1A3FAEC";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "55758194-4875-9470-498F-DA804C851629";
	setAttr ".g" yes;
createNode polyCube -n "polyCube1";
	rename -uid "AD9BBE50-49A7-915F-A919-8A98DA7CA651";
	setAttr ".sw" 3;
	setAttr ".sd" 3;
	setAttr ".cuv" 4;
createNode polySplit -n "polySplit1";
	rename -uid "3982F948-4B5A-5CDF-2FF6-FA94DD1BA0E1";
	setAttr -s 13 ".e[0:12]"  0.69999999 0.69999999 0.69999999 0.30000001
		 0.30000001 0.30000001 0.30000001 0.69999999 0.69999999 0.69999999 0.69999999 0.69999999
		 0.69999999;
	setAttr -s 13 ".d[0:12]"  -2147483624 -2147483589 -2147483590 -2147483608 -2147483607 -2147483606 
		-2147483605 -2147483592 -2147483591 -2147483621 -2147483622 -2147483623 -2147483624;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polyTweak -n "polyTweak1";
	rename -uid "5421FAF5-451F-987F-C280-9793EB67E93A";
	setAttr ".uopa" yes;
	setAttr -s 32 ".tk[0:31]" -type "float3"  -0.34707105 0 -0.21771435
		 -0.19752349 0 -0.13590191 0.19752352 0 -0.13590191 0.34707105 0 -0.21771435 -0.34707105
		 0 -0.21771435 -0.19752349 0 -0.13590191 0.19752352 0 -0.13590191 0.34707105 0 -0.21771435
		 -0.59257054 0 -0.045300648 -0.19752349 0 -0.045300648 0.19752352 0 -0.045300648 0.59257054
		 0 -0.045300648 -0.59257054 0 0.045300655 -0.19752349 0 0.045300655 0.19752352 0 0.045300655
		 0.59257054 0 0.045300655 -0.34707105 0 0.21771435 -0.19752349 0 0.13590191 0.19752352
		 0 0.13590191 0.34707105 0 0.21771435 -0.34707105 0 0.21771435 -0.19752349 0 0.13590191
		 0.19752352 0 0.13590191 0.34707105 0 0.21771435 -0.59257054 0 0.045300648 -0.19752349
		 0 0.045300648 0.19752352 0 0.045300648 0.59257054 0 0.045300648 -0.59257054 0 -0.045300655
		 -0.19752349 0 -0.045300655 0.19752352 0 -0.045300655 0.59257054 0 -0.045300655;
createNode polySplit -n "polySplit2";
	rename -uid "376AC5E2-440A-C71E-F045-7D96F90E15E8";
	setAttr -s 13 ".e[0:12]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5;
	setAttr -s 13 ".d[0:12]"  -2147483624 -2147483589 -2147483590 -2147483585 -2147483584 -2147483583 
		-2147483582 -2147483592 -2147483591 -2147483621 -2147483622 -2147483623 -2147483624;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polyExtrudeFace -n "polyExtrudeFace1";
	rename -uid "A1889459-4796-69D0-487B-2E92DA5DC09A";
	setAttr ".ics" -type "componentList" 1 "f[46]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 9.0707935e-08 4.6293612 -1.1081883 ;
	setAttr ".rs" 42652;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.1084685815848163 4.4543613484066418 -1.1081882940609771 ;
	setAttr ".cbx" -type "double3" 1.1084687630006893 4.8043613424461773 -1.1081882940609771 ;
	setAttr ".raf" no;
createNode polyExtrudeFace -n "polyExtrudeFace2";
	rename -uid "43E7CDDA-46A0-D549-DDAE-8AB34EFA1A90";
	setAttr ".ics" -type "componentList" 1 "f[52]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 9.0707935e-08 4.6293612 1.1081883 ;
	setAttr ".rs" 57554;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.1084685815848163 4.4543612589996746 1.1081882940609771 ;
	setAttr ".cbx" -type "double3" 1.1084687630006893 4.804361163632243 1.1081882940609771 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak2";
	rename -uid "E92EFDD5-41AD-FC8E-BED4-98AC0C34AFB2";
	setAttr ".uopa" yes;
	setAttr -s 9 ".tk";
	setAttr ".tk[56]" -type "float3" 0.0094051007 0 -0.11440424 ;
	setAttr ".tk[57]" -type "float3" -0.0094050998 0 -0.27886742 ;
	setAttr ".tk[58]" -type "float3" -0.0094050998 0 -0.27886742 ;
	setAttr ".tk[59]" -type "float3" 0.0094051007 0 -0.11440424 ;
createNode polyExtrudeFace -n "polyExtrudeFace3";
	rename -uid "FE7E5605-44CF-4AE1-304B-ADA61F8CBC2F";
	setAttr ".ics" -type "componentList" 3 "f[25]" "f[37]" "f[49]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 3.3254058 4.6043615 0 ;
	setAttr ".rs" 37633;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" 3.3254059261703222 4.1043613543671063 -0.36939612069730982 ;
	setAttr ".cbx" -type "double3" 3.3254059261703222 5.1043613543671063 0.36939612069730982 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak3";
	rename -uid "5DE9A55B-4F7E-54FE-E764-9B8E75AD108D";
	setAttr ".uopa" yes;
	setAttr -s 6 ".tk";
	setAttr ".tk[60]" -type "float3" -0.0093647204 0 0.26056013 ;
	setAttr ".tk[61]" -type "float3" 0.0093647148 0 0.096445829 ;
	setAttr ".tk[62]" -type "float3" -0.0093647204 0 0.26056013 ;
	setAttr ".tk[63]" -type "float3" 0.0093647148 0 0.096445829 ;
createNode polySplit -n "polySplit3";
	rename -uid "90B8C2A0-4C85-CA73-FFCE-F9BBA52EA0A0";
	setAttr -s 15 ".e[0:14]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5;
	setAttr -s 15 ".d[0:14]"  -2147483616 -2147483575 -2147483552 -2147483600 -2147483599 -2147483598 
		-2147483597 -2147483524 -2147483520 -2147483516 -2147483512 -2147483613 -2147483614 -2147483615 -2147483616;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polyTweak -n "polyTweak4";
	rename -uid "D7675EAF-4144-A3A2-348A-37ADEDE74B2C";
	setAttr ".uopa" yes;
	setAttr -s 9 ".tk";
	setAttr ".tk[64]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[65]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[66]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[67]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[68]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[69]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[70]" -type "float3" 0.30249253 0 0 ;
	setAttr ".tk[71]" -type "float3" 0.30249253 0 0 ;
createNode polyExtrudeFace -n "polyExtrudeFace4";
	rename -uid "D54D7142-43E8-3A6F-7778-BEB1C836F86E";
	setAttr ".ics" -type "componentList" 1 "f[77:79]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 4.246088 4.6043615 -0.18469805 ;
	setAttr ".rs" 56182;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" 4.2460882163382969 4.1043613543671063 -0.36939612069730982 ;
	setAttr ".cbx" -type "double3" 4.2460882163382969 5.1043613543671063 2.2676984129401227e-08 ;
	setAttr ".raf" no;
createNode polyExtrudeFace -n "polyExtrudeFace5";
	rename -uid "13CE96F8-447F-3FF9-6D95-B69A00C38520";
	setAttr ".ics" -type "componentList" 3 "f[25]" "f[37]" "f[49]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 4.246088 4.6043615 0.18469805 ;
	setAttr ".rs" 64802;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" 4.2460882163382969 4.1043613543671063 -2.2676984129401227e-08 ;
	setAttr ".cbx" -type "double3" 4.2460882163382969 5.1043613543671063 0.36939612069730982 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak5";
	rename -uid "2DD5484D-40F5-81F0-B189-D6BABEE4958A";
	setAttr ".uopa" yes;
	setAttr -s 16 ".tk";
	setAttr ".tk[84]" -type "float3" 8.9406967e-08 0 0 ;
	setAttr ".tk[85]" -type "float3" 8.9406967e-08 0 0 ;
	setAttr ".tk[86]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[87]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[88]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[89]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[90]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[91]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[92]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[93]" -type "float3" 0.24389416 8.8817842e-16 -0.14793131 ;
	setAttr ".tk[94]" -type "float3" 8.9406967e-08 0 0 ;
	setAttr ".tk[95]" -type "float3" 8.9406967e-08 0 0 ;
createNode polyBevel3 -n "polyBevel1";
	rename -uid "0560935B-48F6-91E2-32D6-D2977A736239";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[*]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".ws" yes;
	setAttr ".oaf" yes;
	setAttr ".f" 0.9;
	setAttr ".sg" 2;
	setAttr ".at" 180;
	setAttr ".sn" yes;
	setAttr ".mv" yes;
	setAttr ".mvt" 0.0001;
	setAttr ".sa" 30;
createNode polyTweak -n "polyTweak6";
	rename -uid "88D554F0-4B61-1F75-AD78-828EDAF92ED9";
	setAttr ".uopa" yes;
	setAttr -s 17 ".tk";
	setAttr ".tk[8]" -type "float3" 3.7252903e-09 0 9.3132257e-10 ;
	setAttr ".tk[28]" -type "float3" 3.7252903e-09 0 -9.3132257e-10 ;
	setAttr ".tk[33]" -type "float3" 3.7252903e-09 0 9.3132257e-10 ;
	setAttr ".tk[45]" -type "float3" 3.7252903e-09 0 9.3132257e-10 ;
	setAttr ".tk[72]" -type "float3" 0.10657449 0 9.3132257e-10 ;
	setAttr ".tk[73]" -type "float3" 0.10657448 0 -9.3132257e-10 ;
	setAttr ".tk[74]" -type "float3" 0.10657449 0 -9.3132257e-10 ;
	setAttr ".tk[75]" -type "float3" 0.10657449 0 -9.3132257e-10 ;
	setAttr ".tk[94]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[95]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[96]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[97]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[98]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[99]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[100]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
	setAttr ".tk[101]" -type "float3" 0.22986512 8.8817842e-16 0.13745879 ;
createNode polySoftEdge -n "polySoftEdge1";
	rename -uid "A6A4EC1B-454C-B775-016E-B38E650E2B4B";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[0:1799]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".a" 180;
createNode polyAutoProj -n "polyAutoProj1";
	rename -uid "FF11AB9E-48C4-1A23-3A43-10A376293ADD";
	setAttr ".cch" yes;
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:899]";
	setAttr ".ix" -type "matrix" 3.0436532877402906 0 0 0 0 1 0 0 0 0 3.0436532877402906 0
		 0 4.6043613543671063 0 1;
	setAttr ".s" -type "double3" 8.2542114178575794 8.2542114178575794 8.2542114178575794 ;
	setAttr ".ps" 0.20000000298023224;
	setAttr ".dl" yes;
createNode polyCylinder -n "polyCylinder1";
	rename -uid "C8158F6B-4ECD-7443-EE13-7FA73FFC8710";
	setAttr ".sc" 1;
	setAttr ".cuv" 3;
createNode polyExtrudeFace -n "polyExtrudeFace6";
	rename -uid "56525BE1-4F44-47EB-6FC0-26AC0B933E60";
	setAttr ".ics" -type "componentList" 1 "f[40:59]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.1697469 6.3193831 -8.3852749 ;
	setAttr ".rs" 54088;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -3.460080093547746 6.3193831122835782 -10.675608322905013 ;
	setAttr ".cbx" -type "double3" 1.120586443031216 6.3193831122835782 -6.0949411202863129 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak7";
	rename -uid "B4E779AD-4CF3-4FB1-1C7C-F2A185A365F8";
	setAttr ".uopa" yes;
	setAttr -s 22 ".tk";
	setAttr ".tk[20]" -type "float3" 0.21854044 1.5581177 -0.071008049 ;
	setAttr ".tk[21]" -type "float3" 0.18590161 1.5581177 -0.13506535 ;
	setAttr ".tk[22]" -type "float3" 0.13506544 1.5581177 -0.18590154 ;
	setAttr ".tk[23]" -type "float3" 0.071008109 1.5581177 -0.21854039 ;
	setAttr ".tk[24]" -type "float3" 2.7392725e-08 1.5581177 -0.2297869 ;
	setAttr ".tk[25]" -type "float3" -0.071008049 1.5581177 -0.21854036 ;
	setAttr ".tk[26]" -type "float3" -0.13506533 1.5581177 -0.18590149 ;
	setAttr ".tk[27]" -type "float3" -0.18590149 1.5581177 -0.13506532 ;
	setAttr ".tk[28]" -type "float3" -0.21854031 1.5581177 -0.071008019 ;
	setAttr ".tk[29]" -type "float3" -0.22978686 1.5581177 4.1089088e-08 ;
	setAttr ".tk[30]" -type "float3" -0.21854031 1.5581177 0.071008101 ;
	setAttr ".tk[31]" -type "float3" -0.18590149 1.5581177 0.13506541 ;
	setAttr ".tk[32]" -type "float3" -0.13506532 1.5581177 0.18590154 ;
	setAttr ".tk[33]" -type "float3" -0.071008034 1.5581177 0.21854039 ;
	setAttr ".tk[34]" -type "float3" 2.0544544e-08 1.5581177 0.2297869 ;
	setAttr ".tk[35]" -type "float3" 0.071008064 1.5581177 0.21854036 ;
	setAttr ".tk[36]" -type "float3" 0.13506533 1.5581177 0.18590152 ;
	setAttr ".tk[37]" -type "float3" 0.18590149 1.5581177 0.13506539 ;
	setAttr ".tk[38]" -type "float3" 0.21854031 1.5581177 0.071008079 ;
	setAttr ".tk[39]" -type "float3" 0.22978686 1.5581177 4.1089088e-08 ;
	setAttr ".tk[41]" -type "float3" 2.7392725e-08 1.5581177 4.1089088e-08 ;
createNode polyExtrudeFace -n "polyExtrudeFace7";
	rename -uid "E86D52D6-4F50-2C82-A916-50A95DF306BB";
	setAttr ".ics" -type "componentList" 1 "f[40:59]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.169747 6.3193831 -8.3852749 ;
	setAttr ".rs" 65393;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -3.1318170806588101 6.3193831122835782 -10.347344865989585 ;
	setAttr ".cbx" -type "double3" 0.79232298611578877 6.3193831122835782 -6.4232047992149868 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak8";
	rename -uid "07C729B8-4AB2-3AE5-F31B-ECBB85494471";
	setAttr ".uopa" yes;
	setAttr -s 22 ".tk";
	setAttr ".tk[41]" -type "float3" -0.1676333 -5.9604645e-08 0.054467343 ;
	setAttr ".tk[42]" -type "float3" -0.14259741 -5.9604645e-08 0.10360304 ;
	setAttr ".tk[43]" -type "float3" -1.9413635e-09 -5.9604645e-08 -2.2302407e-08 ;
	setAttr ".tk[44]" -type "float3" -0.10360305 -5.9604645e-08 0.14259735 ;
	setAttr ".tk[45]" -type "float3" -0.054467343 -5.9604645e-08 0.16763327 ;
	setAttr ".tk[46]" -type "float3" -1.9413635e-09 -5.9604645e-08 0.17626002 ;
	setAttr ".tk[47]" -type "float3" 0.054467328 -5.9604645e-08 0.16763327 ;
	setAttr ".tk[48]" -type "float3" 0.10360298 -5.9604645e-08 0.14259727 ;
	setAttr ".tk[49]" -type "float3" 0.14259732 -5.9604645e-08 0.10360301 ;
	setAttr ".tk[50]" -type "float3" 0.16763318 -5.9604645e-08 0.054467343 ;
	setAttr ".tk[51]" -type "float3" 0.17625999 -5.9604645e-08 -2.2302407e-08 ;
	setAttr ".tk[52]" -type "float3" 0.16763318 -5.9604645e-08 -0.054467384 ;
	setAttr ".tk[53]" -type "float3" 0.14259732 -5.9604645e-08 -0.10360304 ;
	setAttr ".tk[54]" -type "float3" 0.10360298 -5.9604645e-08 -0.14259733 ;
	setAttr ".tk[55]" -type "float3" 0.054467328 -5.9604645e-08 -0.16763318 ;
	setAttr ".tk[56]" -type "float3" -1.9413635e-09 -5.9604645e-08 -0.17625999 ;
	setAttr ".tk[57]" -type "float3" -0.054467309 -5.9604645e-08 -0.16763313 ;
	setAttr ".tk[58]" -type "float3" -0.103603 -5.9604645e-08 -0.14259733 ;
	setAttr ".tk[59]" -type "float3" -0.14259729 -5.9604645e-08 -0.10360304 ;
	setAttr ".tk[60]" -type "float3" -0.16763319 -5.9604645e-08 -0.054467313 ;
	setAttr ".tk[61]" -type "float3" -0.17625996 -5.9604645e-08 -2.2302407e-08 ;
createNode polyExtrudeFace -n "polyExtrudeFace8";
	rename -uid "42FA918C-43A1-2040-FEA7-32842B58DC6C";
	setAttr ".ics" -type "componentList" 1 "f[60:79]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.1697472 6.3193831 -8.3852749 ;
	setAttr ".rs" 61929;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -3.4600809816007292 6.3193831122835782 -10.675608322905013 ;
	setAttr ".cbx" -type "double3" 1.120586443031216 6.3193831122835782 -6.0949417863260509 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak9";
	rename -uid "C4838192-4C45-EA89-4C15-C5AD22B52A6C";
	setAttr ".uopa" yes;
	setAttr -s 61 ".tk";
	setAttr ".tk[20]" -type "float3" 2.9802322e-08 0 0 ;
	setAttr ".tk[21]" -type "float3" 2.6077032e-08 0 -5.5879354e-09 ;
	setAttr ".tk[22]" -type "float3" -1.8626451e-09 0 -2.2351742e-08 ;
	setAttr ".tk[23]" -type "float3" -2.0489097e-08 0 -1.4901161e-08 ;
	setAttr ".tk[24]" -type "float3" 8.8817842e-16 0 7.4505806e-09 ;
	setAttr ".tk[25]" -type "float3" -3.7252903e-09 0 -1.4901161e-08 ;
	setAttr ".tk[26]" -type "float3" 9.3132257e-09 0 2.9802322e-08 ;
	setAttr ".tk[27]" -type "float3" 2.2351742e-08 0 -5.5879354e-09 ;
	setAttr ".tk[28]" -type "float3" 4.0978193e-08 0 0 ;
	setAttr ".tk[29]" -type "float3" 1.4901161e-08 0 -2.6645353e-15 ;
	setAttr ".tk[30]" -type "float3" 4.0978193e-08 0 -5.5879354e-09 ;
	setAttr ".tk[31]" -type "float3" 2.2351742e-08 0 1.6763806e-08 ;
	setAttr ".tk[32]" -type "float3" 7.4505806e-09 0 2.2351742e-08 ;
	setAttr ".tk[33]" -type "float3" -3.7252903e-09 0 -5.2154064e-08 ;
	setAttr ".tk[34]" -type "float3" 8.8817842e-16 0 -7.4505806e-09 ;
	setAttr ".tk[35]" -type "float3" 5.5879354e-09 0 -5.2154064e-08 ;
	setAttr ".tk[36]" -type "float3" 5.5879354e-09 0 2.2351742e-08 ;
	setAttr ".tk[37]" -type "float3" -7.4505806e-09 0 1.6763806e-08 ;
	setAttr ".tk[38]" -type "float3" -1.1175871e-08 0 0 ;
	setAttr ".tk[39]" -type "float3" -1.4901161e-08 0 -2.6645353e-15 ;
	setAttr ".tk[41]" -type "float3" 0.061851986 0 -0.020096904 ;
	setAttr ".tk[42]" -type "float3" 0.052614439 0 -0.038226597 ;
	setAttr ".tk[43]" -type "float3" 0.038226619 0 -0.052614413 ;
	setAttr ".tk[44]" -type "float3" 0.020096924 0 -0.061851956 ;
	setAttr ".tk[45]" -type "float3" 7.358874e-09 0 -0.065034971 ;
	setAttr ".tk[46]" -type "float3" -0.020096913 0 -0.061851956 ;
	setAttr ".tk[47]" -type "float3" -0.038226627 0 -0.052614406 ;
	setAttr ".tk[48]" -type "float3" -0.052614421 0 -0.038226578 ;
	setAttr ".tk[49]" -type "float3" -0.061851926 0 -0.020096904 ;
	setAttr ".tk[50]" -type "float3" -0.065034971 0 1.4717741e-08 ;
	setAttr ".tk[51]" -type "float3" -0.061851926 0 0.020096909 ;
	setAttr ".tk[52]" -type "float3" -0.052614421 0 0.038226597 ;
	setAttr ".tk[53]" -type "float3" -0.038226575 0 0.052614402 ;
	setAttr ".tk[54]" -type "float3" -0.020096913 0 0.061851911 ;
	setAttr ".tk[55]" -type "float3" 7.358874e-09 0 0.065034971 ;
	setAttr ".tk[56]" -type "float3" 0.02009692 0 0.061851908 ;
	setAttr ".tk[57]" -type "float3" 0.038226593 0 0.052614402 ;
	setAttr ".tk[58]" -type "float3" 0.052614391 0 0.038226597 ;
	setAttr ".tk[59]" -type "float3" 0.061851971 0 0.020096909 ;
	setAttr ".tk[60]" -type "float3" 0.065034971 0 1.4717741e-08 ;
	setAttr ".tk[61]" -type "float3" -0.091357403 -3.3203001 0.02968381 ;
	setAttr ".tk[62]" -type "float3" -0.077713244 -3.3203001 0.05646193 ;
	setAttr ".tk[63]" -type "float3" -1.0869297e-08 -3.3203001 -2.1738595e-08 ;
	setAttr ".tk[64]" -type "float3" -0.056461982 -3.3203001 0.077713236 ;
	setAttr ".tk[65]" -type "float3" -0.029683823 -3.3203001 0.09135738 ;
	setAttr ".tk[66]" -type "float3" -1.0869297e-08 -3.3203001 0.096058786 ;
	setAttr ".tk[67]" -type "float3" 0.029683795 -3.3203001 0.09135738 ;
	setAttr ".tk[68]" -type "float3" 0.056461938 -3.3203001 0.077713192 ;
	setAttr ".tk[69]" -type "float3" 0.077713192 -3.3203001 0.056461889 ;
	setAttr ".tk[70]" -type "float3" 0.091357335 -3.3203001 0.02968381 ;
	setAttr ".tk[71]" -type "float3" 0.096058786 -3.3203001 -2.1738595e-08 ;
	setAttr ".tk[72]" -type "float3" 0.091357335 -3.3203001 -0.02968381 ;
	setAttr ".tk[73]" -type "float3" 0.077713192 -3.3203001 -0.056461953 ;
	setAttr ".tk[74]" -type "float3" 0.056461919 -3.3203001 -0.077713214 ;
	setAttr ".tk[75]" -type "float3" 0.029683795 -3.3203001 -0.091357335 ;
	setAttr ".tk[76]" -type "float3" -1.0869297e-08 -3.3203001 -0.096058786 ;
	setAttr ".tk[77]" -type "float3" -0.029683804 -3.3203001 -0.091357313 ;
	setAttr ".tk[78]" -type "float3" -0.056461938 -3.3203001 -0.077713214 ;
	setAttr ".tk[79]" -type "float3" -0.077713192 -3.3203001 -0.056461953 ;
	setAttr ".tk[80]" -type "float3" -0.09135735 -3.3203001 -0.02968381 ;
	setAttr ".tk[81]" -type "float3" -0.096058786 -3.3203001 -2.1738595e-08 ;
createNode polyExtrudeFace -n "polyExtrudeFace9";
	rename -uid "6D2F9F26-4AC4-A691-1FC6-778800567BA2";
	setAttr ".ics" -type "componentList" 1 "f[60:79]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.1697472 6.4029627 -8.3852749 ;
	setAttr ".rs" 61275;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -3.4600809816007292 6.4029626525362637 -10.675608322905013 ;
	setAttr ".cbx" -type "double3" 1.120586443031216 6.4029626525362637 -6.0949417863260509 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak10";
	rename -uid "1230664A-4615-8CDD-B791-A5993CCE096D";
	setAttr ".uopa" yes;
	setAttr -s 41 ".tk";
	setAttr ".tk[82]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[83]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[84]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[85]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[86]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[87]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[88]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[89]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[90]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[91]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[92]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[93]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[94]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[95]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[96]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[97]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[98]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[99]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[100]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[101]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[102]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[103]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[104]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[105]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[106]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[107]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[108]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[109]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[110]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[111]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[112]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[113]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[114]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[115]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[116]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[117]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[118]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[119]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[120]" -type "float3" 0 0.083579525 0 ;
	setAttr ".tk[121]" -type "float3" 0 0.083579525 0 ;
createNode polyExtrudeFace -n "polyExtrudeFace10";
	rename -uid "827D8F48-4313-B274-D038-B18BBC0815E4";
	setAttr ".ics" -type "componentList" 1 "f[60:79]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.1697472 6.5926218 -8.3852749 ;
	setAttr ".rs" 57431;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -3.4600809816007292 6.5926220096071866 -10.675608322905013 ;
	setAttr ".cbx" -type "double3" 1.120586443031216 6.5926220096071866 -6.0949417863260509 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak11";
	rename -uid "82AEC10C-497A-C6C2-D693-E5A873AF2301";
	setAttr ".uopa" yes;
	setAttr -s 41 ".tk";
	setAttr ".tk[122]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[123]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[124]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[125]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[126]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[127]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[128]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[129]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[130]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[131]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[132]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[133]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[134]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[135]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[136]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[137]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[138]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[139]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[140]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[141]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[142]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[143]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[144]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[145]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[146]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[147]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[148]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[149]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[150]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[151]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[152]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[153]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[154]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[155]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[156]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[157]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[158]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[159]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[160]" -type "float3" 0 0.18965945 0 ;
	setAttr ".tk[161]" -type "float3" 0 0.18965945 0 ;
createNode polyExtrudeFace -n "polyExtrudeFace11";
	rename -uid "C5F6C4E3-485C-4126-A331-95BE49A1960B";
	setAttr ".ics" -type "componentList" 40 "f[100]" "f[102]" "f[104]" "f[106]" "f[108]" "f[110]" "f[112]" "f[114]" "f[116]" "f[118]" "f[120]" "f[122]" "f[124]" "f[126]" "f[128]" "f[130]" "f[132]" "f[134]" "f[136]" "f[138]" "f[180]" "f[182]" "f[184]" "f[186]" "f[188]" "f[190]" "f[192]" "f[194]" "f[196]" "f[198]" "f[200]" "f[202]" "f[204]" "f[206]" "f[208]" "f[210]" "f[212]" "f[214]" "f[216]" "f[218]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.1697472 6.5072556 -8.3852749 ;
	setAttr ".rs" 57806;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -3.4600809816007292 6.3193831122835782 -10.675608322905013 ;
	setAttr ".cbx" -type "double3" 1.120586443031216 6.6951281703432706 -6.0949417863260509 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak12";
	rename -uid "245A637F-4A42-5713-C73E-EE8D4473800B";
	setAttr ".uopa" yes;
	setAttr -s 100 ".tk";
	setAttr ".tk[24]" -type "float3" -2.220446e-16 0 0 ;
	setAttr ".tk[30]" -type "float3" 0 0 -9.3132257e-10 ;
	setAttr ".tk[34]" -type "float3" -2.220446e-16 0 0 ;
	setAttr ".tk[90]" -type "float3" -2.220446e-16 0 0 ;
	setAttr ".tk[102]" -type "float3" 0 0 -9.3132257e-10 ;
	setAttr ".tk[110]" -type "float3" -2.220446e-16 0 0 ;
	setAttr ".tk[130]" -type "float3" -2.220446e-16 0 0 ;
	setAttr ".tk[142]" -type "float3" 0 0 -9.3132257e-10 ;
	setAttr ".tk[150]" -type "float3" -2.220446e-16 0 0 ;
	setAttr ".tk[162]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[163]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[164]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[165]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[166]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[167]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[168]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[169]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[170]" -type "float3" -2.220446e-16 0.10250651 0 ;
	setAttr ".tk[171]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[172]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[173]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[174]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[175]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[176]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[177]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[178]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[179]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[180]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[181]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[182]" -type "float3" 0 0.10250651 -9.3132257e-10 ;
	setAttr ".tk[183]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[184]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[185]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[186]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[187]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[188]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[189]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[190]" -type "float3" -2.220446e-16 0.10250651 0 ;
	setAttr ".tk[191]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[192]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[193]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[194]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[195]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[196]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[197]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[198]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[199]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[200]" -type "float3" 0 0.10250651 0 ;
	setAttr ".tk[201]" -type "float3" 0 0.10250651 0 ;
createNode polySoftEdge -n "polySoftEdge2";
	rename -uid "F8AF4B2A-4E12-A982-C490-06AA0C0D5592";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[0:579]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".a" 180;
createNode polyTweak -n "polyTweak13";
	rename -uid "ACA15053-46BF-3502-1F36-B5A08A47E63D";
	setAttr ".uopa" yes;
	setAttr -s 82 ".tk";
	setAttr ".tk[202]" -type "float3" 0.040703151 0 -0.013225241 ;
	setAttr ".tk[203]" -type "float3" 0.034624167 0 -0.025155913 ;
	setAttr ".tk[204]" -type "float3" 0.034624167 0 -0.025155913 ;
	setAttr ".tk[205]" -type "float3" 0.040703151 0 -0.013225241 ;
	setAttr ".tk[206]" -type "float3" 0.02515593 0 -0.034624141 ;
	setAttr ".tk[207]" -type "float3" 0.02515593 0 -0.034624141 ;
	setAttr ".tk[208]" -type "float3" 0.013225252 0 -0.040703155 ;
	setAttr ".tk[209]" -type "float3" 0.013225252 0 -0.040703155 ;
	setAttr ".tk[210]" -type "float3" -5.2939559e-23 0 -0.042797782 ;
	setAttr ".tk[211]" -type "float3" -5.2939559e-23 0 -0.042797782 ;
	setAttr ".tk[212]" -type "float3" -0.013225234 0 -0.040703155 ;
	setAttr ".tk[213]" -type "float3" -0.013225234 0 -0.040703155 ;
	setAttr ".tk[214]" -type "float3" -0.025155906 0 -0.03462413 ;
	setAttr ".tk[215]" -type "float3" -0.025155906 0 -0.03462413 ;
	setAttr ".tk[216]" -type "float3" -0.034624137 0 -0.025155913 ;
	setAttr ".tk[217]" -type "float3" -0.034624137 0 -0.025155913 ;
	setAttr ".tk[218]" -type "float3" -0.040703099 0 -0.013225241 ;
	setAttr ".tk[219]" -type "float3" -0.040703099 0 -0.013225241 ;
	setAttr ".tk[220]" -type "float3" -0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[221]" -type "float3" -0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[222]" -type "float3" -0.040703099 0 0.013225264 ;
	setAttr ".tk[223]" -type "float3" -0.040703099 0 0.013225264 ;
	setAttr ".tk[224]" -type "float3" -0.034624137 0 0.025155924 ;
	setAttr ".tk[225]" -type "float3" -0.034624137 0 0.025155924 ;
	setAttr ".tk[226]" -type "float3" -0.025155894 0 0.034624141 ;
	setAttr ".tk[227]" -type "float3" -0.025155894 0 0.034624141 ;
	setAttr ".tk[228]" -type "float3" -0.013225234 0 0.04070311 ;
	setAttr ".tk[229]" -type "float3" -0.013225234 0 0.04070311 ;
	setAttr ".tk[230]" -type "float3" -5.2939559e-23 0 0.042797782 ;
	setAttr ".tk[231]" -type "float3" -5.2939559e-23 0 0.042797782 ;
	setAttr ".tk[232]" -type "float3" 0.013225246 0 0.04070311 ;
	setAttr ".tk[233]" -type "float3" 0.013225246 0 0.04070311 ;
	setAttr ".tk[234]" -type "float3" 0.025155913 0 0.034624141 ;
	setAttr ".tk[235]" -type "float3" 0.025155913 0 0.034624141 ;
	setAttr ".tk[236]" -type "float3" 0.034624144 0 0.025155924 ;
	setAttr ".tk[237]" -type "float3" 0.034624144 0 0.025155924 ;
	setAttr ".tk[238]" -type "float3" 0.040703118 0 0.013225248 ;
	setAttr ".tk[239]" -type "float3" 0.040703118 0 0.013225248 ;
	setAttr ".tk[240]" -type "float3" 0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[241]" -type "float3" 0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[242]" -type "float3" 0.040703151 0 -0.013225241 ;
	setAttr ".tk[243]" -type "float3" 0.034624167 0 -0.025155913 ;
	setAttr ".tk[244]" -type "float3" 0.034624167 0 -0.025155913 ;
	setAttr ".tk[245]" -type "float3" 0.040703151 0 -0.013225241 ;
	setAttr ".tk[246]" -type "float3" 0.02515593 0 -0.034624141 ;
	setAttr ".tk[247]" -type "float3" 0.02515593 0 -0.034624141 ;
	setAttr ".tk[248]" -type "float3" 0.013225252 0 -0.040703155 ;
	setAttr ".tk[249]" -type "float3" 0.013225252 0 -0.040703155 ;
	setAttr ".tk[250]" -type "float3" -5.2939559e-23 0 -0.042797782 ;
	setAttr ".tk[251]" -type "float3" -5.2939559e-23 0 -0.042797782 ;
	setAttr ".tk[252]" -type "float3" -0.013225234 0 -0.040703155 ;
	setAttr ".tk[253]" -type "float3" -0.013225234 0 -0.040703155 ;
	setAttr ".tk[254]" -type "float3" -0.025155906 0 -0.03462413 ;
	setAttr ".tk[255]" -type "float3" -0.025155906 0 -0.03462413 ;
	setAttr ".tk[256]" -type "float3" -0.034624137 0 -0.025155913 ;
	setAttr ".tk[257]" -type "float3" -0.034624137 0 -0.025155913 ;
	setAttr ".tk[258]" -type "float3" -0.040703099 0 -0.013225241 ;
	setAttr ".tk[259]" -type "float3" -0.040703099 0 -0.013225241 ;
	setAttr ".tk[260]" -type "float3" -0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[261]" -type "float3" -0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[262]" -type "float3" -0.040703099 0 0.013225264 ;
	setAttr ".tk[263]" -type "float3" -0.040703099 0 0.013225264 ;
	setAttr ".tk[264]" -type "float3" -0.034624137 0 0.025155924 ;
	setAttr ".tk[265]" -type "float3" -0.034624137 0 0.025155924 ;
	setAttr ".tk[266]" -type "float3" -0.025155894 0 0.034624141 ;
	setAttr ".tk[267]" -type "float3" -0.025155894 0 0.034624141 ;
	setAttr ".tk[268]" -type "float3" -0.013225234 0 0.04070311 ;
	setAttr ".tk[269]" -type "float3" -0.013225234 0 0.04070311 ;
	setAttr ".tk[270]" -type "float3" -5.2939559e-23 0 0.042797782 ;
	setAttr ".tk[271]" -type "float3" -5.2939559e-23 0 0.042797782 ;
	setAttr ".tk[272]" -type "float3" 0.013225246 0 0.04070311 ;
	setAttr ".tk[273]" -type "float3" 0.013225246 0 0.04070311 ;
	setAttr ".tk[274]" -type "float3" 0.025155913 0 0.034624141 ;
	setAttr ".tk[275]" -type "float3" 0.025155913 0 0.034624141 ;
	setAttr ".tk[276]" -type "float3" 0.034624144 0 0.025155924 ;
	setAttr ".tk[277]" -type "float3" 0.034624144 0 0.025155924 ;
	setAttr ".tk[278]" -type "float3" 0.040703118 0 0.013225248 ;
	setAttr ".tk[279]" -type "float3" 0.040703118 0 0.013225248 ;
	setAttr ".tk[280]" -type "float3" 0.0427978 0 1.2445797e-08 ;
	setAttr ".tk[281]" -type "float3" 0.0427978 0 1.2445797e-08 ;
createNode polySoftEdge -n "polySoftEdge3";
	rename -uid "461082B6-4B12-C603-47C6-1D933D71BFE3";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 76 "e[382]" "e[386]" "e[389]" "e[392]" "e[394]" "e[397]" "e[399]" "e[402]" "e[404]" "e[407]" "e[409]" "e[412]" "e[414]" "e[417]" "e[419]" "e[422]" "e[424]" "e[427]" "e[429]" "e[432]" "e[434]" "e[437]" "e[439]" "e[442]" "e[444]" "e[447]" "e[449]" "e[452]" "e[454]" "e[457]" "e[459]" "e[462]" "e[464]" "e[467]" "e[469]" "e[472]" "e[474]" "e[477:479]" "e[482]" "e[486]" "e[489]" "e[492]" "e[494]" "e[497]" "e[499]" "e[502]" "e[504]" "e[507]" "e[509]" "e[512]" "e[514]" "e[517]" "e[519]" "e[522]" "e[524]" "e[527]" "e[529]" "e[532]" "e[534]" "e[537]" "e[539]" "e[542]" "e[544]" "e[547]" "e[549]" "e[552]" "e[554]" "e[557]" "e[559]" "e[562]" "e[564]" "e[567]" "e[569]" "e[572]" "e[574]" "e[577:579]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".a" 0;
createNode polySoftEdge -n "polySoftEdge4";
	rename -uid "9632832E-4FCD-F2A4-0601-8288B8FAD22A";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 20 "e[304]" "e[309]" "e[313]" "e[317]" "e[321]" "e[325]" "e[329]" "e[333]" "e[337]" "e[341]" "e[345]" "e[349]" "e[353]" "e[357]" "e[361]" "e[365]" "e[369]" "e[373]" "e[377]" "e[379]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".a" 0;
createNode polySoftEdge -n "polySoftEdge5";
	rename -uid "59D02514-43C0-A40C-859F-179AECB41C75";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 20 "e[102]" "e[106]" "e[109]" "e[112]" "e[115]" "e[118]" "e[121]" "e[124]" "e[127]" "e[130]" "e[133]" "e[136]" "e[139]" "e[142]" "e[145]" "e[148]" "e[151]" "e[154]" "e[157]" "e[159]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".a" 180;
createNode polySoftEdge -n "polySoftEdge6";
	rename -uid "51D093A3-4859-5032-C720-6599FCE7BD7B";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[0:19]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".a" 0;
createNode polyPlane -n "polyPlane1";
	rename -uid "217FAC55-4D08-F83F-7FA3-C1B605035A13";
	setAttr ".sw" 3;
	setAttr ".sh" 3;
	setAttr ".cuv" 2;
createNode polyCircularize -n "polyCircularize1";
	rename -uid "BFEF24D7-410A-5263-03B0-08BFE1258D00";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "vtx[*]";
	setAttr ".ix" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 -5.3748902785619865 1;
	setAttr ".nor" 1;
createNode polyExtrudeFace -n "polyExtrudeFace12";
	rename -uid "48BDE801-4A3E-86B2-20C0-E488FA30EC8F";
	setAttr ".ics" -type "componentList" 1 "f[0:8]";
	setAttr ".ix" -type "matrix" 0.1622102712794895 0 0 0 0 0.0032240473128539947 0.16217822797000236 0
		 0 -0.16217822797000236 0.0032240473128539947 0 -1.3168490236034978 6.0025569759811077 -6.1446461094808891 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" -1.316849 6.0025573 -6.1446462 ;
	setAttr ".rs" 39860;
	setAttr ".d" 25;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.4088324334392639 5.9105918817126204 -6.1464743500287105 ;
	setAttr ".cbx" -type "double3" -1.2248656040992461 6.0945223795800159 -6.14281787508245 ;
createNode polyAutoProj -n "polyAutoProj2";
	rename -uid "DAD0391A-41D8-CCE2-707A-88B1CD4B7082";
	setAttr ".cch" yes;
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:299]";
	setAttr ".ix" -type "matrix" 1.8623820897866654 0 0 0 0 1 0 0 0 0 1.8623820897866654 0
		 -1.1697466032450192 3.7612652457674649 -8.3852743885757945 1;
	setAttr ".s" -type "double3" 5.6290588284315302 5.6290588284315302 5.6290588284315302 ;
	setAttr ".ps" 0.20000000298023224;
	setAttr ".dl" yes;
createNode polyAutoProj -n "polyAutoProj3";
	rename -uid "02936B33-4F10-C860-E314-F29931D8F7FD";
	setAttr ".cch" yes;
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:317]";
	setAttr ".ix" -type "matrix" -0.089545539002664321 -0.1352277401242305 0.0026882808970598048 0
		 -6.4832248081865519e-16 0.003224047312853833 0.16217822797000242 0 -0.1635834779285727 0.10827944036553649 -0.0021525579796846154 0
		 -1.3565935602319146 6.0682678585330407 -6.2580169732590889 1;
	setAttr ".s" -type "double3" 5.6290588284315302 5.6290588284315302 5.6290588284315302 ;
	setAttr ".ps" 0.20000000298023224;
	setAttr ".dl" yes;
createNode polyTweakUV -n "polyTweakUV1";
	rename -uid "CA5E235E-482E-1F5C-9043-888A224D6FA7";
	setAttr ".uopa" yes;
	setAttr -s 514 ".uvtk";
	setAttr ".uvtk[0:249]" -type "float2" -0.50732541 0.13747144 -0.51291239
		 0.13747132 -0.51313478 0.13024467 -0.50754917 0.13016099 -0.51437306 0.10371333 -0.50879413
		 0.1034528 -0.5008741 0.13747132 -0.50110078 0.12996894 -0.51631957 0.088531241 -0.51077861
		 0.087830946 -0.50234997 0.1031518 -0.49528718 0.13747144 -0.49551749 0.12972033 -0.51428401
		 0.078927621 -0.50892103 0.080486521 -0.50437844 0.087021872 -0.4967671 0.10289133
		 -0.49206156 0.13747144 -0.4922955 0.12948132 -0.49260718 0.069892168 -0.49156082
		 0.075378224 -0.5027262 0.082287118 -0.49883348 0.086321339 -0.49354166 0.10274065
		 -0.45743138 0.065669358 -0.45676887 0.071214855 -0.49035197 0.081715211 -0.49735928
		 0.083847091 -0.40737796 0.065281093 -0.40734082 0.070865929 -0.45600384 0.077620611
		 -0.48930496 0.087205276 -0.35021591 0.076348528 -0.3512941 0.08182846 -0.40729797
		 0.077316925 -0.45534122 0.083170041 -0.29421079 0.10511893 -0.29679102 0.11007231
		 -0.35253984 0.088158354 -0.40726095 0.082905814 -0.48869991 0.090377018 -0.4549582
		 0.086376175 -0.24787652 0.15624061 -0.25204575 0.1599569 -0.29977143 0.11579365 -0.35361916
		 0.09364216 -0.21784574 0.23135802 -0.22304553 0.23339614 -0.25686163 0.16424933 -0.30235374
		 0.12075049 -0.20032427 0.32255328 -0.20581061 0.32359827 -0.22905201 0.23575023 -0.26103395
		 0.16796806 -0.18842116 0.42174286 -0.19396642 0.42240721 -0.21214813 0.32480496 -0.23425564
		 0.23778984 -0.18579665 0.52179766 -0.19137961 0.52194208 -0.20037204 0.4231745 -0.21763825
		 0.32585067 -0.2067388 0.61541837 -0.21218547 0.61418384 -0.19782895 0.52210867 -0.20592129
		 0.42383933 -0.2606352 0.69437975 -0.26522684 0.69120067 -0.21847734 0.6127575 -0.20341602
		 0.52225322 -0.22081035 0.32645452 -0.20912749 0.42422307 -0.3314392 0.75153381 -0.33492953
		 0.74717408 -0.27053106 0.68752795 -0.223928 0.61152226 -0.39790958 0.78327823 -0.4003002
		 0.7782312 -0.33896142 0.74213749 -0.27512604 0.68434662 -0.44887978 0.79378372 -0.44997966
		 0.78830832 -0.40306169 0.77240032 -0.34245431 0.73777461 -0.48147678 0.79458565 -0.48159039
		 0.789002 -0.45125014 0.78198284 -0.40545392 0.76734942 -0.49492085 0.79441351 -0.49484736
		 0.78882939 -0.4817214 0.78255159 -0.45235097 0.77650368 -0.50527281 0.78115684 -0.49990904
		 0.77960199 -0.49476236 0.78237802 -0.48183519 0.77696413 -0.50470102 0.75560844 -0.49912101
		 0.75583261 -0.49371231 0.77780575 -0.50479794 0.7168439 -0.4992134 0.71683109 -0.49267423
		 0.75609177 -0.50548232 0.66942626 -0.4998982 0.66934586 -0.49276137 0.71681648 -0.48834473
		 0.77624947 -0.48709017 0.75631577 -0.49344695 0.66925305 -0.48717296 0.71680343 -0.48785895
		 0.66917205 -0.48386383 0.75644559 -0.48394406 0.71679622 -0.48463035 0.66912574 0.14842775
		 0.12657613 0.1428445 0.12632746 0.14406584 0.10023451 0.14964882 0.10049516 0.14819866
		 0.1342538 0.14261167 0.13425374 0.13639601 0.12613553 0.13762172 0.099933565 0.14605059
		 0.084611461 0.15159537 0.085312232 0.15164982 0.1268152 0.15287425 0.10064602 0.13616036
		 0.1342538 0.15142426 0.13425374 0.13081032 0.12605178 0.13204281 0.099673152 0.13965012
		 0.083802626 0.14419326 0.077272937 0.14956011 0.075712964 0.13057338 0.13425374 0.13410924
		 0.08310239 0.13799849 0.079073653 0.12684429 0.072174788 0.12789157 0.066684902 0.13263561
		 0.080632553 0.1256357 0.078511938 0.092053443 0.068011522 0.092716381 0.062462147
		 0.12458932 0.08399801 0.091288492 0.074417353 0.042626921 0.067662776 0.042664144
		 0.062074121 0.12849656 0.063513279 0.09309943 0.059255954 0.09062624 0.079963014
		 0.042584259 0.074113965 -0.013416838 0.078624949 -0.014495801 0.073141336 0.042547185
		 0.079698727 -0.012170877 0.084954903 -0.067916125 0.10686737 -0.070498168 0.10191077
		 -0.011092644 0.090434894 -0.064935476 0.11258882 -0.11265736 0.1567488 -0.11682942
		 0.15303001 -0.06235522 0.11754215 -0.10784116 0.16104129 -0.14165488 0.23018381 -0.14685816
		 0.2281442 -0.10367193 0.16475728 -0.13564831 0.23253784 -0.158889 0.32038331 -0.16437915
		 0.31933773 -0.13044828 0.23457578 -0.15255156 0.32159019 -0.17073289 0.4191913 -0.17628199
		 0.41852665 -0.14706498 0.32263476 -0.16432741 0.41995853 -0.17331967 0.51872474 -0.17890647
		 0.5185805 -0.16755107 0.31873322 -0.17948797 0.41814208 -0.15878186 0.42062271 -0.16687053
		 0.51889139 -0.15251428 0.61096305 -0.15796468 0.61219853 -0.16128734 0.51903558 -0.14622235
		 0.60953671 -0.099475026 0.68797487 -0.10406991 0.69115621 -0.1407758 0.60830206 -0.094170928
		 0.68430203 -0.029775102 0.74394518 -0.033267844 0.74830788 -0.089579433 0.68112284
		 -0.025743339 0.73890859 0.035592679 0.77500051 0.033200432 0.78005123 -0.022253305
		 0.73454851 0.038354013 0.76916975 0.085268937 0.78507656 0.084168129 0.79055566 0.040744323
		 0.76412231 0.086539276 0.77875113 0.11687694 0.78576976 0.11676328 0.79135734 0.087638862
		 0.77327579 0.11700799 0.77931958 0.13013346 0.78559726 0.13020685 0.79118538 0.11712122
		 0.77373588 0.13004838 0.77914613 0.13518128 0.77638018 0.14054872 0.77793646 0.11669742
		 0.79458565 0.13024919 0.79441398 0.12997459 0.77356178 0.13439259 0.75261551 0.13997656
		 0.75239152 0.13448492 0.71361345 0.14007336 0.71362644 0.12794599 0.75287479 0.12803318
		 0.71359891 0.13516986 0.66612804 0.14075783 0.6662088 0.1432029 0.75226206 0.14330237
		 0.71363401 0.12236571 0.75309891 0.1224484 0.71358615 0.12871878 0.66603512 0.14398651
		 0.6662553 0.12313464 0.66595477 -0.52016169 0.062100884 -0.5202468 0.055649739 -0.52131063
		 0.051087666 -0.51511389 0.052883726 -0.52234918 0.029378343 -0.51590264 0.029119063
		 -0.52667469 0.049532939 -0.52792948 0.029602516 -0.43448037 0.049173702 -0.42889285
		 0.049059916 -0.42906648 0.062100884 -0.43465447 0.062027629 -0.43770874 0.049239267
		 -0.43788302 0.061984893 -0.48936951 0.041253377 -0.48614728 0.046842206 -0.49424332
		 0.046121825 -0.49495357 0.038024414 -0.48615158 0.053293448 -0.49424785 0.054004114
		 -0.50212514 0.046117175 -0.50140488 0.03802048 -0.48938024 0.058878597;
	setAttr ".uvtk[250:499]" -0.49496818 0.062100884 -0.50212985 0.053999346 -0.51022142
		 0.046827901 -0.50699282 0.041242827 -0.50141931 0.06209695 -0.51022553 0.053279083
		 -0.50700343 0.058867987 -0.47803342 0.041249979 -0.47244644 0.038024414 -0.47316188
		 0.046121527 -0.48125899 0.046836961 -0.46599513 0.038024414 -0.4652797 0.046121527
		 -0.47316188 0.054003697 -0.48125899 0.053288262 -0.46040821 0.041249979 -0.45718259
		 0.046836961 -0.4652797 0.054003697 -0.47244644 0.062100884 -0.47803342 0.058875259
		 -0.45718259 0.053288262 -0.46599513 0.062100884 -0.46040815 0.058875259 -0.59263653
		 0.79149133 -0.59822541 0.79458565 -0.59822541 0.77041823 -0.59263653 0.76981455 -0.6046766
		 0.79458195 -0.6046766 0.77041763 -0.59822541 0.7350207 -0.59263653 0.73463869 -0.61026168
		 0.7914812 -0.61026168 0.76981264 -0.6046766 0.73502046 -0.59822541 0.68460661 -0.59263653
		 0.68458527 -0.6046766 0.68460685 -0.59822541 0.62680107 -0.59263653 0.62742335 -0.61026168
		 0.73463744 -0.61026168 0.68458521 -0.6046766 0.62680197 -0.59822541 0.5699293 -0.59263653
		 0.57141811 -0.61026168 0.62742525 -0.6046766 0.56993133 -0.59822541 0.52267832 -0.59263653
		 0.52508378 -0.61026168 0.57142287 -0.6046766 0.52268136 -0.61026168 0.52509159 -0.56934416
		 0.66674238 -0.57493305 0.66875643 -0.57493305 0.60165155 -0.56934416 0.60027212 -0.56934416
		 0.7375465 -0.57493305 0.74019599 -0.58138424 0.66875392 -0.58138424 0.60164976 -0.57493305
		 0.54993671 -0.56934416 0.54930192 -0.58138424 0.74019259 -0.58696938 0.66673577 -0.58696938
		 0.60026747 -0.58138424 0.549936 -0.57493305 0.51677054 -0.56934416 0.51670486 -0.57493305
		 0.79458565 -0.58138424 0.79458171 -0.58696938 0.73753786 -0.58696938 0.54929984 -0.58138424
		 0.51677048 -0.57493305 0.50321871 -0.56934416 0.50326079 -0.58696938 0.51670468 -0.58138424
		 0.50321877 -0.57493305 0.4898138 -0.56934416 0.49290884 -0.58138424 0.48981792 -0.58696938
		 0.50326109 -0.58696938 0.49291921 -0.62865937 0.32672083 -0.62307429 0.32633793 -0.62307429
		 0.37441814 -0.62865937 0.37443954 -0.62307429 0.42805994 -0.62865937 0.42743659 -0.63511056
		 0.32672137 -0.63511056 0.37443954 -0.62307429 0.47932541 -0.62865937 0.47783357 -0.63511056
		 0.42743582 -0.63511056 0.29297978 -0.62865937 0.29297918 -0.64069945 0.32633913 -0.64069945
		 0.3744182 -0.62307429 0.5206452 -0.62865937 0.51823491 -0.63511056 0.47783196 -0.64069945
		 0.42805797 -0.63511056 0.28742409 -0.62865937 0.28742033 -0.64069945 0.2923761 -0.63511056
		 0.51823199 -0.64069945 0.47932059 -0.63511056 0.286053 -0.62865937 0.28604913 -0.62307429
		 0.28431976 -0.62307429 0.29237419 -0.64069945 0.28432977 -0.64069945 0.52063733 -0.62307429
		 0.28284556 -0.64069945 0.28285617 -0.6215139 0.64436954 -0.61592883 0.64235157 -0.61592883
		 0.70535117 -0.6215139 0.70673329 -0.6215139 0.57767797 -0.61592883 0.57502335 -0.61592883
		 0.75224829 -0.6215139 0.75288421 -0.62796515 0.64437181 -0.62796515 0.70673484 -0.6215139
		 0.52697432 -0.61592883 0.52382529 -0.62796515 0.57768106 -0.61592883 0.78173256 -0.6215139
		 0.78179806 -0.62796515 0.75288469 -0.63355404 0.64235777 -0.63355404 0.70535535 -0.62796515
		 0.52697819 -0.63355404 0.57503164 -0.62796515 0.78179795 -0.63355404 0.7522499 -0.63355404
		 0.52383524 -0.6215139 0.79454368 -0.62796515 0.79454345 -0.63355404 0.78173226 -0.63355404
		 0.79458565 -0.45217836 0.046831716 -0.45222104 0.041246701 -0.44587672 0.041246701
		 -0.44277549 0.046831716 -0.45229435 0.038024414 -0.45124424 0.038024414 -0.45217818
		 0.053282958 -0.44277132 0.053282958 -0.45222026 0.058871981 -0.44586623 0.058871981
		 -0.45229411 0.062100884 -0.45123029 0.062100884 -0.55572611 0.34785116 -0.56131315
		 0.34785122 -0.56112134 0.3405776 -0.55553496 0.34062451 -0.5677644 0.34785122 -0.56757039
		 0.34041262 -0.56112283 0.31424356 -0.55553395 0.31409323 -0.56757408 0.31424338 -0.56112283
		 0.29931498 -0.55553395 0.29891109 -0.56757408 0.29931456 -0.56112283 0.28840804 -0.55553395
		 0.28930742 -0.57315916 0.31409264 -0.57315916 0.29890972 -0.56757408 0.28840911 -0.57315916
		 0.2893104 -0.52275944 0.79244155 -0.52834833 0.79458565 -0.52834833 0.71850002 -0.52275944
		 0.7173242 -0.53479952 0.79458326 -0.53479952 0.71849889 -0.52834833 0.62673169 -0.52275944
		 0.62612891 -0.54038465 0.79243451 -0.54038465 0.71732026 -0.53479952 0.62673128 -0.52834833
		 0.52732253 -0.52275944 0.52693933 -0.54038465 0.62612683 -0.53479952 0.52732247 -0.52834833
		 0.4269678 -0.52275944 0.42688447 -0.53479952 0.42696798 -0.52834833 0.33255154 -0.52275944
		 0.33326375 -0.54038465 0.5269379 -0.54038465 0.426884 -0.53479952 0.33255273 -0.52834833
		 0.25246796 -0.52275944 0.25430226 -0.54038465 0.33326602 -0.54038465 0.2543084 -0.53479952
		 0.25247052 -0.60056084 0.51860052 -0.60614973 0.51949811 -0.60614973 0.49292308 -0.60056084
		 0.49305218 -0.61260098 0.5194968 -0.61260098 0.49292344 -0.60614973 0.45429534 -0.60056084
		 0.45428765 -0.61818606 0.51859772 -0.61818606 0.49305284 -0.61260098 0.45429534 -0.60614973
		 0.40691692 -0.60056084 0.40686995 -0.61260098 0.40691656 -0.5384028 0.23246321 -0.53281778
		 0.23231259 -0.53281778 0.24888262 -0.5384028 0.24928734 -0.54485399 0.23246333 -0.54485399
		 0.24928787 -0.54485559 0.20588747 -0.53840643 0.20572248 -0.55044287 0.23231307 -0.55044287
		 0.24888381 -0.54505873 0.19773242 -0.53860748 0.19773242 -0.55044198 0.20593438 -0.55064571
		 0.19773242 -0.55163676 0.35317981 -0.5460518 0.35103142 -0.5460518 0.42085308 -0.55163676
		 0.42203122 -0.5460518 0.50891411 -0.55163676 0.50951791 -0.55808806 0.35318232 -0.55808806
		 0.42203248 -0.55808806 0.50951856 -0.56367695 0.35103828 -0.56367695 0.42085671 -0.55163676
		 0.60728651 -0.55808806 0.60728687 -0.56367695 0.50891572 -0.55163676 0.70539981 -0.55808806
		 0.70539993 -0.56367695 0.60690361 -0.5460518 0.60690266 -0.5460518 0.7053166 -0.55163676
		 0.79387164 -0.55808806 0.79387075 -0.56367695 0.7053166 -0.5460518 0.79458565 -0.56367695
		 0.79458302;
	setAttr ".uvtk[500:513]" -0.58363241 0.38040882 -0.57804745 0.37950999 -0.57804745
		 0.39944369 -0.58363241 0.39931381 -0.59008366 0.38040978 -0.59008366 0.39931345 -0.58363241
		 0.43896317 -0.59008366 0.438963 -0.59567255 0.37951249 -0.59567255 0.39944291 -0.58363241
		 0.48663372 -0.59008366 0.48663336 -0.59567255 0.43895566 -0.59567255 0.48658711;
createNode polyTweakUV -n "polyTweakUV2";
	rename -uid "9B3E7497-49EB-51A1-B50A-599FF4041F6E";
	setAttr ".uopa" yes;
	setAttr -s 534 ".uvtk";
	setAttr ".uvtk[0:249]" -type "float2" 0.056538098 0.021300077 0.051072109
		 0.021300077 0.048423816 -0.048465773 0.055145793 -0.048465773 0.046734322 0.021300077
		 0.043089259 -0.048465773 0.062597148 0.021300077 0.062597148 -0.048465773 0.068656199
		 0.021300077 0.070048504 -0.048465773 0.074122183 0.021300077 0.076770477 -0.048465773
		 0.078459971 0.021300077 0.082105033 -0.048465773 0.036678243 -0.049285844 0.031212319
		 -0.049285844 0.032604624 -0.11905163 0.039326597 -0.11905163 0.025153268 -0.049285844
		 0.025153268 -0.11905163 0.041016091 -0.049285844 0.044661094 -0.11905163 0.019094218
		 -0.049285844 0.017701913 -0.11905163 0.013628233 -0.049285844 0.010979939 -0.11905163
		 0.0092904456 -0.049285844 0.0056453831 -0.11905163 0.19931108 -0.043802753 0.20542511
		 -0.043802753 0.20356852 0.021300077 0.19833502 0.021300077 0.19931108 -0.045441553
		 0.20542511 -0.045441553 0.2102772 -0.043802753 0.20772186 0.021300077 0.19253367
		 -0.043802753 0.19253367 0.021300077 0.19253367 -0.045441553 0.19931108 -0.049160287
		 0.20542511 -0.049160287 0.2102772 -0.045441553 0.18575627 -0.043802753 0.18673232
		 0.021300077 0.18575627 -0.045441553 0.19253367 -0.049160287 0.19931108 -0.051170215
		 0.20542511 -0.051170215 0.2102772 -0.049160287 0.17964223 -0.043802753 0.18149883
		 0.021300077 0.17964223 -0.045441553 0.18575627 -0.049160287 0.19253367 -0.051170215
		 0.2102772 -0.051170215 0.17479014 -0.043802753 0.17734554 0.021300077 0.17479014
		 -0.045441553 0.17964223 -0.049160287 0.18575627 -0.051170215 0.17479014 -0.049160287
		 0.17964223 -0.051170215 0.17479014 -0.051170215 0.11553609 -0.043802753 0.12165014
		 -0.043802753 0.1226262 0.021300077 0.1173927 0.021300077 0.11553609 -0.045441553
		 0.12165014 -0.045441553 0.12842757 -0.043802753 0.12842757 0.021300077 0.110684 -0.043802753
		 0.11323943 0.021300077 0.110684 -0.045441553 0.11553609 -0.049160287 0.12165014 -0.049160287
		 0.12842757 -0.045441553 0.13520497 -0.043802753 0.13422891 0.021300077 0.110684 -0.049160287
		 0.11553609 -0.051170215 0.12165014 -0.051170215 0.12842757 -0.049160287 0.13520497
		 -0.045441553 0.14131901 -0.043802753 0.13946238 0.021300077 0.110684 -0.051170215
		 0.12842757 -0.051170215 0.13520497 -0.049160287 0.14131901 -0.045441553 0.14617109
		 -0.043802753 0.14361566 0.021300077 0.13520497 -0.051170215 0.14131901 -0.049160287
		 0.14617109 -0.045441553 0.14131901 -0.051170215 0.14617109 -0.049160287 0.14617109
		 -0.051170215 0.10773145 -0.11519086 0.10773145 -0.10823498 0.10609268 -0.10823498
		 0.10609268 -0.11519086 0.10773145 -0.10271472 0.10609268 -0.10271472 0.10773145 -0.12290149
		 0.10609268 -0.12290149 0.10773145 -0.13061218 0.10609268 -0.13061218 0.10773145 -0.13756807
		 0.10609268 -0.13756807 0.10773145 -0.14308827 0.10609268 -0.14308827 0.10452818 -0.13756807
		 0.10452818 -0.13061218 0.10288935 -0.13061218 0.10288935 -0.13756807 0.10452818 -0.12290149
		 0.10288935 -0.12290149 0.10452818 -0.14308827 0.10288935 -0.14308827 0.10452818 -0.1151908
		 0.10288935 -0.1151908 0.10452818 -0.10823498 0.10288935 -0.10823498 0.10452818 -0.10271472
		 0.10288935 -0.10271472 0.05327528 -0.13192825 0.05327528 -0.12520629 0.049556542
		 -0.12520629 0.049556542 -0.13192825 0.05327528 -0.11987167 0.049556542 -0.11987167
		 0.05327528 -0.13937958 0.049556542 -0.13937958 0.05327528 -0.14683096 0.049556542
		 -0.14683096 0.05327528 -0.1535529 0.049556542 -0.1535529 0.05327528 -0.15888746 0.049556542
		 -0.15888746 0.048069943 -0.1535529 0.048069943 -0.14683102 0.044351209 -0.14683102
		 0.044351209 -0.1535529 0.048069943 -0.13937964 0.044351209 -0.13937964 0.048069943
		 -0.15888746 0.044351209 -0.15888746 0.048069943 -0.13192825 0.044351209 -0.13192825
		 0.048069943 -0.12520629 0.044351209 -0.12520629 0.048069943 -0.11987173 0.044351209
		 -0.11987173 0.10132485 -0.11519086 0.10132485 -0.10823498 0.099314921 -0.10823498
		 0.099314921 -0.11519086 0.10132485 -0.10271472 0.099314921 -0.10271472 0.10132485
		 -0.12290149 0.099314921 -0.12290149 0.10132485 -0.13061218 0.099314921 -0.13061218
		 0.10132485 -0.13756807 0.099314921 -0.13756807 0.10132485 -0.14308827 0.099314921
		 -0.14308827 0.097721152 -0.13756807 0.097721152 -0.13061224 0.095711224 -0.13061224
		 0.095711224 -0.13756807 0.097721152 -0.12290149 0.095711224 -0.12290149 0.097721152
		 -0.14308833 0.095711224 -0.14308833 0.097721152 -0.11519086 0.095711224 -0.11519086
		 0.097721152 -0.10823498 0.095711224 -0.10823498 0.097721152 -0.10271472 0.095711224
		 -0.10271472 0.058647089 -0.12795419 0.055862002 -0.13342015 0.074509911 -0.13947923
		 0.054902367 -0.13947923 0.062984876 -0.12361639 0.055862062 -0.14553832 0.068450861
		 -0.1208313 0.058647089 -0.15100418 0.074509911 -0.11987167 0.062984876 -0.15534206
		 0.080568962 -0.1208313 0.068450861 -0.15812702 0.086034887 -0.12361639 0.074509911
		 -0.15908672 0.090372734 -0.12795419 0.080568962 -0.15812702 0.093157761 -0.13342015
		 0.086034887 -0.15534206 0.094117396 -0.13947923 0.090372734 -0.15100418 0.093157761
		 -0.14553832 0.0065641887 -0.14444672 0.0092307813 -0.14968012 0.024418939 -0.13864531
		 0.013384093 -0.15383346 0.0056453831 -0.13864531 0.018617619 -0.15650006 0.0065641887
		 -0.1328439 0.024418939 -0.15741886 0.0092307813 -0.12761045 0.030220319 -0.15650006
		 0.013384093 -0.12345713 0.035453785 -0.15383346 0.018617559 -0.12079053 0.039607037
		 -0.14968012 0.024418939 -0.11987173 0.042273689 -0.14444672 0.030220319 -0.12079053
		 0.043192495 -0.13864531 0.035453726 -0.12345713 0.042273689 -0.1328439 0.039607037
		 -0.12761045 0.093029611 -0.054009572 0.086307637 -0.057434607 0.087589495 -0.059198935
		 0.093703561 -0.056083698 0.092770331 -0.053211495 0.085814409 -0.056755681 0.080973081
		 -0.06276916 0.082737438 -0.064051047 0.10048097 -0.0528294 0.10048097 -0.055010244
		 0.10048097 -0.051990256 0.080294184 -0.062275935 0.077548079 -0.069491133 0.079622202
		 -0.070165053 0.10793232 -0.054009572 0.1072584 -0.056083698 0.10819166 -0.053211495
		 0.076749973 -0.069231823 0.076367907 -0.076942489 0.078548722 -0.076942489 0.11465427
		 -0.057434607 0.11337241 -0.059198935 0.11514752 -0.05675571 0.075528733 -0.076942489
		 0.077548079 -0.084393814 0.079622202 -0.083719924;
	setAttr ".uvtk[250:499]" 0.11998887 -0.06276916 0.11822449 -0.064051047 0.12066774
		 -0.062275935 0.076749973 -0.084653154 0.080973081 -0.09111578 0.082737438 -0.089833938
		 0.12341388 -0.069491133 0.12133975 -0.070165053 0.12421195 -0.069231823 0.080294184
		 -0.091609009 0.086307637 -0.096450336 0.087589495 -0.094686039 0.12459402 -0.076942489
		 0.1224132 -0.076942489 0.12543315 -0.076942489 0.085814409 -0.097129233 0.093029611
		 -0.099875338 0.093703561 -0.097801276 0.12341388 -0.084393814 0.12133975 -0.083719924
		 0.12421195 -0.084653154 0.092770331 -0.10067344 0.10048097 -0.10105551 0.10048097
		 -0.098874696 0.11998887 -0.09111578 0.11822449 -0.089833938 0.12066774 -0.091609009
		 0.10048097 -0.10189468 0.10793232 -0.099875338 0.1072584 -0.097801276 0.11465427
		 -0.096450336 0.11337241 -0.094686039 0.11514752 -0.097129233 0.10819166 -0.10067344
		 0.15909725 -0.054009572 0.16581926 -0.057434577 0.16631249 -0.056755681 0.15935656
		 -0.053211465 0.17115378 -0.06276916 0.17183271 -0.062275935 0.1516459 -0.0528294
		 0.1516459 -0.051990256 0.17457885 -0.069491103 0.17537692 -0.069231823 0.14419454
		 -0.054009572 0.14393526 -0.053211495 0.17575899 -0.076942489 0.17659813 -0.076942489
		 0.1374726 -0.057434607 0.13697937 -0.05675571 0.17457885 -0.084393814 0.17537692
		 -0.084653154 0.13213801 -0.06276916 0.13145915 -0.062275935 0.17115381 -0.09111578
		 0.17183268 -0.091609009 0.12871301 -0.069491133 0.12791494 -0.069231823 0.16581926
		 -0.096450336 0.16631249 -0.097129233 0.12753284 -0.076942489 0.12669373 -0.076942489
		 0.15909725 -0.099875338 0.15935656 -0.10067344 0.12871301 -0.084393814 0.12791494
		 -0.084653154 0.1516459 -0.10105551 0.1516459 -0.10189468 0.13213801 -0.09111578 0.13145915
		 -0.091609009 0.14419457 -0.099875338 0.14393523 -0.10067344 0.1374726 -0.096450336
		 0.13697937 -0.097129233 0.1711517 -0.1081591 0.17787367 -0.10473407 0.17761433 -0.10393596
		 0.17065841 -0.10748021 0.18532503 -0.1035539 0.18532503 -0.10271472 0.16581708 -0.11349366
		 0.16513821 -0.11300043 0.19277635 -0.10473407 0.19303566 -0.10393596 0.16239208 -0.12021559
		 0.161594 -0.11995631 0.1994983 -0.1081591 0.19999152 -0.10748021 0.16121191 -0.12766695
		 0.16037276 -0.12766695 0.20483285 -0.11349366 0.20551178 -0.11300043 0.16239208 -0.13511829
		 0.161594 -0.13537769 0.20825785 -0.12021559 0.20905596 -0.11995631 0.16581711 -0.14184026
		 0.16513821 -0.14233349 0.20943806 -0.12766695 0.2102772 -0.12766695 0.1711517 -0.14717482
		 0.17065841 -0.14785372 0.20825785 -0.13511829 0.20905596 -0.13537769 0.17787367 -0.15059982
		 0.17761433 -0.15139799 0.20483285 -0.14184026 0.20551178 -0.14233349 0.18532503 -0.15177999
		 0.18532503 -0.15261917 0.1994983 -0.14717482 0.19999152 -0.14785372 0.19277635 -0.15059982
		 0.19303569 -0.15139799 0.14148343 -0.10473401 0.1482054 -0.1081591 0.14869863 -0.10748021
		 0.14174277 -0.10393596 0.15353996 -0.11349366 0.15421888 -0.11300043 0.13403207 -0.1035539
		 0.13403207 -0.10271472 0.15696502 -0.12021559 0.15776306 -0.11995625 0.12658077 -0.10473407
		 0.12632141 -0.10393596 0.15814516 -0.12766695 0.1589843 -0.12766695 0.11985879 -0.1081591
		 0.11936553 -0.10748021 0.15696502 -0.13511829 0.15776306 -0.13537763 0.11452418 -0.11349366
		 0.11384528 -0.11300043 0.15353996 -0.14184026 0.15421885 -0.14233349 0.11109918 -0.12021559
		 0.11030113 -0.11995631 0.1482054 -0.14717488 0.14869863 -0.14785372 0.10991903 -0.12766695
		 0.10907989 -0.12766695 0.14148343 -0.15059982 0.14174277 -0.15139793 0.11109918 -0.13511829
		 0.11030113 -0.13537763 0.13403207 -0.15177999 0.13403207 -0.15261917 0.11452418 -0.14184026
		 0.11384528 -0.14233349 0.12658069 -0.15059982 0.12632143 -0.15139793 0.11985879 -0.14717488
		 0.11936553 -0.14785372 0.015964974 -0.048465773 0.021430958 -0.048465773 0.020038653
		 0.021300044 0.01331668 0.021300044 0.027490009 -0.048465773 0.027490009 0.021300044
		 0.033549059 -0.048465773 0.034941364 0.021300044 0.039014984 -0.048465773 0.041663337
		 0.021300044 0.07161998 -0.049285844 0.066153996 -0.049285844 0.067546301 -0.11905163
		 0.074268274 -0.11905163 0.060094945 -0.049285844 0.060094945 -0.11905163 0.054035895
		 -0.049285844 0.052643586 -0.11905163 0.048569907 -0.049285844 0.045921672 -0.11905163
		 0.1476163 -0.043802753 0.1537303 -0.043802753 0.15470639 0.021300077 0.14947292 0.021300077
		 0.1476163 -0.045441553 0.1537303 -0.045441553 0.16050774 -0.043802753 0.16050774
		 0.021300077 0.1476163 -0.049160287 0.1537303 -0.049160287 0.16050774 -0.045441553
		 0.16728517 -0.043802753 0.16630912 0.021300077 0.1476163 -0.051170215 0.1537303 -0.051170215
		 0.16050774 -0.049160287 0.16728517 -0.045441553 0.17339918 -0.043802753 0.17154258
		 0.021300077 0.16050774 -0.051170215 0.16728517 -0.049160287 0.17339918 -0.045441553
		 0.16728517 -0.051170215 0.17339918 -0.049160287 0.17339918 -0.051170215 0.10933309
		 0.013932638 0.10321908 0.013932638 0.102243 -0.051170185 0.1074765 -0.051170185 0.10933309
		 0.015571412 0.10321908 0.015571412 0.096441679 0.013932638 0.096441679 -0.051170185
		 0.10933309 0.019290127 0.10321908 0.019290127 0.096441679 0.015571412 0.089664213
		 0.013932638 0.090640299 -0.051170185 0.10933309 0.021300077 0.10321908 0.021300077
		 0.096441679 0.019290127 0.089664213 0.015571412 0.083550207 0.013932638 0.085406832
		 -0.051170185 0.096441679 0.021300077 0.089664213 0.019290127 0.083550207 0.015571412
		 0.089664213 0.021300077 0.083550207 0.019290127 0.083550207 0.021300077 0.044453014
		 -0.1597075 0.044453014 -0.16666342 0.046091784 -0.16666342 0.046091784 -0.1597075
		 0.044453014 -0.17437406 0.046091784 -0.17437406 0.044453014 -0.18208469 0.046091784
		 -0.18208469 0.044453014 -0.18904062 0.046091784 -0.18904062 0.048991073 -0.18904062
		 0.048991073 -0.18208475 0.047352303 -0.18208475 0.047352303 -0.18904062 0.048991073
		 -0.17437406 0.047352303 -0.17437406 0.048991073 -0.16666342 0.047352303 -0.16666342
		 0.048991073 -0.1597075 0.047352303 -0.1597075 0.056792431 -0.15990676 0.056792431
		 -0.16662873 0.060511164 -0.16662873 0.060511164 -0.15990676 0.056792431 -0.17408009
		 0.060511164 -0.17408009;
	setAttr ".uvtk[500:533]" 0.056792431 -0.18153144 0.060511164 -0.18153144 0.056792431
		 -0.18825342 0.060511164 -0.18825342 0.065490417 -0.18825342 0.065490417 -0.18153144
		 0.061771683 -0.18153144 0.061771683 -0.18825342 0.065490417 -0.17408009 0.061771683
		 -0.17408009 0.065490417 -0.16662873 0.061771683 -0.16662873 0.065490417 -0.15990676
		 0.061771683 -0.15990676 0.050251592 -0.1597075 0.050251592 -0.16666342 0.05226152
		 -0.16666342 0.05226152 -0.1597075 0.050251592 -0.17437406 0.05226152 -0.17437406
		 0.050251592 -0.18208469 0.05226152 -0.18208469 0.050251592 -0.18904062 0.05226152
		 -0.18904062 0.055531912 -0.18923987 0.055531912 -0.18228401 0.053521983 -0.18228401
		 0.053521983 -0.18923987 0.055531912 -0.17457332 0.053521983 -0.17457332 0.055531912
		 -0.16686268 0.053521983 -0.16686268 0.055531912 -0.15990676 0.053521983 -0.15990676;
createNode polyCube -n "polyCube2";
	rename -uid "40B7C4EE-4BDA-0AEF-C489-7888D78AD77D";
	setAttr ".sd" 20;
	setAttr ".cuv" 4;
createNode polyBevel3 -n "polyBevel2";
	rename -uid "7E55FAF8-43E5-A302-34B6-C499BD01AF65";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 3 "e[2:20]" "e[23:41]" "e[126:163]";
	setAttr ".ix" -type "matrix" 1 0 0 0 0 1 0 0 0 0 70.965431682374785 0 0 16.378085060043542 0 1;
	setAttr ".ws" yes;
	setAttr ".oaf" yes;
	setAttr ".f" 0.89999999999999991;
	setAttr ".sg" 4;
	setAttr ".at" 180;
	setAttr ".sn" yes;
	setAttr ".mv" yes;
	setAttr ".mvt" 0.0001;
	setAttr ".sa" 30;
createNode polySplit -n "polySplit4";
	rename -uid "2DB50B0D-47B3-FAF0-0E5C-4CA60307DDEA";
	setAttr -s 195 ".e[0:194]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5;
	setAttr -s 195 ".d[0:194]"  -2147483648 -2147483647 -2147483627 -2147483630 -2147483633 -2147483637 
		-2147483635 -2147483610 -2147483613 -2147483616 -2147483620 -2147483618 -2147483593 -2147483596 -2147483599 -2147483603 -2147483601 -2147483576 
		-2147483579 -2147483582 -2147483586 -2147483584 -2147483559 -2147483562 -2147483565 -2147483569 -2147483567 -2147483542 -2147483545 -2147483548 
		-2147483552 -2147483550 -2147483525 -2147483528 -2147483531 -2147483535 -2147483533 -2147483508 -2147483511 -2147483514 -2147483518 -2147483516 
		-2147483491 -2147483494 -2147483497 -2147483501 -2147483499 -2147483474 -2147483477 -2147483480 -2147483484 -2147483482 -2147483457 -2147483460 
		-2147483463 -2147483467 -2147483465 -2147483440 -2147483443 -2147483446 -2147483450 -2147483448 -2147483423 -2147483426 -2147483429 -2147483433 
		-2147483431 -2147483406 -2147483409 -2147483412 -2147483416 -2147483414 -2147483389 -2147483392 -2147483395 -2147483399 -2147483397 -2147483372 
		-2147483375 -2147483378 -2147483382 -2147483380 -2147483355 -2147483358 -2147483361 -2147483365 -2147483363 -2147483338 -2147483341 -2147483344 
		-2147483348 -2147483346 -2147483321 -2147483324 -2147483327 -2147483331 -2147483329 -2147483646 -2147483645 -2147483306 -2147483309 -2147483312 
		-2147483316 -2147483314 -2147483293 -2147483296 -2147483299 -2147483303 -2147483301 -2147483280 -2147483283 -2147483286 -2147483290 -2147483288 
		-2147483267 -2147483270 -2147483273 -2147483277 -2147483275 -2147483254 -2147483257 -2147483260 -2147483264 -2147483262 -2147483241 -2147483244 
		-2147483247 -2147483251 -2147483249 -2147483228 -2147483231 -2147483234 -2147483238 -2147483236 -2147483215 -2147483218 -2147483221 -2147483225 
		-2147483223 -2147483202 -2147483205 -2147483208 -2147483212 -2147483210 -2147483189 -2147483192 -2147483195 -2147483199 -2147483197 -2147483176 
		-2147483179 -2147483182 -2147483186 -2147483184 -2147483163 -2147483166 -2147483169 -2147483173 -2147483171 -2147483150 -2147483153 -2147483156 
		-2147483160 -2147483158 -2147483137 -2147483140 -2147483143 -2147483147 -2147483145 -2147483124 -2147483127 -2147483130 -2147483134 -2147483132 
		-2147483111 -2147483114 -2147483117 -2147483121 -2147483119 -2147483098 -2147483101 -2147483104 -2147483108 -2147483106 -2147483085 -2147483088 
		-2147483091 -2147483095 -2147483093 -2147483072 -2147483075 -2147483078 -2147483082 -2147483080 -2147483648;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polyTweak -n "polyTweak14";
	rename -uid "E6489F0D-4B18-6E4E-6D73-C88031E40D8E";
	setAttr ".uopa" yes;
	setAttr -s 318 ".tk";
	setAttr ".tk[0]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[2]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[4]" -type "float3" -0.031256348 0 1.1920929e-07 ;
	setAttr ".tk[5]" -type "float3" 0 0 1.1920929e-07 ;
	setAttr ".tk[6]" -type "float3" -0.031256348 0 2.3841858e-07 ;
	setAttr ".tk[7]" -type "float3" 0 0 2.3841858e-07 ;
	setAttr ".tk[8]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[9]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[10]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[11]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[12]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[13]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[14]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[15]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[16]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[18]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[19]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[20]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[21]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[22]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[23]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[24]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[25]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[26]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[27]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[28]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[29]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[30]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[31]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[32]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[34]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[35]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[36]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[37]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[38]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[39]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[40]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[41]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[42]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[44]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[45]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[46]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[48]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[49]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[50]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[51]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[52]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[54]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[55]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[56]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[58]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[59]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[60]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[61]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[62]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[64]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[65]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[66]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[68]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[69]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[70]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[71]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[72]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[74]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[75]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[76]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[78]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[79]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[80]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[81]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[82]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[84]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[85]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[86]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[88]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[89]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[90]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[91]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[92]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[94]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[95]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[96]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[98]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[99]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[100]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[101]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[102]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[104]" -type "float3" 0.82837135 0 0 ;
	setAttr ".tk[105]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[106]" -type "float3" 0.82837135 0 0 ;
	setAttr ".tk[108]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[109]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[110]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[111]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[112]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[114]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[115]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[116]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[118]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[119]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[120]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[121]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[122]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[124]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[125]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[126]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[128]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[129]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[130]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[131]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[132]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[134]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[135]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[136]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[138]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[139]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[140]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[141]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[142]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[144]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[145]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[146]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[148]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[149]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[150]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[151]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[152]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[154]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[155]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[156]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[158]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[159]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[160]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[161]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[162]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[164]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[165]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[166]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[168]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[169]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[170]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[171]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[172]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[174]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[175]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[176]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[178]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[179]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[180]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[181]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[182]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[184]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[185]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[186]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[188]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[189]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[190]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[191]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[192]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[194]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[195]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[196]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[198]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[199]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[200]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[201]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[202]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[204]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[205]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[206]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[208]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[209]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[210]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[211]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[212]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[214]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[215]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[216]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[218]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[219]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[220]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[221]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[222]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[224]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[225]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[226]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[228]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[229]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[230]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[231]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[232]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[234]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[235]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[236]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[238]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[239]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[240]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[241]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[242]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[244]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[245]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[246]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[248]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[249]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[250]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[251]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[252]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[254]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[255]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[256]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[258]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[259]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[260]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[261]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[262]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[264]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[265]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[266]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[268]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[269]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[270]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[271]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[272]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[274]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[275]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[276]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[278]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[279]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[280]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[281]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[282]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[284]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[285]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[286]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[288]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[289]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[290]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[291]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[292]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[294]" -type "float3" 0.82837135 0 0 ;
	setAttr ".tk[295]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[296]" -type "float3" 0.82837135 0 0 ;
	setAttr ".tk[298]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[299]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[300]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[301]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[302]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[304]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[305]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[306]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[308]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[309]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[310]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[311]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[312]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[314]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[315]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[316]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[318]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[319]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[320]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[321]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[322]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[324]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[325]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[326]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[328]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[329]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[330]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[331]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[332]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[334]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[335]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[336]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[338]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[339]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[340]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[341]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[342]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[344]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[345]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[346]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[348]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[349]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[350]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[351]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[352]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[354]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[355]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[356]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[358]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[359]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[360]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[361]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[362]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[363]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[364]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[365]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[366]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[368]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[369]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[370]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[371]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[372]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[373]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[374]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[375]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[376]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[377]" -type "float3" 5.9604645e-08 0 0 ;
	setAttr ".tk[378]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[379]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[380]" -type "float3" -0.031248063 0 0 ;
	setAttr ".tk[381]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[382]" -type "float3" -0.031256348 0 0 ;
	setAttr ".tk[384]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[385]" -type "float3" 1.1051306 0 0 ;
	setAttr ".tk[386]" -type "float3" 0.82837123 0 0 ;
	setAttr ".tk[387]" -type "float3" 5.9604645e-08 0 0 ;
createNode polySplit -n "polySplit5";
	rename -uid "6853CC4D-491E-0FE9-D220-89B12E8AEA81";
	setAttr -s 195 ".e[0:194]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5;
	setAttr -s 195 ".d[0:194]"  -2147483635 -2147482871 -2147482872 -2147482873 -2147482874 -2147482875 
		-2147482876 -2147483080 -2147482684 -2147482685 -2147482686 -2147482687 -2147483093 -2147482689 -2147482690 -2147482691 -2147482692 -2147483106 
		-2147482694 -2147482695 -2147482696 -2147482697 -2147483119 -2147482699 -2147482700 -2147482701 -2147482702 -2147483132 -2147482704 -2147482705 
		-2147482706 -2147482707 -2147483145 -2147482709 -2147482710 -2147482711 -2147482712 -2147483158 -2147482714 -2147482715 -2147482716 -2147482717 
		-2147483171 -2147482719 -2147482720 -2147482721 -2147482722 -2147483184 -2147482724 -2147482725 -2147482726 -2147482727 -2147483197 -2147482729 
		-2147482730 -2147482731 -2147482732 -2147483210 -2147482734 -2147482735 -2147482736 -2147482737 -2147483223 -2147482739 -2147482740 -2147482741 
		-2147482742 -2147483236 -2147482744 -2147482745 -2147482746 -2147482747 -2147483249 -2147482749 -2147482750 -2147482751 -2147482752 -2147483262 
		-2147482754 -2147482755 -2147482756 -2147482757 -2147483275 -2147482759 -2147482760 -2147482761 -2147482762 -2147483288 -2147482764 -2147482765 
		-2147482766 -2147482767 -2147483301 -2147482769 -2147482770 -2147482771 -2147482772 -2147483314 -2147482774 -2147482775 -2147482776 -2147482777 
		-2147482778 -2147482779 -2147483329 -2147482781 -2147482782 -2147482783 -2147482784 -2147483346 -2147482786 -2147482787 -2147482788 -2147482789 
		-2147483363 -2147482791 -2147482792 -2147482793 -2147482794 -2147483380 -2147482796 -2147482797 -2147482798 -2147482799 -2147483397 -2147482801 
		-2147482802 -2147482803 -2147482804 -2147483414 -2147482806 -2147482807 -2147482808 -2147482809 -2147483431 -2147482811 -2147482812 -2147482813 
		-2147482814 -2147483448 -2147482816 -2147482817 -2147482818 -2147482819 -2147483465 -2147482821 -2147482822 -2147482823 -2147482824 -2147483482 
		-2147482826 -2147482827 -2147482828 -2147482829 -2147483499 -2147482831 -2147482832 -2147482833 -2147482834 -2147483516 -2147482836 -2147482837 
		-2147482838 -2147482839 -2147483533 -2147482841 -2147482842 -2147482843 -2147482844 -2147483550 -2147482846 -2147482847 -2147482848 -2147482849 
		-2147483567 -2147482851 -2147482852 -2147482853 -2147482854 -2147483584 -2147482856 -2147482857 -2147482858 -2147482859 -2147483601 -2147482861 
		-2147482862 -2147482863 -2147482864 -2147483618 -2147482866 -2147482867 -2147482868 -2147482869 -2147483635;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polySplit -n "polySplit6";
	rename -uid "589C89B4-4E76-6789-FAA8-5981D693E3B5";
	setAttr -s 195 ".e[0:194]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5;
	setAttr -s 195 ".d[0:194]"  -2147483648 -2147483647 -2147483627 -2147483630 -2147483633 -2147483637 
		-2147482870 -2147483610 -2147483613 -2147483616 -2147483620 -2147482865 -2147483593 -2147483596 -2147483599 -2147483603 -2147482860 -2147483576 
		-2147483579 -2147483582 -2147483586 -2147482855 -2147483559 -2147483562 -2147483565 -2147483569 -2147482850 -2147483542 -2147483545 -2147483548 
		-2147483552 -2147482845 -2147483525 -2147483528 -2147483531 -2147483535 -2147482840 -2147483508 -2147483511 -2147483514 -2147483518 -2147482835 
		-2147483491 -2147483494 -2147483497 -2147483501 -2147482830 -2147483474 -2147483477 -2147483480 -2147483484 -2147482825 -2147483457 -2147483460 
		-2147483463 -2147483467 -2147482820 -2147483440 -2147483443 -2147483446 -2147483450 -2147482815 -2147483423 -2147483426 -2147483429 -2147483433 
		-2147482810 -2147483406 -2147483409 -2147483412 -2147483416 -2147482805 -2147483389 -2147483392 -2147483395 -2147483399 -2147482800 -2147483372 
		-2147483375 -2147483378 -2147483382 -2147482795 -2147483355 -2147483358 -2147483361 -2147483365 -2147482790 -2147483338 -2147483341 -2147483344 
		-2147483348 -2147482785 -2147483321 -2147483324 -2147483327 -2147483331 -2147482780 -2147483646 -2147483645 -2147483306 -2147483309 -2147483312 
		-2147483316 -2147482773 -2147483293 -2147483296 -2147483299 -2147483303 -2147482768 -2147483280 -2147483283 -2147483286 -2147483290 -2147482763 
		-2147483267 -2147483270 -2147483273 -2147483277 -2147482758 -2147483254 -2147483257 -2147483260 -2147483264 -2147482753 -2147483241 -2147483244 
		-2147483247 -2147483251 -2147482748 -2147483228 -2147483231 -2147483234 -2147483238 -2147482743 -2147483215 -2147483218 -2147483221 -2147483225 
		-2147482738 -2147483202 -2147483205 -2147483208 -2147483212 -2147482733 -2147483189 -2147483192 -2147483195 -2147483199 -2147482728 -2147483176 
		-2147483179 -2147483182 -2147483186 -2147482723 -2147483163 -2147483166 -2147483169 -2147483173 -2147482718 -2147483150 -2147483153 -2147483156 
		-2147483160 -2147482713 -2147483137 -2147483140 -2147483143 -2147483147 -2147482708 -2147483124 -2147483127 -2147483130 -2147483134 -2147482703 
		-2147483111 -2147483114 -2147483117 -2147483121 -2147482698 -2147483098 -2147483101 -2147483104 -2147483108 -2147482693 -2147483085 -2147483088 
		-2147483091 -2147483095 -2147482688 -2147483072 -2147483075 -2147483078 -2147483082 -2147482683 -2147483648;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polySoftEdge -n "polySoftEdge7";
	rename -uid "D6F987AC-410E-D6C1-D141-EFBF9984B584";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 96 "e[12]" "e[16]" "e[19]" "e[22]" "e[29]" "e[33]" "e[36]" "e[39]" "e[46]" "e[50]" "e[53]" "e[56]" "e[63]" "e[67]" "e[70]" "e[73]" "e[80]" "e[84]" "e[87]" "e[90]" "e[97]" "e[101]" "e[104]" "e[107]" "e[114]" "e[118]" "e[121]" "e[124]" "e[131]" "e[135]" "e[138]" "e[141]" "e[148]" "e[152]" "e[155]" "e[158]" "e[165]" "e[169]" "e[172]" "e[175]" "e[182]" "e[186]" "e[189]" "e[192]" "e[199]" "e[203]" "e[206]" "e[209]" "e[216]" "e[220]" "e[223]" "e[226]" "e[233]" "e[237]" "e[240]" "e[243]" "e[250]" "e[254]" "e[257]" "e[260]" "e[267]" "e[271]" "e[274]" "e[277]" "e[284]" "e[288]" "e[291]" "e[294]" "e[301]" "e[305]" "e[308]" "e[311]" "e[318]" "e[322]" "e[325]" "e[328]" "e[578]" "e[580]" "e[582]" "e[584]" "e[586]" "e[588]" "e[590]" "e[592]" "e[594]" "e[596]" "e[598]" "e[600]" "e[602]" "e[604]" "e[606]" "e[608]" "e[610]" "e[612]" "e[614]" "e[616]";
	setAttr ".ix" -type "matrix" 1 0 0 0 0 1 0 0 0 0 70.965431682374785 0 0 16.378085060043542 0 1;
	setAttr ".a" 180;
createNode polyTweak -n "polyTweak15";
	rename -uid "9FC0647C-4BE5-C1F5-6C81-ADB52A71C2BE";
	setAttr ".uopa" yes;
	setAttr -s 585 ".tk";
	setAttr ".tk[388]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[389]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[390]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[391]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[392]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[393]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[394]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[395]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[396]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[397]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[398]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[399]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[400]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[401]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[402]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[403]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[404]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[405]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[406]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[407]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[408]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[409]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[410]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[411]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[412]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[413]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[414]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[415]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[416]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[417]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[418]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[419]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[420]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[421]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[422]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[423]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[424]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[425]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[426]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[427]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[428]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[429]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[430]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[431]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[432]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[433]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[434]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[435]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[436]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[437]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[438]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[439]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[440]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[441]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[442]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[443]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[444]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[445]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[446]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[447]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[448]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[449]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[450]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[451]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[452]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[453]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[454]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[455]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[456]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[457]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[458]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[459]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[460]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[461]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[462]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[463]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[464]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[465]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[466]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[467]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[468]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[469]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[470]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[471]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[472]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[473]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[474]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[475]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[476]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[477]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[478]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[479]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[480]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[481]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[482]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[483]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[484]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[485]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[486]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[487]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[488]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[489]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[490]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[491]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[492]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[493]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[494]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[495]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[496]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[497]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[498]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[499]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[500]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[501]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[502]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[503]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[504]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[505]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[506]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[507]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[508]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[509]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[510]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[511]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[512]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[513]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[514]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[515]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[516]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[517]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[518]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[519]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[520]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[521]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[522]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[523]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[524]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[525]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[526]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[527]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[528]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[529]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[530]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[531]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[532]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[533]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[534]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[535]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[536]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[537]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[538]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[539]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[540]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[541]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[542]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[543]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[544]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[545]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[546]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[547]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[548]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[549]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[550]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[551]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[552]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[553]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[554]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[555]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[556]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[557]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[558]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[559]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[560]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[561]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[562]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[563]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[564]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[565]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[566]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[567]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[568]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[569]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[570]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[571]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[572]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[573]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[574]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[575]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[576]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[577]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[578]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[579]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[580]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[581]" -type "float3" 0 0.34720427 0 ;
	setAttr ".tk[582]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[583]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[584]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[585]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[586]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[587]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[588]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[589]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[590]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[591]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[592]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[593]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[594]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[595]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[596]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[597]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[598]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[599]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[600]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[601]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[602]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[603]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[604]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[605]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[606]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[607]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[608]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[609]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[610]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[611]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[612]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[613]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[614]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[615]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[616]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[617]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[618]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[619]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[620]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[621]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[622]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[623]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[624]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[625]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[626]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[627]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[628]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[629]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[630]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[631]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[632]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[633]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[634]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[635]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[636]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[637]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[638]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[639]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[640]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[641]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[642]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[643]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[644]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[645]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[646]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[647]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[648]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[649]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[650]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[651]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[652]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[653]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[654]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[655]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[656]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[657]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[658]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[659]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[660]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[661]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[662]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[663]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[664]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[665]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[666]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[667]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[668]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[669]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[670]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[671]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[672]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[673]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[674]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[675]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[676]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[677]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[678]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[679]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[680]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[681]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[682]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[683]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[684]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[685]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[686]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[687]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[688]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[689]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[690]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[691]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[692]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[693]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[694]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[695]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[696]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[697]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[698]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[699]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[700]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[701]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[702]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[703]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[704]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[705]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[706]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[707]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[708]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[709]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[710]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[711]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[712]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[713]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[714]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[715]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[716]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[717]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[718]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[719]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[720]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[721]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[722]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[723]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[724]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[725]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[726]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[727]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[728]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[729]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[730]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[731]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[732]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[733]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[734]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[735]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[736]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[737]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[738]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[739]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[740]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[741]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[742]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[743]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[744]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[745]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[746]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[747]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[748]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[749]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[750]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[751]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[752]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[753]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[754]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[755]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[756]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[757]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[758]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[759]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[760]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[761]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[762]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[763]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[764]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[765]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[766]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[767]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[768]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[769]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[770]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[771]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[772]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[773]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[774]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[775]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[776]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[777]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[778]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[779]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[780]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[781]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[782]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[783]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[784]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[785]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[786]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[787]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[788]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[789]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[790]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[791]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[792]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[793]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[794]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[795]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[796]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[797]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[798]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[799]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[800]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[801]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[802]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[803]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[804]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[805]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[806]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[807]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[808]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[809]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[810]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[811]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[812]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[813]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[814]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[815]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[816]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[817]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[818]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[819]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[820]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[821]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[822]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[823]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[824]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[825]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[826]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[827]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[828]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[829]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[830]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[831]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[832]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[833]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[834]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[835]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[836]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[837]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[838]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[839]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[840]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[841]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[842]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[843]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[844]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[845]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[846]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[847]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[848]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[849]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[850]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[851]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[852]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[853]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[854]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[855]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[856]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[857]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[858]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[859]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[860]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[861]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[862]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[863]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[864]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[865]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[866]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[867]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[868]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[869]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[870]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[871]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[872]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[873]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[874]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[875]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[876]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[877]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[878]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[879]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[880]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[881]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[882]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[883]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[884]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[885]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[886]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[887]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[888]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[889]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[890]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[891]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[892]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[893]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[894]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[895]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[896]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[897]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[898]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[899]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[900]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[901]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[902]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[903]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[904]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[905]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[906]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[907]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[908]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[909]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[910]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[911]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[912]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[913]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[914]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[915]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[916]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[917]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[918]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[919]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[920]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[921]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[922]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[923]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[924]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[925]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[926]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[927]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[928]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[929]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[930]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[931]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[932]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[933]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[934]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[935]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[936]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[937]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[938]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[939]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[940]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[941]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[942]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[943]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[944]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[945]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[946]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[947]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[948]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[949]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[950]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[951]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[952]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[953]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[954]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[955]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[956]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[957]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[958]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[959]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[960]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[961]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[962]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[963]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[964]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[965]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[966]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[967]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[968]" -type "float3" 0 0.24588498 0 ;
	setAttr ".tk[969]" -type "float3" 0 0.24588498 0 ;
createNode polySoftEdge -n "polySoftEdge8";
	rename -uid "5AADA984-4C76-81BD-342C-F8BFF42B9646";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[0:1935]";
	setAttr ".ix" -type "matrix" 1 0 0 0 0 1 0 0 0 0 70.965431682374785 0 0 16.378085060043542 0 1;
	setAttr ".a" 180;
createNode polySplit -n "polySplit7";
	rename -uid "A4A590B4-4054-40D8-1FE0-04B3A99D833E";
	setAttr -s 201 ".e[0:200]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
		 0.5;
	setAttr -s 201 ".d[0:200]"  -2147483644 -2147483640 -2147482882 -2147482881 -2147482880 -2147483639 
		-2147483623 -2147482888 -2147482887 -2147482886 -2147483622 -2147483606 -2147482894 -2147482893 -2147482892 -2147483605 -2147483589 -2147482900 
		-2147482899 -2147482898 -2147483588 -2147483572 -2147482906 -2147482905 -2147482904 -2147483571 -2147483555 -2147482912 -2147482911 -2147482910 
		-2147483554 -2147483538 -2147482918 -2147482917 -2147482916 -2147483537 -2147483521 -2147482924 -2147482923 -2147482922 -2147483520 -2147483504 
		-2147482930 -2147482929 -2147482928 -2147483503 -2147483487 -2147482936 -2147482935 -2147482934 -2147483486 -2147483470 -2147482942 -2147482941 
		-2147482940 -2147483469 -2147483453 -2147482948 -2147482947 -2147482946 -2147483452 -2147483436 -2147482954 -2147482953 -2147482952 -2147483435 
		-2147483419 -2147482960 -2147482959 -2147482958 -2147483418 -2147483402 -2147482966 -2147482965 -2147482964 -2147483401 -2147483385 -2147482972 
		-2147482971 -2147482970 -2147483384 -2147483368 -2147482978 -2147482977 -2147482976 -2147483367 -2147483351 -2147482984 -2147482983 -2147482982 
		-2147483350 -2147483334 -2147482990 -2147482989 -2147482988 -2147483333 -2147483642 -2147481809 -2147482585 -2147482192 -2147483641 -2147483319 
		-2147482987 -2147482986 -2147482985 -2147483318 -2147483336 -2147482981 -2147482980 -2147482979 -2147483335 -2147483353 -2147482975 -2147482974 
		-2147482973 -2147483352 -2147483370 -2147482969 -2147482968 -2147482967 -2147483369 -2147483387 -2147482963 -2147482962 -2147482961 -2147483386 
		-2147483404 -2147482957 -2147482956 -2147482955 -2147483403 -2147483421 -2147482951 -2147482950 -2147482949 -2147483420 -2147483438 -2147482945 
		-2147482944 -2147482943 -2147483437 -2147483455 -2147482939 -2147482938 -2147482937 -2147483454 -2147483472 -2147482933 -2147482932 -2147482931 
		-2147483471 -2147483489 -2147482927 -2147482926 -2147482925 -2147483488 -2147483506 -2147482921 -2147482920 -2147482919 -2147483505 -2147483523 
		-2147482915 -2147482914 -2147482913 -2147483522 -2147483540 -2147482909 -2147482908 -2147482907 -2147483539 -2147483557 -2147482903 -2147482902 
		-2147482901 -2147483556 -2147483574 -2147482897 -2147482896 -2147482895 -2147483573 -2147483591 -2147482891 -2147482890 -2147482889 -2147483590 
		-2147483608 -2147482885 -2147482884 -2147482883 -2147483607 -2147483625 -2147482879 -2147482878 -2147482877 -2147483624 -2147483643 -2147482289 
		-2147482682 -2147481906 -2147483644;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polyTweak -n "polyTweak16";
	rename -uid "238BEEFF-4960-4C25-2CF7-0FB45325D35E";
	setAttr ".uopa" yes;
	setAttr -s 970 ".tk";
	setAttr ".tk[0:165]" -type "float3"  -0.019609332 0.020586848 -0.0055151284
		 -0.019977748 -0.0063736979 0.0001962781 0.0065258741 0.020244181 -0.0039260387 0.0061574578
		 -0.0067163706 0.0017855167 0.012103975 0.02168721 -0.003909409 0.011735559 -0.0052734613
		 0.0018020868 -0.014031291 0.022030264 -0.0054984689 -0.01439935 -0.0049304944 0.000213027
		 0.0066794157 0.020283222 -0.0039256215 0.0067420006 0.020299792 -0.0039254129 0.0068045259
		 0.020316064 -0.0039252639 0.006867528 0.020332217 -0.0039250553 0.0069301724 0.020348608
		 -0.0039248765 0.0065619349 -0.0066118538 0.001786679 0.0062030554 -0.028284758 0.0063744187
		 0.0060421228 -0.035536349 0.0079069138 0.0060777664 -0.028316975 0.0063739419 0.0063109398
		 -0.0066773593 0.0017858148 0.0069580078 0.02035588 -0.0039247572 0.0070210099 0.020372093
		 -0.0039245486 0.0070835948 0.020388246 -0.00392434 0.0071464777 0.020404637 -0.0039242804
		 0.007209003 0.020420909 -0.0039239824 0.0068409443 -0.0065396726 0.0017874539 0.0064821243
		 -0.028212875 0.006375134 0.0063208342 -0.035464168 0.0079077482 0.0063570738 -0.02824524
		 0.0063748062 0.0065898299 -0.0066050589 0.0017867684 0.0072368979 0.020427883 -0.0039237738
		 0.0072997212 0.020444155 -0.0039238334 0.0073624849 0.020460367 -0.0039236844 0.007425189
		 0.020476341 -0.0039232075 0.0074879527 0.020492971 -0.0039231777 0.0071198344 -0.0064675808
		 0.0017882288 0.0067611933 -0.028140873 0.0063760877 0.0065997839 -0.035392016 0.0079086721
		 0.0066356659 -0.028173 0.0063757002 0.0068688989 -0.0065326393 0.0017875433 0.0075157881
		 0.020500004 -0.0039231479 0.0075786114 0.020516217 -0.0039228499 0.0076414347 0.020532489
		 -0.0039227307 0.0077043176 0.02054894 -0.0039226413 0.0077668428 0.020565033 -0.0039222538
		 0.0073984861 -0.0063956082 0.0017891824 0.0070399046 -0.028068215 0.0063768625 0.0068787336
		 -0.035320103 0.0079095662 0.006914258 -0.028100908 0.0063764453 0.0071478486 -0.0064606667
		 0.0017884076 0.007794857 0.020572484 -0.0039223731 0.0078575611 0.020588398 -0.0039221048
		 0.0079205036 0.020604193 -0.0039218366 0.0079830885 0.020620763 -0.0039216727 0.0080457926
		 0.020637512 -0.0039215535 0.0076774955 -0.0063232481 0.0017900169 0.0073190928 -0.027996153
		 0.0063776821 0.0071579218 -0.035248071 0.0079102516 0.007193327 -0.028028369 0.00637725
		 0.0074265599 -0.006387949 0.001789242 0.0080735683 0.020644426 -0.0039214641 0.0081364512
		 0.020660758 -0.0039211661 0.0081992745 0.020676792 -0.0039209723 0.0082617402 0.020693243
		 -0.003920868 0.0083246827 0.020709276 -0.0039207339 0.0079563856 -0.0062513947 0.0017908961
		 0.0075978041 -0.027923971 0.0063785315 0.0074356794 -0.035175592 0.0079111159 0.0074722767
		 -0.027956307 0.0063781589 0.0077052712 -0.0063162744 0.0017900169 0.0083525777 0.020716608
		 -0.0039206445 0.0084155202 0.02073288 -0.0039204955 0.0084784627 0.020748913 -0.0039202124
		 0.0085408688 0.020765483 -0.0039200485 0.0086036325 0.020781457 -0.0039198548 0.0082353354
		 -0.0061791539 0.0017915815 0.0078758001 -0.027851701 0.0063792765 0.0077153444 -0.035103798
		 0.0079119951 0.0077508688 -0.027884483 0.006378904 0.0079842806 -0.0062439442 0.0017908365
		 0.0086315274 0.020788968 -0.0039197654 0.0086941719 0.02080524 -0.0039196014 0.008757174
		 0.020821333 -0.0039193556 0.0088197589 0.020837665 -0.0039192438 0.0088824034 0.020853996
		 -0.0039190277 0.0085144043 -0.0061067939 0.0017924383 0.0081553459 -0.02777943 0.0063801184
		 0.0079944134 -0.035031348 0.007912755 0.0080299377 -0.027812034 0.0063797683 0.0082632303
		 -0.0061719418 0.0017917156 0.0089104772 0.020861089 -0.0039189458 0.0089731216 0.020877182
		 -0.0039187409 0.0090357661 0.020893276 -0.0039185621 0.0090988278 0.020909667 -0.0039183944
		 0.0091614723 0.020925999 -0.0039182138 0.0087931752 -0.0060346276 0.0017933305 0.0084346533
		 -0.027707398 0.0063809231 0.0082726479 -0.034959167 0.0079135858 0.0083092451 -0.027739912
		 0.0063805915 0.0085420609 -0.0060994327 0.001792565 0.0091895461 0.020933151 -0.00391813
		 0.0092519522 0.020949543 -0.0039179344 0.0093148947 0.020965457 -0.0039176978 0.0093774796
		 0.020982087 -0.0039175563 0.0094404817 0.020998061 -0.0039173625 0.0090720654 -0.0059625655
		 0.0017941389 0.0087134838 -0.027635187 0.0063817762 0.008551836 -0.034886777 0.0079144053
		 0.0085883141 -0.027667642 0.006381426 0.0088211298 -0.0060274452 0.0017933883 0.0094681978
		 0.021005273 -0.0039172992 0.0095309615 0.021021605 -0.003917098 0.0095937848 0.021037638
		 -0.0039168596 0.0096565485 0.021054149 -0.003916759 0.0097193718 0.021070302 -0.0039165393
		 0.0093511939 -0.0058905482 0.0017949939 0.0089919567 -0.027563214 0.006382633 0.0088305473
		 -0.034814715 0.0079152063 0.0088672638 -0.027595639 0.0063822716 0.0090999007 -0.0059551746
		 0.001794219 0.0097472072 0.021077573 -0.0039164871 0.0098099113 0.021093726 -0.0039162859
		 0.0098727345 0.02110976 -0.0039160401 0.0099354982 0.021126091 -0.0039158612 0.0099981427
		 0.021142602 -0.0039157495 0.0096299052 -0.0058181882 0.001795806 0.0092709064 -0.027490884
		 0.0063834563 0.0091097355 -0.034742624 0.0079160705 0.0091456175 -0.027523369 0.0063831136
		 0.0093789101 -0.0058831871 0.0017950684 0.010025918 0.021149814 -0.0039155781 0.010088861
		 0.021166086 -0.0039155036 0.010151625 0.021182001 -0.0039152056 0.010214329 0.021198511
		 -0.0039150417 0.010277033 0.021214604 -0.0039148629 0.009908855 -0.0057457983 0.0017966479
		 0.0095502138 -0.027418554 0.0063842237 0.00938797 -0.034670353 0.0079168975 0.0094245672
		 -0.027451307 0.006383881 0.0096578002 -0.0058110058 0.0017959028 0.010304928 0.021222115
		 -0.0039148629 0.01036787 0.021238089 -0.0039146692 0.010430157 0.021254003 -0.0039144009
		 0.010493338 0.021270752 -0.0039142221 0.010556102 0.021287143 -0.003914088 0.010187626
		 -0.0056737363 0.0017974973 0.0098283291 -0.027346373 0.0063851625 0.0096675158 -0.034598231
		 0.0079177916 0.009703517 -0.027378857 0.0063847154 0.0099368691 -0.0057385564 0.0017967075
		 0.010583937 0.021294236 -0.0039139986 0.010646701 0.021310151 -0.0039137751 0.010709524
		 0.021326244 -0.003913492 0.010772228 0.021342874 -0.0039133728 0.010834932 0.021359146
		 -0.0039132535 0.010466576 -0.0056014955 0.0017982125 0.010107279 -0.027274162 0.0063859224
		 0.0099467039 -0.034525961 0.0079185516 0.0099824667 -0.027306646 0.0063854605 0.01021558
		 -0.0056662261 0.0017975271 0.010862827 0.021366417 -0.0039131641 0.010925591 0.021382868
		 -0.0039130747 0.010988235 0.021398485 -0.0039126575 0.011051118 0.021414876 -0.0039124489
		 0.011113524 0.021431446 -0.0039124787 0.010745466 -0.0055293441 0.0017991662 0.010386944
		 -0.027202219 0.0063866973 0.010225177 -0.034453988 0.0079194903;
	setAttr ".tk[166:331]" 0.010261774 -0.027234346 0.0063864589 0.010494471 -0.0055943131
		 0.0017983615 0.011141598 0.021438539 -0.0039124191 0.011204481 0.02145493 -0.0039122105
		 0.011267304 0.021470606 -0.003911823 0.01132977 0.021487296 -0.003911674 0.011392713
		 0.021503508 -0.0039114952 0.011024415 -0.0054567754 0.0017998815 0.010665536 -0.02712974
		 0.006387651 0.010504365 -0.034381479 0.007920146 0.010539651 -0.027162284 0.0063871443
		 0.01077354 -0.0055222809 0.0017991364 0.011420548 0.021510422 -0.0039114952 0.011483252
		 0.021527171 -0.0039113164 0.011546195 0.021543086 -0.003911078 0.01160872 0.021559656
		 -0.0039109886 0.011671782 0.021575272 -0.0039107502 0.011303067 -0.0053852797 0.0018006861
		 0.010944605 -0.027057499 0.0063884854 0.010783434 -0.034309387 0.0079210699 0.01081872
		 -0.027090102 0.0063880682 0.01105231 -0.0054501891 0.0018000305 0.011699498 0.021582842
		 -0.0039106905 0.011762619 0.021599174 -0.0039104521 0.011825144 0.021615744 -0.0039103031
		 0.01188755 0.021631777 -0.0039099753 0.011950612 0.021647632 -0.0039099157 0.011582315
		 -0.0053130984 0.0018015504 0.01122272 -0.026985228 0.0063892007 0.011061907 -0.034236968
		 0.0079218745 0.011098504 -0.027017862 0.0063889027 0.011330843 -0.0053776205 0.0018007755
		 -0.014184535 0.021990389 -0.0054988861 -0.014247298 0.021974683 -0.0054992437 -0.014309943
		 0.02195853 -0.0054994822 -0.014372885 0.021942019 -0.005499661 -0.014435649 0.021925777
		 -0.0054996908 -0.014803827 -0.0050349273 0.00021192431 -0.015037224 -0.026675083
		 0.004799962 -0.015073299 -0.033893883 0.0063329935 -0.014911458 -0.026642524 0.0048003495
		 -0.014553428 -0.0049698278 0.00021266937 -0.014463365 0.021918774 -0.0054997802 -0.014526188
		 0.021902114 -0.0055001676 -0.014589071 0.021885574 -0.0055000782 -0.014652014 0.021869779
		 -0.0055001676 -0.014714301 0.021853775 -0.0055005252 -0.015082955 -0.0051068608 0.00021097064
		 -0.015316188 -0.026747406 0.0047990382 -0.015352219 -0.033966452 0.0063319206 -0.015190154
		 -0.026715241 0.0047993362 -0.014831632 -0.0050420109 0.0002117455 -0.014742553 0.021846682
		 -0.0055006742 -0.014805257 0.021830142 -0.0055007637 -0.014867842 0.021813393 -0.0055009723
		 -0.014930546 0.021797329 -0.0055013001 -0.01499331 0.021781325 -0.0055013299 -0.015361696
		 -0.0051791649 0.00021025538 -0.015595302 -0.026819728 0.0047981143 -0.015630513 -0.034038939
		 0.0063312352 -0.015469223 -0.026787028 0.0047985613 -0.015110165 -0.0051140748 0.00021085143
		 -0.015021265 0.021774143 -0.0055015087 -0.015084147 0.02175808 -0.0055015981 -0.015146852
		 0.021741539 -0.0055018663 -0.015209675 0.021725476 -0.005502075 -0.015272319 0.021709144
		 -0.0055022538 -0.015640587 -0.0052515212 0.00020936131 -0.015874341 -0.026891671
		 0.0047973096 -0.015910774 -0.034110911 0.0063303411 -0.015748367 -0.02685931 0.0047977567
		 -0.01538974 -0.005186744 0.00021004677 -0.015300095 0.021701992 -0.0055023432 -0.015362799
		 0.021685839 -0.0055024326 -0.01542592 0.021669209 -0.0055026412 -0.015488505 0.021653146
		 -0.0055029094 -0.015551209 0.021637112 -0.0055029839 -0.015919268 -0.0053236447 0.00020848215
		 -0.016152427 -0.026963945 0.0047964603 -0.016188741 -0.034183286 0.0063295066 -0.01602748
		 -0.026931308 0.0047968924 -0.015668333 -0.0052586198 0.00020927191 -0.015579045 0.02162981
		 -0.0055030584 -0.015641868 0.02161333 -0.0055033863 -0.015704691 0.021596938 -0.0055034161
		 -0.015767276 0.021581113 -0.0055035949 -0.01582998 0.021564722 -0.0055038184 -0.016198397
		 -0.0053958353 0.00020772219 -0.016431749 -0.027036227 0.0047957897 -0.016467512 -0.034255378
		 0.006328702 -0.016305432 -0.027003683 0.0047961771 -0.015947282 -0.0053310338 0.00020831823
		 -0.015857756 0.02155748 -0.0055039227 -0.015920758 0.021541417 -0.0055040866 -0.015983522
		 0.021524906 -0.0055042207 -0.016046345 0.021508515 -0.0055044591 -0.016108871 0.021492809
		 -0.0055046976 -0.016477257 -0.0054678917 0.00020681322 -0.016710788 -0.027108293
		 0.0047948956 -0.01674673 -0.034327514 0.0063278675 -0.016585097 -0.027075745 0.0047952533
		 -0.016226262 -0.0054032151 0.00020761788 -0.016136825 0.021485388 -0.0055047721 -0.016199768
		 0.021469265 -0.0055049285 -0.016262472 0.021452516 -0.0055050775 -0.016325235 0.021436721
		 -0.0055052862 -0.016387999 0.02142033 -0.005505465 -0.016756177 -0.0055402592 0.000206016
		 -0.016988695 -0.027180549 0.0047940537 -0.01702559 -0.034399807 0.0063270181 -0.016863614
		 -0.027147956 0.0047944561 -0.016504735 -0.0054750983 0.00020676106 -0.016415775 0.021413177
		 -0.0055056214 -0.016478539 0.021396875 -0.0055057816 -0.01654166 0.021380752 -0.0055059195
		 -0.016603947 0.021364599 -0.0055061392 -0.01666671 0.021348357 -0.0055063367 -0.01703462
		 -0.0056123026 0.0002051834 -0.017267942 -0.027252913 0.0047931932 -0.017304182 -0.034472123
		 0.0063261762 -0.017142519 -0.027220234 0.0047936179 -0.01678431 -0.0055476353 0.00020593405
		 -0.016694546 0.021341175 -0.0055063814 -0.016757309 0.021324873 -0.0055065975 -0.016820073
		 0.021308303 -0.0055067409 -0.016883016 0.021292329 -0.0055069625 -0.016945481 0.021275997
		 -0.005507173 -0.017314196 -0.0056846142 0.00020434894 -0.017547026 -0.027325012 0.0047923811
		 -0.017583281 -0.034543864 0.0063253753 -0.017421946 -0.027292497 0.0047927685 -0.017062783
		 -0.0056195296 0.00020511821 -0.016973555 0.021268904 -0.0055072326 -0.017036498 0.021252543
		 -0.0055074207 -0.017099142 0.021235943 -0.0055075325 -0.017161548 0.021220177 -0.0055078156
		 -0.017224491 0.021203578 -0.0055079684 -0.01759252 -0.0057567973 0.00020353496 -0.017826274
		 -0.027396731 0.0047915615 -0.017862201 -0.034616187 0.0063245408 -0.017700106 -0.027364485
		 0.0047919303 -0.017341912 -0.0056918245 0.00020426884 -0.017252386 0.021196723 -0.0055081025
		 -0.017315328 0.021180451 -0.0055082813 -0.017378092 0.021163821 -0.0055083856 -0.017440856
		 0.021147758 -0.0055086389 -0.01750356 0.021131814 -0.0055087954 -0.017871797 -0.0058287363
		 0.00020270795 -0.01810509 -0.027469289 0.0047907382 -0.018141359 -0.034688421 0.0063237324
		 -0.017979041 -0.027436905 0.0047911182 -0.017620385 -0.005763825 0.0002033934 -0.017531216
		 0.021124452 -0.0055088773 -0.017594397 0.02110824 -0.0055090934 -0.017656982 0.0210917
		 -0.0055092722 -0.017719686 0.021075696 -0.0055094808 -0.017782331 0.021059483 -0.0055096596
		 -0.018150657 -0.0059012119 0.00020186603 -0.01838398 -0.027541451 0.0047898591 -0.018419594
		 -0.034760736 0.006322816 -0.018258289 -0.02750887 0.0047903061 -0.017899394 -0.0058363676
		 0.00020261109 -0.017810404 0.021052301 -0.0055097044 -0.017873168 0.021036327 -0.0055100024
		 -0.017935574 0.021019578 -0.0055099875 -0.017998397 0.021003634 -0.0055102408;
	setAttr ".tk[332:497]" -0.018061101 0.020987093 -0.0055104494 -0.01842922 -0.0059733335
		 0.00020104647 -0.018662453 -0.027613681 0.0047890395 -0.018698305 -0.034832709 0.006322071
		 -0.018537015 -0.027580902 0.0047894567 -0.018178701 -0.0059080701 0.00020183623 -0.018089056
		 0.020979881 -0.0055106133 -0.018152118 0.020964175 -0.0055107325 -0.018214703 0.020947337
		 -0.0055108666 -0.018277407 0.02093181 -0.0055111051 -0.018340051 0.020915061 -0.0055113137
		 -0.018708706 -0.0060457662 0.000200212 -0.018941537 -0.027685538 0.0047881603 -0.01897794
		 -0.034904957 0.0063212216 -0.018816352 -0.027653012 0.0047886223 -0.018457502 -0.0059805512
		 0.00020094216 -0.018368125 0.02090776 -0.0055114031 -0.018431067 0.020891607 -0.0055116415
		 -0.018493652 0.020875186 -0.0055117905 -0.018555999 0.020859212 -0.0055120885 -0.01861912
		 0.020842552 -0.0055121183 -0.018987119 -0.0061177574 0.00019940734 -0.019220278 -0.027757801
		 0.0047874451 -0.019257486 -0.034977257 0.0063203573 -0.019094363 -0.027725622 0.0047878027
		 -0.018736571 -0.0060530305 0.00020003319 -0.018647075 0.020835608 -0.0055122077 -0.018709838
		 0.020819336 -0.0055124164 -0.018772304 0.020802796 -0.0055125356 -0.018835366 0.020786613
		 -0.0055127442 -0.01889807 0.020770639 -0.0055130124 -0.019266695 -0.0061897617 0.00019863248
		 -0.019499689 -0.027830377 0.0047866106 -0.019535571 -0.035049513 0.0063196421 -0.01937443
		 -0.027797736 0.0047868788 -0.019014925 -0.0061250869 0.00019922853 -0.018925905 0.020763576
		 -0.0055130422 -0.018988729 0.020747095 -0.0055132806 -0.019051373 0.020730942 -0.0055133402
		 -0.019114017 0.020715266 -0.0055136681 -0.019176781 0.020698339 -0.0055139065 -0.019545168
		 -0.0062623713 0.00019776821 -0.019778699 -0.027902029 0.0047857165 -0.019814163 -0.035121441
		 0.0063187778 -0.019652769 -0.027870052 0.0047861338 -0.019293875 -0.0061972197 0.00019842386
		 -0.019205093 0.020691454 -0.0055137873 -0.01926744 0.020674944 -0.0055140853 -0.019330621
		 0.020658702 -0.0055143237 -0.019393027 0.020642728 -0.0055145919 -0.019455433 0.020626277
		 -0.0055145919 -0.019824028 -0.0063340664 0.00019678473 -0.020057783 -0.027974561
		 0.0047848523 -0.020093769 -0.035193846 0.0063177943 -0.019931719 -0.027942069 0.0047851801
		 -0.019573271 -0.0062693432 0.0001976192 -0.012433523 -0.058585957 -0.0022119284 0.010898225
		 -0.16615403 -0.00079324841 0.01105164 -0.16611433 -0.00079280138 0.013769686 -0.069701195
		 0.0016717315 0.015497386 -0.0077294111 0.0025426745 0.013895214 -0.069668829 0.0016722679
		 0.011302628 -0.16604978 -0.00079208612 0.011330541 -0.16604209 -0.00079184771 0.014048636
		 -0.069629192 0.0016726255 0.015776098 -0.0076575279 0.0025434196 0.014174134 -0.069596946
		 0.0016729236 0.011581529 -0.1659773 -0.00079122186 0.011609439 -0.16597027 -0.00079101324
		 0.014327675 -0.069556832 0.0016733706 0.016055405 -0.007584691 0.0025443733 0.014453083
		 -0.069524407 0.0016737282 0.011860434 -0.16590524 -0.00079041719 0.011888348 -0.16589791
		 -0.00079029799 0.014606476 -0.06948483 0.0016742051 0.016333938 -0.0075126886 0.0025451183
		 0.014732033 -0.069452226 0.0016744733 0.012139328 -0.16583282 -0.00078955293 0.012167249
		 -0.16582584 -0.00078943372 0.014885336 -0.069412529 0.0016750395 0.016613305 -0.0074407458
		 0.0025458634 0.015010893 -0.069380283 0.0016754568 0.012418229 -0.16576117 -0.00078868866
		 0.012446146 -0.16575372 -0.00078861415 0.015164405 -0.069340527 0.0016759038 0.016892254
		 -0.0073689818 0.0025467873 0.015289754 -0.069307983 0.0016762614 0.012697142 -0.16568846
		 -0.00078783929 0.012725048 -0.16568154 -0.00078779459 0.015443116 -0.069268227 0.0016767532
		 0.017170906 -0.0072962046 0.0025475919 0.015568644 -0.069235682 0.0016771406 0.012976039
		 -0.16561633 -0.00078709424 0.013003953 -0.16560918 -0.00078699738 0.015722096 -0.069195926
		 0.0016775876 0.017449915 -0.0072244406 0.0025484189 0.015847534 -0.069163322 0.0016779378
		 0.013254941 -0.16554433 -0.00078624487 0.01328285 -0.16553718 -0.00078610331 0.016000897
		 -0.069123924 0.0016784035 0.017728448 -0.0071519613 0.0025492124 0.016126484 -0.069091499
		 0.001678735 0.013533847 -0.16547209 -0.00078542717 0.013561759 -0.16546494 -0.00078528933
		 0.016279995 -0.069051504 0.0016792398 0.018007398 -0.0070795417 0.0025500772 0.016405314
		 -0.069019377 0.0016796347 0.013812747 -0.16539985 -0.00078457221 0.013840655 -0.16539258
		 -0.00078449026 0.016558856 -0.068979234 0.0016800463 0.018286526 -0.0070073903 0.0025508925
		 0.016684264 -0.068947136 0.0016804449 0.014091644 -0.16532773 -0.00078373402 0.014119554
		 -0.16532046 -0.00078364462 0.016837656 -0.068907231 0.0016808957 0.018565357 -0.0069354773
		 0.0025517717 0.016963035 -0.068874776 0.0016812682 0.014370546 -0.16525555 -0.00078289211
		 0.014398465 -0.16524845 -0.0007828325 0.017116606 -0.06883496 0.00168176 0.018844306
		 -0.0068632364 0.0025525987 0.017241985 -0.068802893 0.0016821623 0.014649453 -0.16518331
		 -0.00078207254 0.014677368 -0.16517591 -0.00078205764 0.017395467 -0.068762958 0.0016825348
		 0.019123197 -0.0067909956 0.0025535226 0.017521024 -0.068730712 0.0016829222 0.014928354
		 -0.16511106 -0.00078132749 0.014956266 -0.16510397 -0.00078114867 0.017674357 -0.068690658
		 0.0016833991 0.019402266 -0.0067187548 0.002554208 0.017799914 -0.068658054 0.0016838312
		 0.015207253 -0.16503912 -0.00078043342 0.015235174 -0.16503161 -0.00078031421 0.017953366
		 -0.068618715 0.0016841888 0.019681036 -0.0066466928 0.0025550425 0.018078655 -0.068586409
		 0.0016846359 0.015486158 -0.16496688 -0.00077942014 0.015514072 -0.16495955 -0.00077947974
		 0.018232256 -0.068546176 0.0016850233 0.019959867 -0.0065742135 0.002555728 0.018357724
		 -0.068514228 0.0016854703 0.015765063 -0.16489434 -0.00077882409 0.015792988 -0.16488677
		 -0.00077873468 0.018511117 -0.068474054 0.0016857684 0.020238698 -0.0065024495 0.0025568604
		 0.018636584 -0.068441808 0.0016861856 0.016043957 -0.16482258 -0.00077790022 0.016071875
		 -0.16481531 -0.00077781081 0.018790036 -0.068402231 0.0016866624 0.020517886 -0.0064299703
		 0.0025575757 0.018915594 -0.068369508 0.0016870499 0.016322868 -0.1647498 -0.00077709556
		 0.016476287 -0.16471022 -0.00077670813 -0.0068554766 -0.057142332 -0.0021952987 -0.0052945428
		 0.0083911419 -0.0020913184 -0.0055052042 -0.0024531335 0.00020220876 -0.0056173801
		 -0.0060870349 0.00096842647 -0.0056307316 -0.0024854094 0.00020182133 -0.0055455212
		 0.0083265752 -0.0020923018 -0.0055734348 0.0083191693 -0.0020922124 -0.0057841837
		 -0.0025255382 0.0002014935 -0.0058962107 -0.0061596334 0.000967592 -0.0059096515
		 -0.0025578141 0.00020101666 -0.0058244262 0.0082541406 -0.0020930171 -0.0058523398
		 0.0082469881 -0.0020931661;
	setAttr ".tk[498:663]" -0.0060631037 -0.0025977492 0.00020048022 -0.0061752796
		 -0.0062315911 0.00096687675 -0.0061886013 -0.0026300251 0.0002002418 -0.0061033256
		 0.0081820488 -0.0020938516 -0.0061312541 0.008174479 -0.0020939708 -0.0063419342
		 -0.0026697069 0.00019979477 -0.0064542294 -0.0063037276 0.00096610188 -0.0064673722
		 -0.0027022213 0.00019955635 -0.00638224 0.0081096739 -0.0020947456 -0.0064101443
		 0.0081026107 -0.0020947456 -0.0066207051 -0.0027419031 0.00019904971 -0.0067330599
		 -0.0063761324 0.00096514821 -0.0067462921 -0.0027746409 0.00019857287 -0.0066611376
		 0.0080377907 -0.0020955652 -0.0066890586 0.008030355 -0.0020956397 -0.0068996251
		 -0.0028140992 0.00019812584 -0.0070118904 -0.0064481646 0.00096432865 -0.0070250928
		 -0.0028466582 0.00019779801 -0.0069400389 0.0079654753 -0.0020963997 -0.0069679506
		 0.0079581887 -0.0020965189 -0.0071786344 -0.0028862208 0.00019733608 -0.0072908998
		 -0.0065204799 0.00096356869 -0.0073042512 -0.0029187053 0.00019696355 -0.0072189337
		 0.0078932196 -0.0020971745 -0.0072468501 0.0078859925 -0.0020972788 -0.0074575543
		 -0.0029584765 0.00019644946 -0.0075696707 -0.0065924972 0.00096268952 -0.0075830519
		 -0.0029909909 0.00019610673 -0.007497835 0.0078210533 -0.0020980164 -0.0075257579
		 0.0078137815 -0.0020980984 -0.0077363849 -0.0030306727 0.00019564852 -0.0078487396
		 -0.0066647828 0.00096187741 -0.0078620017 -0.0030631125 0.00019526482 -0.0077767372
		 0.0077489167 -0.0020988565 -0.0078046527 0.0077417344 -0.002098931 -0.0080153048
		 -0.003102839 0.00019480288 -0.0081275702 -0.0067369342 0.00096104387 -0.0081408322
		 -0.0031352937 0.00019443221 -0.008055646 0.0076767206 -0.0020996742 -0.0080835577
		 0.0076694787 -0.0020997822 -0.0082942247 -0.0031750649 0.00019397587 -0.0084065795
		 -0.0068091303 0.00096020848 -0.0084196627 -0.0032074898 0.00019356981 -0.0083345454
		 0.0076045394 -0.0021004975 -0.0083624665 0.0075972676 -0.0021006092 -0.0085729957
		 -0.0032471716 0.00019311905 -0.008685112 -0.0068812817 0.00095937401 -0.0086984038
		 -0.0032797903 0.00019272417 -0.0086134393 0.0075324774 -0.0021013692 -0.0086413659
		 0.0075249821 -0.0021014065 -0.0088520646 -0.0033194125 0.00019229949 -0.0089641213
		 -0.0069535375 0.00095851719 -0.008977592 -0.0033517629 0.00019189715 -0.0088923555
		 0.0074601173 -0.0021021962 -0.0089202616 0.0074530542 -0.0021022558 -0.0091309845
		 -0.0033914596 0.00019150972 -0.0092426538 -0.0070255995 0.00095769763 -0.0092564821
		 -0.0034241378 0.00019106269 -0.0091712438 0.0073878467 -0.0021030307 -0.0091991723
		 0.0073805004 -0.0021030307 -0.0094097853 -0.003463611 0.00019060075 -0.0095219612
		 -0.0070976913 0.00095683336 -0.0095354617 -0.0034962147 0.00019025803 -0.0094501469
		 0.0073159039 -0.0021037459 -0.0094780643 0.0073084533 -0.0021039546 -0.0096886754
		 -0.0035358965 0.00018972158 -0.0098010898 -0.0071701556 0.0009559989 -0.0098142624
		 -0.0035686046 0.00018954277 -0.009729052 0.0072435886 -0.0021047294 -0.0097569618
		 0.0072365999 -0.0021046996 -0.0099676251 -0.003607899 0.00018912554 -0.010079622
		 -0.0072424263 0.00095525384 -0.010093153 -0.0036408752 0.00018855929 -0.010007955
		 0.0071714073 -0.0021055937 -0.010035867 0.0071644336 -0.0021056831 -0.010246485 -0.0036803633
		 0.00018817186 -0.010358453 -0.007314384 0.00095441937 -0.010371953 -0.0037127584
		 0.00018784404 -0.010286871 0.0070989728 -0.0021062195 -0.010314777 0.0070919693 -0.0021063685
		 -0.010525376 -0.0037526935 0.0001873076 -0.010637581 -0.0073863119 0.00095361471
		 -0.010651022 -0.0037852526 0.00018680096 -0.010565767 0.0070267618 -0.0021071434
		 0.011365816 -0.065529823 0.00064527988 0.012795806 -0.016214907 0.0041902661 0.012658596
		 -0.021657884 0.0053395927 0.01267004 -0.016247392 0.0041897297 0.011114836 -0.065595031
		 0.00064459443 0.010961413 -0.065635085 0.000644207 -0.013459265 0.0002822876 -0.00084102154
		 -0.013305813 0.00032141805 -0.00084030628 -0.013465047 -0.015904546 0.0026008487
		 -0.013476849 -0.021315187 0.0037506521 -0.013339341 -0.01587221 0.0026011169 -0.013054848
		 0.00038674474 -0.00083950162 -0.013026938 0.00039428473 -0.00083947182 -0.013186157
		 -0.015832424 0.0026017427 -0.013197064 -0.021242797 0.0037514269 -0.013060689 -0.015800178
		 0.002601862 -0.012775928 0.00045830011 -0.00083893538 -0.012747943 0.00046592951
		 -0.00083860755 -0.012906969 -0.015760154 0.0026025176 -0.012918472 -0.021170557 0.0037522316
		 -0.01278168 -0.015727967 0.002602756 -0.012497023 0.00053086877 -0.00083783269 -0.012469098
		 0.00053822994 -0.00083780289 -0.012628019 -0.015687853 0.0026032627 -0.012639403
		 -0.021098137 0.0037530959 -0.012502611 -0.015655398 0.0026036799 -0.012218162 0.0006031394
		 -0.00083711743 -0.012190238 0.00061058998 -0.00083687901 -0.012349427 -0.015615791
		 0.0026041567 -0.012360573 -0.021026284 0.0037539601 -0.012223601 -0.015583247 0.0026044399
		 -0.011939257 0.00067543983 -0.00083626807 -0.011911228 0.00068232417 -0.00083614886
		 -0.012070537 -0.01554361 0.0026049316 -0.012082219 -0.020953894 0.0037547797 -0.011944771
		 -0.015511125 0.0026053339 -0.011660367 0.00074759126 -0.00083532929 -0.011632457
		 0.00075486302 -0.00083522499 -0.011791646 -0.015471578 0.002605781 -0.011802912 -0.020881712
		 0.0037555248 -0.011666119 -0.015439034 0.0026061386 -0.011381403 0.00081956387 -0.00083464384
		 -0.011353552 0.00082704425 -0.00083444268 -0.011512697 -0.015399337 0.0026066154
		 -0.011524081 -0.020809799 0.0037563965 -0.011387169 -0.015366763 0.0026069954 -0.011102498
		 0.00089195371 -0.00083369017 -0.011074647 0.00089901686 -0.00083363801 -0.011233807
		 -0.015327066 0.0026074462 -0.011244774 -0.020737439 0.0037572347 -0.011108339 -0.015294492
		 0.0026078112 -0.010823607 0.00096407533 -0.00083289295 -0.010795712 0.00097113848
		 -0.00083281845 -0.010954976 -0.015254885 0.0026082601 -0.010965943 -0.020665288 0.0037580617
		 -0.010829329 -0.015222371 0.0026086438 -0.010544688 0.0010361671 -0.00083204545 -0.010516807
		 0.0010434389 -0.00083196722 -0.010675907 -0.015182644 0.0026090816 -0.010687232 -0.020593047
		 0.0037588999 -0.01055032 -0.015150219 0.0026094951 -0.010265797 0.0011083484 -0.00083121657
		 -0.010237858 0.001115799 -0.00083117187 -0.010397136 -0.015110642 0.0026098788 -0.010408521
		 -0.020520777 0.0037596971 -0.010271609 -0.015078127 0.0026103109 -0.0099868923 0.0011806786
		 -0.00083039701 -0.0099589676 0.001187861 -0.00083033741 -0.010118067 -0.015038401
		 0.0026106983 -0.010129094 -0.020448655 0.0037605911 -0.0099927187 -0.015005678 0.0026111156
		 -0.0097080022 0.0012528598 -0.00082954764 -0.0096800923 0.0012601912 -0.00082950294
		 -0.0098392963 -0.014966309 0.0026115775 -0.0098507404 -0.020376325 0.0037614256 -0.0097137094
		 -0.014933646 0.0026119351 -0.0094291568 0.0013248622 -0.00082869828 -0.0094011724
		 0.0013320148 -0.00082872808 -0.0095604658 -0.014894277 0.0026123524 -0.0095717907
		 -0.020304322 0.0037622005 -0.0094347 -0.014861733 0.0026127994 -0.0091501474 0.0013972223
		 -0.00082790852;
	setAttr ".tk[664:829]" -0.009122327 0.001404345 -0.00082784891 -0.0092814565
		 -0.014821857 0.0026132166 -0.009292841 -0.020231962 0.0037631094 -0.0091559291 -0.014789164
		 0.0026136935 -0.0088713467 0.0014691949 -0.00082710385 -0.0088433623 0.0014766753
		 -0.00082710385 -0.0090022087 -0.014749408 0.0026140511 -0.0090140104 -0.020160228
		 0.0037637949 -0.008877039 -0.01471734 0.0026145279 -0.0085923672 0.0015415251 -0.00082632899
		 -0.0085645169 0.0015487671 -0.00082615018 -0.0087234974 -0.014677167 0.0026147962
		 -0.0087354183 -0.020087779 0.0037647188 -0.0085981488 -0.01464501 0.0026153028 -0.0083135664
		 0.001613766 -0.00082549453 -0.0082855672 0.0016211569 -0.0008251369 -0.008444488
		 -0.014604986 0.0026157796 -0.008456111 -0.020015657 0.0037653744 -0.0083193183 -0.014572889
		 0.0026162565 -0.0080345869 0.0016859174 -0.00082451105 -0.0078812242 0.0017259717
		 -0.00082427263 0.016539484 -0.064190507 0.00066050887 0.016386122 -0.064230442 0.00066030025
		 0.01781565 -0.014915705 0.0042051077 0.017679214 -0.020358026 0.0053546131 0.017690539
		 -0.014947832 0.0042047501 0.016135156 -0.064295709 0.00065946579 0.016107231 -0.064302802
		 0.00065943599 0.017536938 -0.01498729 0.0042043328 0.017400026 -0.020430923 0.0053538084
		 0.017411411 -0.015020192 0.0042039156 0.015856147 -0.064367354 0.00065860152 0.015828282
		 -0.064374506 0.00065863132 0.017258108 -0.015059769 0.0042034984 0.017120838 -0.020502925
		 0.0053529441 0.017132401 -0.015092313 0.0042031407 0.015577316 -0.064440012 0.00065776706
		 0.015549362 -0.064446807 0.00065770745 0.016979456 -0.015132606 0.0042026639 0.016842127
		 -0.020575225 0.0053520799 0.016853631 -0.015164673 0.0042022765 0.015298367 -0.064512193
		 0.00065693259 0.015270472 -0.064519286 0.00065693259 0.016700208 -0.015204251 0.0042017698
		 0.016563058 -0.020647466 0.005351305 0.016574621 -0.015236378 0.0042013675 0.015019566
		 -0.064584196 0.00065611303 0.014991552 -0.064591348 0.00065608323 0.016421318 -0.01527673
		 0.0042010546 0.016284347 -0.020719171 0.0053503066 0.016295612 -0.015308976 0.0042005628
		 0.014740556 -0.064656258 0.00065530837 0.014712602 -0.064663589 0.00065521896 0.016142368
		 -0.015348613 0.0042001158 0.016005516 -0.02079165 0.0053495914 0.01601702 -0.015381038
		 0.0041998327 0.014461666 -0.06472832 0.0006545037 0.014433742 -0.064735949 0.00065440685
		 0.015863538 -0.015420675 0.0041993484 0.015726686 -0.020863533 0.005348742 0.015737832
		 -0.015453219 0.0041989684 0.014182776 -0.064800858 0.00065363199 0.014154822 -0.064808011
		 0.00065355748 0.015584648 -0.015492857 0.0041985363 0.015447855 -0.020936191 0.0053479634
		 0.015458941 -0.015525579 0.0041981637 0.013904005 -0.064873219 0.00065281615 0.013875961
		 -0.064879954 0.00065274537 0.015305758 -0.015564978 0.0041977027 0.015169263 -0.021008134
		 0.0053471401 0.015180409 -0.015597761 0.0041973181 0.013624936 -0.064945102 0.00065198727
		 0.013597041 -0.064952254 0.0006519109 0.015026689 -0.015637338 0.0041968338 0.014890313
		 -0.021080375 0.0053462572 0.014901161 -0.015670002 0.0041964836 0.013346016 -0.065017104
		 0.00065115094 0.013318181 -0.065024614 0.00065111369 0.014747918 -0.01570946 0.0041960329
		 0.014611006 -0.021152377 0.0053454787 0.014622569 -0.015742004 0.0041956455 0.013067126
		 -0.065089285 0.00065029413 0.013039321 -0.065096557 0.00065022707 0.014468968 -0.015781701
		 0.0041952431 0.014332414 -0.021224439 0.0053445697 0.014343381 -0.015814185 0.0041947514
		 0.012788296 -0.065161943 0.00064954162 0.012760311 -0.065168619 0.0006493926 0.014190137
		 -0.015853882 0.0041943341 0.014052987 -0.02129674 0.0053437501 0.014064789 -0.015886366
		 0.004194051 0.012509316 -0.065233588 0.00064869225 0.012481451 -0.065240979 0.00064852834
		 0.013911307 -0.015926123 0.0041936189 0.013774276 -0.021368504 0.0053429902 0.013785601
		 -0.015958369 0.0041933358 0.012230515 -0.065306187 0.00064784288 0.012202531 -0.065313339
		 0.00064769387 0.013632417 -0.015998125 0.0041927695 0.013495803 -0.0214414 0.0053422451
		 0.01350683 -0.01603049 0.0041923225 0.011951566 -0.065378249 0.00064691901 0.011923641
		 -0.065385759 0.00064712763 0.013353348 -0.016070187 0.0041919649 0.013216496 -0.021513522
		 0.0053412914 0.01322782 -0.016103208 0.0041915476 0.011672601 -0.06545043 0.00064605474
		 0.011644676 -0.065457463 0.00064605474 0.013074279 -0.016142964 0.0041910708 0.012937188
		 -0.021585524 0.005340457 0.01294899 -0.016174972 0.0041908324 0.011393771 -0.065522134
		 0.00064533949 -0.013275027 0.013762698 -0.003696233 0.011145532 -0.052154303 -0.0022116601
		 0.011298984 -0.052114844 -0.0022113919 0.013002165 0.0080612302 -0.00095978379 0.013040204
		 0.0062683821 -0.00057643652 0.01312767 0.0080937147 -0.00095954537 0.011550009 -0.052049279
		 -0.0022103488 0.011577874 -0.052041769 -0.0022104383 0.013281096 0.0081337094 -0.00095894933
		 0.013319105 0.0063407421 -0.00057566166 0.013406541 0.0081655979 -0.00095868111 0.011828959
		 -0.051977217 -0.0022096634 0.011856765 -0.051970124 -0.002209574 0.01355999 0.0082056522
		 -0.00095823407 0.013598012 0.0064131021 -0.00057482719 0.013685495 0.0082384348 -0.00095787644
		 0.0121077 -0.051905453 -0.0022087395 0.012135684 -0.051897764 -0.0022088289 0.013838876
		 0.0082778931 -0.0009573102 0.013876906 0.0064845085 -0.00057396293 0.013964348 0.0083100796
		 -0.00095704198 0.012386858 -0.051832974 -0.0022080541 0.012414634 -0.051825762 -0.0022078753
		 0.014117785 0.0083502531 -0.00095650554 0.014155822 0.006557405 -0.00057297945 0.014243264
		 0.0083821416 -0.00095614791 0.01266551 -0.051760852 -0.0022071153 0.012693554 -0.051753342
		 -0.002207011 0.014396667 0.0084220171 -0.00095573068 0.014434712 0.0066293478 -0.00057223439
		 0.014522169 0.008454442 -0.00095535815 0.01294449 -0.051688313 -0.0022063106 0.012972414
		 -0.051681638 -0.0022062957 0.014675535 0.0084940791 -0.00095488131 0.014713621 0.0067015886
		 -0.00057148933 0.014801115 0.0085266232 -0.00095450878 0.013223529 -0.051616251 -0.0022055358
		 0.013251394 -0.051609337 -0.0022054091 0.0149545 0.0085664988 -0.00095400959 0.014992516
		 0.0067737103 -0.00057061762 0.015079983 0.0085993409 -0.00095368177 0.0135023 -0.051544189
		 -0.0022046641 0.013530254 -0.051536798 -0.0022045895 0.01523339 0.0086386204 -0.00095322356
		 0.015271414 0.0068457127 -0.00056979805 0.015358891 0.0086711645 -0.00095281377 0.013781309
		 -0.051472068 -0.0022038575 0.013809085 -0.051464915 -0.0022037588 0.015512295 0.0087111592
		 -0.00095236208 0.015550315 0.0069180727 -0.0005689403 0.01563777 0.0087432861 -0.00095199421
		 0.014060169 -0.051399767 -0.0022030268 0.014088184 -0.051392674 -0.0022029448 0.015791181
		 0.0087831616 -0.000951536;
	setAttr ".tk[830:969]" 0.01582922 0.0069901347 -0.00056813285 0.01591666 0.0088154674
		 -0.00095117465 0.01433897 -0.051327527 -0.002202183 0.014366984 -0.051320314 -0.0022021011
		 0.016070083 0.0088555217 -0.00095073134 0.016108137 0.0070624948 -0.00056728721 0.016195577
		 0.0088877678 -0.00095030665 0.01461792 -0.051255465 -0.0022013858 0.014645815 -0.051248312
		 -0.0022012293 0.016348995 0.0089274645 -0.00094982982 0.016387023 0.0071346164 -0.00056640804
		 0.016474478 0.0089597106 -0.00094950199 0.01489687 -0.051183105 -0.0022005737 0.014924914
		 -0.051176429 -0.0022004843 0.016627882 0.0089994669 -0.00094904006 0.016665939 0.0072072744
		 -0.00056560338 0.016753402 0.0090321898 -0.00094872713 0.015175819 -0.051110983 -0.0021996945
		 0.015203744 -0.051103771 -0.00219962 0.016906794 0.0090719461 -0.00094822049 0.016944828
		 0.0072787404 -0.00056478381 0.017032284 0.0091043115 -0.00094786286 0.015454769 -0.05103898
		 -0.0021988451 0.015482634 -0.051031768 -0.0021987259 0.017185703 0.009143889 -0.00094747543
		 0.017223736 0.0073511004 -0.00056403875 0.017311193 0.0091761947 -0.000947088 0.015733361
		 -0.050966442 -0.0021980405 0.015761465 -0.050959349 -0.0021978617 0.017464612 0.0092163086
		 -0.00094664097 0.017502634 0.0074234605 -0.00056320429 0.017590087 0.0092489123 -0.00094625354
		 0.016012341 -0.050894141 -0.0021971166 0.016040415 -0.050887108 -0.0021971464 0.017743487
		 0.0092884898 -0.00094589591 0.017781535 0.0074956417 -0.00056228042 0.017868999 0.0093209147
		 -0.00094527006 0.01629135 -0.050822198 -0.002196461 0.016319305 -0.050815403 -0.0021963418
		 0.018022422 0.0093607903 -0.00094488263 0.018060451 0.0075680614 -0.00056147575 0.018147904
		 0.0093930364 -0.000944525 0.01657021 -0.050750256 -0.0021955669 0.016723573 -0.050710201
		 -0.0021950006 -0.0076969266 0.015206248 -0.0036798716 -0.0078503191 0.015166223 -0.0036804676
		 -0.0079871565 0.0097356141 -0.0025336146 -0.0080746058 0.0079106092 -0.0021504462
		 -0.0081126317 0.0097035468 -0.0025339723 -0.0081014335 0.015101463 -0.003681004 -0.0081294477
		 0.015094072 -0.0036811531 -0.0082660466 0.009663552 -0.0025343299 -0.0083535165 0.0078383833
		 -0.0021513999 -0.0083915293 0.0096313655 -0.0025347173 -0.0083804131 0.015029058
		 -0.0036819577 -0.0084082782 0.015021831 -0.0036820769 -0.0085449368 0.0095912516
		 -0.0025351942 -0.0086324215 0.0077660978 -0.0021522045 -0.0086704493 0.009558931
		 -0.002535671 -0.0086592138 0.01495716 -0.0036827326 -0.008687079 0.014949456 -0.0036828816
		 -0.0088238418 0.0095193982 -0.0025359988 -0.0089113116 0.0076942444 -0.0021529496
		 -0.0089493468 0.0094867051 -0.0025363863 -0.0089380741 0.014884561 -0.0036834478
		 -0.0089661479 0.014877409 -0.0036836863 -0.0091027841 0.0094469041 -0.0025369227
		 -0.009190226 0.00762178 -0.0021538734 -0.0092282519 0.0094143897 -0.0025371909 -0.0092169642
		 0.01481235 -0.0036844909 -0.009244889 0.014805257 -0.0036844909 -0.0093816444 0.0093748868
		 -0.0025376976 -0.0094691236 0.007549718 -0.0021546781 -0.0095071718 0.0093423277
		 -0.0025381744 -0.0094959736 0.014740452 -0.0036852658 -0.0095238984 0.014733225 -0.0036853254
		 -0.0096605867 0.0093028098 -0.0025385767 -0.0097480249 0.0074773431 -0.0021554828
		 -0.0097860619 0.0092702359 -0.0025389344 -0.0097748935 0.014668241 -0.0036861151
		 -0.0098026395 0.014660805 -0.0036861598 -0.0099394843 0.0092303604 -0.0025393814
		 -0.010026924 0.0074052811 -0.0021563396 -0.010064952 0.0091980249 -0.0025397539 -0.010053873
		 0.014595971 -0.0036868975 -0.010081798 0.014588848 -0.0036870092 -0.010218389 0.0091583431
		 -0.0025401972 -0.010305833 0.0073331296 -0.0021571703 -0.010343887 0.0091259032 -0.0025406107
		 -0.010332614 0.014523745 -0.0036877245 -0.010360509 0.014516518 -0.0036878251 -0.010497257
		 0.0090862811 -0.0025410298 -0.010584731 0.0072609931 -0.0021580039 -0.010622792 0.0090536624
		 -0.0025414042 -0.010611534 0.014451608 -0.0036885552 -0.010639459 0.014444351 -0.0036886521
		 -0.010776147 0.0090138912 -0.002541855 -0.010863634 0.007188797 -0.0021588095 -0.010901652
		 0.0089815408 -0.0025422499 -0.010890335 0.014379397 -0.0036893636 -0.010918349 0.014372319
		 -0.0036894754 -0.011055097 0.0089418143 -0.0025426894 -0.011142537 0.0071165711 -0.0021596849
		 -0.011180557 0.0089093 -0.002543062 -0.011169314 0.01430729 -0.0036902204 -0.01119709
		 0.014300048 -0.0036903173 -0.011333965 0.0088696331 -0.0025435239 -0.011421437 0.0070444345
		 -0.0021604896 -0.0114595 0.0088369995 -0.0025439113 -0.011448443 0.01423502 -0.0036910623
		 -0.01147607 0.014227733 -0.0036910921 -0.011612833 0.0087975115 -0.0025443286 -0.011700345
		 0.0069721043 -0.0021612942 -0.011738345 0.0087649226 -0.0025447756 -0.011727184 0.01416266
		 -0.003691867 -0.011755168 0.014155731 -0.0036920309 -0.011891767 0.0087251812 -0.0025451332
		 -0.011979245 0.0068999678 -0.0021620542 -0.01201728 0.0086928457 -0.0025455356 -0.012006104
		 0.014090881 -0.0036926568 -0.012034059 0.01408343 -0.0036927462 -0.012170702 0.0086529851
		 -0.0025460124 -0.012258139 0.006828025 -0.0021630228 -0.01229617 0.0086205602 -0.0025464594
		 -0.012284905 0.014018461 -0.0036936402 -0.012312829 0.014011234 -0.0036935806 -0.012449607
		 0.00858064 -0.0025469065 -0.012537047 0.0067556053 -0.0021638274 -0.012575068 0.0085485131
		 -0.0025472045 -0.012563884 0.01394628 -0.0036943555 -0.012591749 0.01393871 -0.0036945343
		 -0.012728468 0.0085084587 -0.0025477111 -0.01281595 0.006683439 -0.0021646023 -0.012854002
		 0.0084762275 -0.0025481582 -0.012842804 0.013874605 -0.0036952794 -0.012870699 0.013867199
		 -0.0036952794 -0.013007388 0.0084362626 -0.0025484562 -0.013094862 0.0066110045 -0.0021653771
		 -0.013132915 0.0084039867 -0.0025489926 -0.013121635 0.013801768 -0.0036959946;
createNode polyAutoProj -n "polyAutoProj4";
	rename -uid "234210A4-45F3-664B-F386-56BB80FA9364";
	setAttr ".cch" yes;
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:1167]";
	setAttr ".ix" -type "matrix" 1 0 0 0 0 2.3813771922513434 0 0 0 0 70.965431682374785 0
		 0 16.378085060043542 0 1;
	setAttr ".s" -type "double3" 71.482325946418229 71.482325946418229 71.482325946418229 ;
	setAttr ".ps" 0.20000000298023224;
	setAttr ".dl" yes;
createNode polyTweak -n "polyTweak17";
	rename -uid "A33F57FF-4D8B-3255-B4A4-78B160FBD253";
	setAttr ".uopa" yes;
	setAttr -s 98 ".tk";
	setAttr ".tk[1]" -type "float3" 0.27187935 0 0 ;
	setAttr ".tk[7]" -type "float3" 0.26914671 0 0 ;
	setAttr ".tk[203]" -type "float3" 0.26934484 0 0 ;
	setAttr ".tk[204]" -type "float3" -0.1363245 0 0 ;
	setAttr ".tk[205]" -type "float3" -0.27187935 0 0 ;
	setAttr ".tk[206]" -type "float3" -0.13638607 0 0 ;
	setAttr ".tk[207]" -type "float3" 0.26922223 0 0 ;
	setAttr ".tk[213]" -type "float3" 0.26948151 0 0 ;
	setAttr ".tk[214]" -type "float3" -0.13618779 0 0 ;
	setAttr ".tk[215]" -type "float3" -0.27174267 0 0 ;
	setAttr ".tk[216]" -type "float3" -0.13624957 0 0 ;
	setAttr ".tk[217]" -type "float3" 0.26935849 0 0 ;
	setAttr ".tk[223]" -type "float3" 0.26961809 0 0 ;
	setAttr ".tk[224]" -type "float3" -0.13605107 0 0 ;
	setAttr ".tk[225]" -type "float3" -0.27160642 0 0 ;
	setAttr ".tk[226]" -type "float3" -0.13611287 0 0 ;
	setAttr ".tk[227]" -type "float3" 0.26949498 0 0 ;
	setAttr ".tk[233]" -type "float3" 0.26975474 0 0 ;
	setAttr ".tk[234]" -type "float3" -0.13591434 0 0 ;
	setAttr ".tk[235]" -type "float3" -0.271469 0 0 ;
	setAttr ".tk[236]" -type "float3" -0.13597608 0 0 ;
	setAttr ".tk[237]" -type "float3" 0.26963189 0 0 ;
	setAttr ".tk[243]" -type "float3" 0.26989132 0 0 ;
	setAttr ".tk[244]" -type "float3" -0.13577822 0 0 ;
	setAttr ".tk[245]" -type "float3" -0.27133301 0 0 ;
	setAttr ".tk[246]" -type "float3" -0.13583939 0 0 ;
	setAttr ".tk[247]" -type "float3" 0.26976836 0 0 ;
	setAttr ".tk[253]" -type "float3" 0.27002797 0 0 ;
	setAttr ".tk[254]" -type "float3" -0.13564137 0 0 ;
	setAttr ".tk[255]" -type "float3" -0.2711964 0 0 ;
	setAttr ".tk[256]" -type "float3" -0.13570321 0 0 ;
	setAttr ".tk[257]" -type "float3" 0.26990497 0 0 ;
	setAttr ".tk[263]" -type "float3" 0.27016452 0 0 ;
	setAttr ".tk[264]" -type "float3" -0.13550469 0 0 ;
	setAttr ".tk[265]" -type "float3" -0.27105954 0 0 ;
	setAttr ".tk[266]" -type "float3" -0.13556619 0 0 ;
	setAttr ".tk[267]" -type "float3" 0.27004161 0 0 ;
	setAttr ".tk[273]" -type "float3" 0.27030128 0 0 ;
	setAttr ".tk[274]" -type "float3" -0.13536854 0 0 ;
	setAttr ".tk[275]" -type "float3" -0.27092302 0 0 ;
	setAttr ".tk[276]" -type "float3" -0.1354298 0 0 ;
	setAttr ".tk[277]" -type "float3" 0.27017796 0 0 ;
	setAttr ".tk[283]" -type "float3" 0.27043763 0 0 ;
	setAttr ".tk[284]" -type "float3" -0.13523173 0 0 ;
	setAttr ".tk[285]" -type "float3" -0.27078652 0 0 ;
	setAttr ".tk[286]" -type "float3" -0.1352932 0 0 ;
	setAttr ".tk[287]" -type "float3" 0.27031499 0 0 ;
	setAttr ".tk[293]" -type "float3" 0.27057451 0 0 ;
	setAttr ".tk[294]" -type "float3" -0.13509503 0 0 ;
	setAttr ".tk[295]" -type "float3" -0.27064979 0 0 ;
	setAttr ".tk[296]" -type "float3" -0.13515629 0 0 ;
	setAttr ".tk[297]" -type "float3" 0.2704514 0 0 ;
	setAttr ".tk[303]" -type "float3" 0.27071089 0 0 ;
	setAttr ".tk[304]" -type "float3" -0.13495822 0 0 ;
	setAttr ".tk[305]" -type "float3" -0.27051318 0 0 ;
	setAttr ".tk[306]" -type "float3" -0.13502005 0 0 ;
	setAttr ".tk[307]" -type "float3" 0.27058804 0 0 ;
	setAttr ".tk[313]" -type "float3" 0.27084771 0 0 ;
	setAttr ".tk[314]" -type "float3" -0.13482167 0 0 ;
	setAttr ".tk[315]" -type "float3" -0.27037632 0 0 ;
	setAttr ".tk[316]" -type "float3" -0.13488337 0 0 ;
	setAttr ".tk[317]" -type "float3" 0.27072451 0 0 ;
	setAttr ".tk[323]" -type "float3" 0.27098426 0 0 ;
	setAttr ".tk[324]" -type "float3" -0.13468508 0 0 ;
	setAttr ".tk[325]" -type "float3" -0.27024016 0 0 ;
	setAttr ".tk[326]" -type "float3" -0.1347466 0 0 ;
	setAttr ".tk[327]" -type "float3" 0.27086124 0 0 ;
	setAttr ".tk[333]" -type "float3" 0.27112076 0 0 ;
	setAttr ".tk[334]" -type "float3" -0.13454865 0 0 ;
	setAttr ".tk[335]" -type "float3" -0.27010357 0 0 ;
	setAttr ".tk[336]" -type "float3" -0.13461007 0 0 ;
	setAttr ".tk[337]" -type "float3" 0.27099797 0 0 ;
	setAttr ".tk[343]" -type "float3" 0.27125767 0 0 ;
	setAttr ".tk[344]" -type "float3" -0.13441193 0 0 ;
	setAttr ".tk[345]" -type "float3" -0.26996657 0 0 ;
	setAttr ".tk[346]" -type "float3" -0.13447326 0 0 ;
	setAttr ".tk[347]" -type "float3" 0.2711347 0 0 ;
	setAttr ".tk[353]" -type "float3" 0.2713941 0 0 ;
	setAttr ".tk[354]" -type "float3" -0.13427539 0 0 ;
	setAttr ".tk[355]" -type "float3" -0.26982972 0 0 ;
	setAttr ".tk[356]" -type "float3" -0.13433705 0 0 ;
	setAttr ".tk[357]" -type "float3" 0.27127132 0 0 ;
	setAttr ".tk[363]" -type "float3" 0.27153105 0 0 ;
	setAttr ".tk[364]" -type "float3" -0.13413852 0 0 ;
	setAttr ".tk[365]" -type "float3" -0.26969337 0 0 ;
	setAttr ".tk[366]" -type "float3" -0.13419986 0 0 ;
	setAttr ".tk[367]" -type "float3" 0.27140772 0 0 ;
	setAttr ".tk[373]" -type "float3" 0.27166739 0 0 ;
	setAttr ".tk[374]" -type "float3" -0.13400182 0 0 ;
	setAttr ".tk[375]" -type "float3" -0.26955694 0 0 ;
	setAttr ".tk[376]" -type "float3" -0.13406353 0 0 ;
	setAttr ".tk[377]" -type "float3" 0.27154425 0 0 ;
	setAttr ".tk[383]" -type "float3" 0.27180406 0 0 ;
	setAttr ".tk[384]" -type "float3" -0.13386513 0 0 ;
	setAttr ".tk[385]" -type "float3" -0.26941997 0 0 ;
	setAttr ".tk[386]" -type "float3" -0.1339269 0 0 ;
	setAttr ".tk[387]" -type "float3" 0.27168116 0 0 ;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "E62C37AF-458D-71AD-6BF8-3EB35BC5CC8A";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 16384\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 555\n            -height 335\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n"
		+ "            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n"
		+ "            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 16384\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n"
		+ "            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n"
		+ "            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 555\n            -height 335\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n"
		+ "            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 16384\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n"
		+ "            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n"
		+ "            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 555\n            -height 335\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 16384\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n"
		+ "            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n"
		+ "            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1117\n            -height 717\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n"
		+ "        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n"
		+ "            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n"
		+ "            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -selectCommand \"print(\\\"\\\")\" \n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n"
		+ "            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n"
		+ "            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n"
		+ "                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n"
		+ "                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -showRowButtons 1\n                -tangentScale 1\n                -tangentLineThickness 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n"
		+ "                -limitToSelectedCurves 0\n                -constrainDrag 0\n                -valueLinesToggle 0\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n"
		+ "                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 1\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n"
		+ "                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -hierarchyBelow 0\n                -selectionWindow 0 0 0 0 \n                $editorName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            cameraSequencer -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -showThumbnail 1\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n"
		+ "                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -showNamespace 1\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n"
		+ "                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n"
		+ "\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n"
		+ "                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n"
		+ "                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n"
		+ "\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"motionMakerEditorPanel\" (localizedPanelLabel(\"MotionMaker Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"MotionMaker Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.png\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 16384\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -excludeObjectPreset \\\"All\\\" \\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1117\\n    -height 717\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    -pluginObjects \\\"mayaUsdProxyShapeBaseDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 16384\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -excludeObjectPreset \\\"All\\\" \\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1117\\n    -height 717\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    -pluginObjects \\\"mayaUsdProxyShapeBaseDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 5 -size 12 -divisions 5 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "7B33A7F8-41F8-2A33-E247-1BACF60E7CEB";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 120 -ast 1 -aet 200 ";
	setAttr ".st" 6;
select -ne :time1;
	setAttr ".o" 1;
	setAttr ".unw" 1;
select -ne :hardwareRenderingGlobals;
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr ".fprt" yes;
	setAttr ".rtfm" 1;
select -ne :renderPartition;
	setAttr -s 2 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 6 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
select -ne :standardSurface1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :openPBR_shader1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :initialShadingGroup;
	setAttr -s 4 ".dsm";
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".ren" -type "string" "arnold";
	setAttr ".dss" -type "string" "openPBR_shader1";
select -ne :defaultResolution;
	setAttr ".pa" 1;
select -ne :defaultColorMgtGlobals;
	setAttr ".cfe" yes;
	setAttr ".cfp" -type "string" "<MAYA_RESOURCES>/OCIO-configs/Maya2022-default/config.ocio";
	setAttr ".vtn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".vn" -type "string" "ACES 1.0 SDR-video";
	setAttr ".dn" -type "string" "sRGB";
	setAttr ".wsn" -type "string" "ACEScg";
	setAttr ".otn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".potn" -type "string" "ACES 1.0 SDR-video (sRGB)";
select -ne :hardwareRenderGlobals;
	setAttr ".ctrs" 256;
	setAttr ".btrs" 512;
select -ne :ikSystem;
	setAttr -s 4 ".sol";
connectAttr "polyAutoProj1.out" "pCubeShape1.i";
connectAttr "polyTweakUV2.out" "pCylinderShape1.i";
connectAttr "polyTweakUV2.uvtk[0]" "pCylinderShape1.uvst[0].uvtw";
connectAttr "polyTweakUV1.out" "pPlaneShape1.i";
connectAttr "polyTweakUV1.uvtk[0]" "pPlaneShape1.uvst[0].uvtw";
connectAttr "polyAutoProj4.out" "pCubeShape2.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "polyTweak1.out" "polySplit1.ip";
connectAttr "polyCube1.out" "polyTweak1.ip";
connectAttr "polySplit1.out" "polySplit2.ip";
connectAttr "polySplit2.out" "polyExtrudeFace1.ip";
connectAttr "pCubeShape1.wm" "polyExtrudeFace1.mp";
connectAttr "polyTweak2.out" "polyExtrudeFace2.ip";
connectAttr "pCubeShape1.wm" "polyExtrudeFace2.mp";
connectAttr "polyExtrudeFace1.out" "polyTweak2.ip";
connectAttr "polyTweak3.out" "polyExtrudeFace3.ip";
connectAttr "pCubeShape1.wm" "polyExtrudeFace3.mp";
connectAttr "polyExtrudeFace2.out" "polyTweak3.ip";
connectAttr "polyTweak4.out" "polySplit3.ip";
connectAttr "polyExtrudeFace3.out" "polyTweak4.ip";
connectAttr "polySplit3.out" "polyExtrudeFace4.ip";
connectAttr "pCubeShape1.wm" "polyExtrudeFace4.mp";
connectAttr "polyTweak5.out" "polyExtrudeFace5.ip";
connectAttr "pCubeShape1.wm" "polyExtrudeFace5.mp";
connectAttr "polyExtrudeFace4.out" "polyTweak5.ip";
connectAttr "polyTweak6.out" "polyBevel1.ip";
connectAttr "pCubeShape1.wm" "polyBevel1.mp";
connectAttr "polyExtrudeFace5.out" "polyTweak6.ip";
connectAttr "polyBevel1.out" "polySoftEdge1.ip";
connectAttr "pCubeShape1.wm" "polySoftEdge1.mp";
connectAttr "polySoftEdge1.out" "polyAutoProj1.ip";
connectAttr "pCubeShape1.wm" "polyAutoProj1.mp";
connectAttr "polyTweak7.out" "polyExtrudeFace6.ip";
connectAttr "pCylinderShape1.wm" "polyExtrudeFace6.mp";
connectAttr "polyCylinder1.out" "polyTweak7.ip";
connectAttr "polyTweak8.out" "polyExtrudeFace7.ip";
connectAttr "pCylinderShape1.wm" "polyExtrudeFace7.mp";
connectAttr "polyExtrudeFace6.out" "polyTweak8.ip";
connectAttr "polyTweak9.out" "polyExtrudeFace8.ip";
connectAttr "pCylinderShape1.wm" "polyExtrudeFace8.mp";
connectAttr "polyExtrudeFace7.out" "polyTweak9.ip";
connectAttr "polyTweak10.out" "polyExtrudeFace9.ip";
connectAttr "pCylinderShape1.wm" "polyExtrudeFace9.mp";
connectAttr "polyExtrudeFace8.out" "polyTweak10.ip";
connectAttr "polyTweak11.out" "polyExtrudeFace10.ip";
connectAttr "pCylinderShape1.wm" "polyExtrudeFace10.mp";
connectAttr "polyExtrudeFace9.out" "polyTweak11.ip";
connectAttr "polyTweak12.out" "polyExtrudeFace11.ip";
connectAttr "pCylinderShape1.wm" "polyExtrudeFace11.mp";
connectAttr "polyExtrudeFace10.out" "polyTweak12.ip";
connectAttr "polyTweak13.out" "polySoftEdge2.ip";
connectAttr "pCylinderShape1.wm" "polySoftEdge2.mp";
connectAttr "polyExtrudeFace11.out" "polyTweak13.ip";
connectAttr "polySoftEdge2.out" "polySoftEdge3.ip";
connectAttr "pCylinderShape1.wm" "polySoftEdge3.mp";
connectAttr "polySoftEdge3.out" "polySoftEdge4.ip";
connectAttr "pCylinderShape1.wm" "polySoftEdge4.mp";
connectAttr "polySoftEdge4.out" "polySoftEdge5.ip";
connectAttr "pCylinderShape1.wm" "polySoftEdge5.mp";
connectAttr "polySoftEdge5.out" "polySoftEdge6.ip";
connectAttr "pCylinderShape1.wm" "polySoftEdge6.mp";
connectAttr "polyPlane1.out" "polyCircularize1.ip";
connectAttr "pPlaneShape1.wm" "polyCircularize1.mp";
connectAttr "polyCircularize1.out" "polyExtrudeFace12.ip";
connectAttr "curveShape1.ws" "polyExtrudeFace12.ipc";
connectAttr "pPlaneShape1.wm" "polyExtrudeFace12.mp";
connectAttr "polySoftEdge6.out" "polyAutoProj2.ip";
connectAttr "pCylinderShape1.wm" "polyAutoProj2.mp";
connectAttr "polyExtrudeFace12.out" "polyAutoProj3.ip";
connectAttr "pPlaneShape1.wm" "polyAutoProj3.mp";
connectAttr "polyAutoProj3.out" "polyTweakUV1.ip";
connectAttr "polyAutoProj2.out" "polyTweakUV2.ip";
connectAttr "polyCube2.out" "polyBevel2.ip";
connectAttr "pCubeShape2.wm" "polyBevel2.mp";
connectAttr "polyTweak14.out" "polySplit4.ip";
connectAttr "polyBevel2.out" "polyTweak14.ip";
connectAttr "polySplit4.out" "polySplit5.ip";
connectAttr "polySplit5.out" "polySplit6.ip";
connectAttr "polyTweak15.out" "polySoftEdge7.ip";
connectAttr "pCubeShape2.wm" "polySoftEdge7.mp";
connectAttr "polySplit6.out" "polyTweak15.ip";
connectAttr "polySoftEdge7.out" "polySoftEdge8.ip";
connectAttr "pCubeShape2.wm" "polySoftEdge8.mp";
connectAttr "polyTweak16.out" "polySplit7.ip";
connectAttr "polySoftEdge8.out" "polyTweak16.ip";
connectAttr "polyTweak17.out" "polyAutoProj4.ip";
connectAttr "pCubeShape2.wm" "polyAutoProj4.mp";
connectAttr "polySplit7.out" "polyTweak17.ip";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pCubeShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCylinderShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pPlaneShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape2.iog" ":initialShadingGroup.dsm" -na;
// End of misc models.ma
