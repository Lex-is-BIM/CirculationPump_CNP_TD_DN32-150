local params = Style.GetParameterValues().General
local DN = tostring(params.NominalDiameter)


function visible(param, visible)
    Style.GetParameter("General", param):SetVisible(visible)
end

local heights = {"HeightMax_32", "HeightMax_40", "HeightMax_50", "HeightMax_65", "HeightMax_80", "HeightMax_100",
                 "HeightMax_125", "HeightMax_150"}
for _, v in ipairs(heights) do
    visible(v, false)
end


local Hmax = ({
    DN32 = function()
        visible("HeightMax_32", true)
        return tostring(params.HeightMax_32)
    end,
    DN40 = function()
        visible("HeightMax_40", true)
        return tostring(params.HeightMax_40)
    end,
    DN50 = function()
        visible("HeightMax_50", true)
        return tostring(params.HeightMax_50)
    end,
    DN65 = function()
        visible("HeightMax_65", true)
        return tostring(params.HeightMax_65)
    end,
    DN80 = function()
        visible("HeightMax_80", true)
        return tostring(params.HeightMax_80)
    end,
    DN100 = function()
        visible("HeightMax_100", true)
        return tostring(params.HeightMax_100)
    end,
    DN125 = function()
        visible("HeightMax_125", true)
        return tostring(params.HeightMax_125)
    end,
    DN150 = function()
        visible("HeightMax_150", true)
        return tostring(params.HeightMax_150)
    end
})[DN]()


TK={
    DN32 = {
        Hmax_18 ={F0=140,F1=78,D=120,B1=170,B2=142,B3=125,B4=117,B5=144,H1=100,H2=189,H3=540,L1=340},
        Hmax_21 ={F0=140,F1=78,D=140,B1=190,B2=155,B3=125,B4=117,B5=144,H1=100,H2=199,H3=592,L1=340},
        Hmax_25 ={F0=140,F1=78,D=140,B1=190,B2=155,B3=125,B4=117,B5=144,H1=100,H2=199,H3=592,L1=340},
        Hmax_32 ={F0=140,F1=78,D=160,B1=197,B2=165,B3=125,B4=117,B5=144,H1=100,H2=205,H3=619,L1=340},
        Hmax_38 ={F0=140,F1=78,D=160,B1=230,B2=188,B3=144,B4=144,B5=144,H1=100,H2=207,H3=642,L1=440},
        Hmax_50 ={F0=140,F1=78,D=200,B1=260,B2=208,B3=144,B4=144,B5=144,H1=100,H2=227,H3=737,L1=440}},
    DN40 = {
        Hmax_16 ={F0=150,F1=88,D=120,B1=170,B2=142,B3=97,B4=96,B5=120,H1=68,H2=178,H3=497,L1=320},
        Hmax_18 ={F0=150,F1=88,D=140,B1=190,B2=155,B3=97,B4=96,B5=120,H1=68,H2=188,H3=549,L1=320},
        Hmax_20 ={F0=150,F1=88,D=140,B1=190,B2=155,B3=110,B4=95,B5=144,H1=100,H2=195,H3=588,L1=340},
        Hmax_25 ={F0=150,F1=88,D=160,B1=197,B2=165,B3=127,B4=115,B5=144,H1=100,H2=207,H3=621,L1=340},
        Hmax_30 ={F0=150,F1=88,D=160,B1=230,B2=188,B3=127,B4=115,B5=144,H1=100,H2=207,H3=642,L1=340},
        Hmax_36 ={F0=150,F1=88,D=200,B1=260,B2=208,B3=138,B4=125,B5=144,H1=110,H2=227,H3=747,L1=440},
        Hmax_48 ={F0=150,F1=88,D=200,B1=260,B2=208,B3=138,B4=125,B5=144,H1=110,H2=227,H3=747,L1=440}},
    DN50 = {
        Hmax_12 ={F0=165,F1=102,D=120,B1=170,B2=142,B3=117,B4=115,B5=144,H1=105,H2=174,H3=530,L1=340},
        Hmax_15 ={F0=165,F1=102,D=140,B1=190,B2=155,B3=117,B4=115,B5=144,H1=105,H2=174,H3=572,L1=340},
        Hmax_18 ={F0=165,F1=102,D=140,B1=190,B2=155,B3=117,B4=115,B5=144,H1=105,H2=174,H3=572,L1=340},
        Hmax_24 ={F0=165,F1=102,D=160,B1=197,B2=165,B3=117,B4=115,B5=144,H1=105,H2=184,H3=603,L1=340},
        Hmax_28 ={F0=165,F1=102,D=160,B1=230,B2=188,B3=129,B4=115,B5=144,H1=115,H2=198,H3=648,L1=340},
        Hmax_32 ={F0=165,F1=102,D=160,B1=197,B2=165,B3=128,B4=128,B5=144,H1=105,H2=181,H3=600,L1=400},
        Hmax_35 ={F0=165,F1=102,D=200,B1=260,B2=208,B3=129,B4=115,B5=144,H1=115,H2=218,H3=742,L1=340},
        Hmax_38 ={F0=165,F1=102,D=160,B1=230,B2=188,B3=128,B4=128,B5=144,H1=105,H2=181,H3=621,L1=400},
        Hmax_40 ={F0=165,F1=102,D=200,B1=260,B2=208,B3=171,B4=158,B5=144,H1=115,H2=215,H3=740,L1=440},
        Hmax_50 ={F0=165,F1=102,D=350,B1=330,B2=255,B3=171,B4=158,B5=144,H1=115,H2=245,H3=902,L1=440},
        Hmax_60 ={F0=165,F1=102,D=350,B1=330,B2=255,B3=171,B4=158,B5=144,H1=115,H2=245,H3=935,L1=440},
        Hmax_70 ={F0=165,F1=102,D=350,B1=330,B2=255,B3=171,B4=158,B5=144,H1=115,H2=245,H3=935,L1=440},
        Hmax_81 ={F0=165,F1=102,D=350,B1=360,B2=280,B3=171,B4=158,B5=144,H1=115,H2=245,H3=965,L1=440}},
    DN65 = {
        Hmax_15 = {F0=185,F1=122,D=140,B1=190,B2=155,B3=142,B4=124,B5=144,H1=105,H2=193,H3=591,L1=360},
        Hmax_19 = {F0=185,F1=122,D=160,B1=197,B2=165,B3=142,B4=124,B5=144,H1=105,H2=203,H3=622,L1=360},
        Hmax_22 = {F0=185,F1=122,D=160,B1=230,B2=188,B3=142,B4=124,B5=144,H1=105,H2=203,H3=643,L1=360},
        Hmax_30 = {F0=185,F1=122,D=200,B1=260,B2=208,B3=142,B4=124,B5=144,H1=105,H2=223,H3=738,L1=360},
        Hmax_34 = {F0=185,F1=122,D=200,B1=260,B2=208,B3=142,B4=124,B5=144,H1=105,H2=223,H3=738,L1=360},
        Hmax_36 = {F0=185,F1=122,D=200,B1=260,B2=208,B3=128,B4=128,B5=144,H1=105,H2=209,H3=724,L1=400},
        Hmax_40 = {F0=185,F1=122,D=350,B1=330,B2=255,B3=179,B4=167,B5=144,H1=125,H2=257,H3=924,L1=475},
        Hmax_48 = {F0=185,F1=122,D=200,B1=260,B2=208,B3=128,B4=128,B5=144,H1=105,H2=209,H3=724,L1=400},
        Hmax_50 = {F0=185,F1=122,D=350,B1=330,B2=255,B3=179,B4=167,B5=144,H1=125,H2=257,H3=957,L1=475},
        Hmax_61 = {F0=185,F1=122,D=350,B1=330,B2=255,B3=179,B4=167,B5=144,H1=125,H2=257,H3=957,L1=475},
        Hmax_67 = {F0=185,F1=122,D=350,B1=330,B2=280,B3=179,B4=167,B5=144,H1=125,H2=257,H3=987,L1=475},
        Hmax_83 = {F0=185,F1=122,D=400,B1=400,B2=305,B3=179,B4=167,B5=144,H1=125,H2=257,H3=1047,L1=475}
    },
    DN80 = {
        Hmax_13 ={F0=200,F1=132,D=160,B1=197,B2=165,B3=142,B4=124,B5=160,H1=97,H2=243,H3=654,L1=450},
        Hmax_18 ={F0=200,F1=132,D=160,B1=230,B2=188,B3=142,B4=124,B5=160,H1=97,H2=243,H3=675,L1=450},
        Hmax_22 ={F0=200,F1=132,D=200,B1=260,B2=208,B3=142,B4=124,B5=160,H1=97,H2=263,H3=770,L1=450},
        Hmax_28 ={F0=200,F1=132,D=200,B1=260,B2=208,B3=142,B4=124,B5=160,H1=97,H2=263,H3=770,L1=450},
        Hmax_30 ={F0=200,F1=132,D=350,B1=330,B2=255,B3=182,B4=163,B5=144,H1=115,H2=274,H3=931,L1=500},
        Hmax_38 ={F0=200,F1=132,D=350,B1=330,B2=255,B3=182,B4=163,B5=144,H1=115,H2=274,H3=964,L1=500},                            
        Hmax_40 ={F0=200,F1=132,D=350,B1=330,B2=255,B3=137,B4=128,B5=144,H1=115,H2=235,H3=892,L1=500},
        Hmax_47 ={F0=200,F1=132,D=350,B1=330,B2=255,B3=182,B4=163,B5=144,H1=115,H2=274,H3=964,L1=500},
        Hmax_48 ={F0=200,F1=132,D=350,B1=330,B2=255,B3=137,B4=128,B5=144,H1=115,H2=235,H3=925,L1=500},
        Hmax_54 ={F0=200,F1=132,D=350,B1=330,B2=280,B3=182,B4=163,B5=144,H1=115,H2=274,H3=994,L1=500},
        Hmax_67 ={F0=200,F1=132,D=400,B1=400,B2=305,B3=182,B4=163,B5=144,H1=115,H2=274,H3=1054,L1=500}},
    DN100 = {
        Hmax_9 = {F0=220,F1=156,D=140,B1=175,B2=155,B3=124,B4=101,B5=160,H1=105,H2=211,H3=609,L1=450},
        Hmax_15 = {F0=220,F1=156,D=160,B1=215,B2=190,B3=134,B4=101,B5=160,H1=105,H2=212,H3=652,L1=450},
        Hmax_17 = {F0=220,F1=156,D=200,B1=260,B2=205,B3=150,B4=117,B5=144,H1=140,H2=237,H3=780,L1=500},
        Hmax_22 = {F0=220,F1=157,D=200,B1=260,B2=205,B3=150,B4=117,B5=144,H1=140,H2=247,H3=787,L1=500},
        Hmax_27 = {F0=220,F1=156,D=350,B1=350,B2=255,B3=147,B4=123,B5=144,H1=140,H2=252,H3=934,L1=550},
        Hmax_33 = {F0=220,F1=156,D=350,B1=350,B2=255,B3=147,B4=124,B5=144,H1=140,H2=252,H3=967,L1=550},
        Hmax_40 = {F0=220,F1=156,D=350,B1=350,B2=280,B3=181,B4=152,B5=230,H1=140,H2=266,H3=1011,L1=550},
        Hmax_48 = {F0=220,F1=156,D=350,B1=350,B2=280,B3=181,B4=152,B5=230,H1=140,H2=266,H3=1011,L1=550},
        Hmax_52 = {F0=220,F1=156,D=400,B1=400,B2=305,B3=181,B4=152,B5=230,H1=140,H2=266,H3=1071,L1=550}},
    DN125 = {
        Hmax_11 = {F0=250,F1=184,D=200,B1=260,B2=208,B3=216,B4=176,B5=230,H1=215,H2=256,H3=853,L1=620},
        Hmax_14 = {F0=250,F1=184,D=200,B1=260,B2=208,B3=216,B4=176,B5=230,H1=215,H2=256,H3=853,L1=620},
        Hmax_18 = {F0=250,F1=184,D=350,B1=330,B2=255,B3=211,B4=177,B5=230,H1=215,H2=197,H3=1016,L1=800},
        Hmax_22 = {F0=250,F1=184,D=350,B1=330,B2=255,B3=236,B4=208,B5=230,H1=215,H2=297,H3=1035,L1=800},
        Hmax_28 = {F0=250,F1=184,D=350,B1=330,B2=280,B3=236,B4=208,B5=230,H1=215,H2=316,H3=1079,L1=800},
        Hmax_32 = {F0=250,F1=184,D=350,B1=330,B2=280,B3=236,B4=208,B5=230,H1=215,H2=316,H3=1111,L1=800},
        Hmax_40 = {F0=250,F1=184,D=400,B1=400,B2=305,B3=272,B4=248,B5=230,H1=215,H2=323,H3=1188,L1=800},
        Hmax_48 = {F0=250,F1=184,D=450,B1=450,B2=335,B3=272,B4=248,B5=230,H1=215,H2=323,H3=1233,L1=800}},
    DN150 = {
        Hmax_12_5 = {F0=285,F1=212,D=350,B1=315,B2=255,B3=217,B4=180,B5=230,H1=215,H2=293,H3=1050,L1=800},
        Hmax_17 = {F0=285,F1=212,D=350,B1=315,B2=255,B3=217,B4=180,B5=230,H1=215,H2=293,H3=1083,L1=800},
        Hmax_21 = {F0=285,F1=212,D=350,B1=360,B2=280,B3=238,B4=208,B5=230,H1=215,H2=293,H3=1113,L1=800},
        Hmax_25 = {F0=285,F1=212,D=350,B1=360,B2=280,B3=238,B4=208,B5=230,H1=215,H2=293,H3=1113,L1=800},
        Hmax_33 = {F0=285,F1=212,D=400,B1=400,B2=305,B3=238,B4=208,B5=230,H1=215,H2=293,H3=1208,L1=800},
        Hmax_40 = {F0=285,F1=212,D=450,B1=450,B2=335,B3=267,B4=248,B5=230,H1=230,H2=323,H3=1258,L1=900},
        Hmax_50 = {F0=285,F1=212,D=450,B1=450,B2=335,B3=267,B4=248,B5=230,H1=230,H2=323,H3=1283,L1=900}}    
}

local data = TK[DN][Hmax]
local F0, F1, D, B1, B2, B3, B4, B5, H1, H2, H3, L1 = data.F0, data.F1, data.D, data.B1, data.B2, data.B3, data.B4,
    data.B5, data.H1, data.H2, data.H3, data.L1

local f2 = F1 * 0.5
local f3 = F0 / 1.6
local f4 = F0 / 1.35
local plateWidth = B5 + 44
local sZ = H1 + 35
local hBox = math.max(75, (B2 - B1 / 2) * 1.5)
local zBox = H2 + 40 + hBox * 0.5 + sZ

local inletPortPlac = Placement3D(Point3D(-L1 * 0.5, 0, sZ), Vector3D(-1, 0, 0), Vector3D(0, 0, 1))
local outletPortPlac = Placement3D(Point3D(L1 * 0.5, 0, sZ), Vector3D(1, 0, 0), Vector3D(0, 0, -1))
local powerSupplyPlac = Placement3D(Point3D(B2-38, 0, zBox + hBox * 0.5 - 10), Vector3D(0, 0, 1), Vector3D(1, 0, 0))


function cylinder(d, h1, h2, plac)
    local circle = CreateCircle2D(Point2D(0, 0), d / 2)
    local extrParam = ExtrusionParameters(h1, h2)
    return Extrude(circle, extrParam, plac)
end

function loft()
    local h = H1 - F1 / 2
    local p1, p2, p3, p4, pc = Point2D(h, f2), Point2D(0, f2), Point2D(0, -f2), Point2D(h, -f2), Point2D(h, 0)
    local profil1 = CreateCircle2D(Point2D(0, 0), f2)
    local profil2 = CreateCompositeCurve2D({CreatePolyline2D({p1, p2, p3, p4}),
                                            CreateArc2DByCenterStartEndPoints(pc, p4, p1, false)})
    local plac1 = Placement3D(Point3D(-L1 * 0.5 + 25, 0, sZ), Vector3D(1, 0, 0), Vector3D(0, 0, -1))
    local plac2 = Placement3D(Point3D(-f2, 0, sZ), Vector3D(1, 0, 0), Vector3D(0, 0, -1))
    return Loft({profil1, profil2}, {plac1, plac2})
end

function support()
    local plac = Placement3D(Point3D(0, 0, sZ), Vector3D(1, 0, 0), Vector3D(0, 0, -1))
    local h1, h2, w1, w2 = f2 * 0.5, H1 - f2 * 0.5, f2 + 5, f2 - 15
    local contour = CreatePolyline2D({Point2D(-h1, w1), Point2D(h2, w1), Point2D(H1, w2), Point2D(H1, -w2),
                                      Point2D(h2, -w1), Point2D(-h1, -w1), Point2D(-h1, w1)})
    return Extrude(contour, ExtrusionParameters(f2, f2), plac)
end

function plate()
    -- Создаем базовое размещение
    local plac = Placement3D(Point3D(0, 0, 35), Vector3D(0, 0, -1), Vector3D(1, 0, 0))

    -- Создаем один цилиндр и сразу создаем массив для всех цилиндров
    local cylinder = CreateRightCircularCylinder(8, 35, plac):Shift(-B5 * 0.5, B5 * 0.5, 0)
    local cylinders = {}

    -- Заполняем массив четырьмя повернутыми цилиндрами
    for i = 0, 3 do
        table.insert(cylinders, cylinder:Clone():Rotate(CreateZAxis3D(), math.pi * 0.5 * i))
    end

    -- Создаем контур пластины с скруглениями
    local contour = CreateRectangle2D(Point2D(0, 0), 0, plateWidth, plateWidth)
    FilletCorners2D(contour, 5)

    -- Создаем объемную пластину и вычитаем цилиндры
    local plate = Extrude(contour, ExtrusionParameters(35), plac)
    local result = plate
    for _, cyl in pairs(cylinders) do
        result = Subtract(result, cyl)
    end

    return result
end

function bodyTop()
    local plac = Placement3D(Point3D(0, 0, sZ), Vector3D(0, -1, 0), Vector3D(1, 0, 0))
    local h = F0 * 0.5
    local r1, r2, r3, r4 = f3 - 15, f3 - 18, f4 * 0.5, D * 0.5
    local h1, h2, h3 = h - 13, h - 10, H2 - 10
    local points = {Point2D(0, 0), Point2D(r1, 0), Point2D(r1, h1), Point2D(r2, h1), Point2D(r2, h2), Point2D(r1, h2),
                    Point2D(r1, h), Point2D(r3, h), Point2D(r3, h3), Point2D(r4, h3), Point2D(r4, H2), Point2D(0, H2),
                    Point2D(0, 0)}
    local contour = CreatePolyline2D(points)
    local zAxis = CreateZAxis3D()
    local fullRevolution = RevolutionParameters(2 * math.pi)
    return Revolve(contour, plac, zAxis, fullRevolution)
end

function broadening(b, v)
    local axisPoint = Point3D(15, 0, sZ)
    local initialCurvePlacement = Placement3D(axisPoint, Vector3D(0, -1, 0), Vector3D(1, 0, 0))
    local rotationAxis = Axis3D(axisPoint, Vector3D(0, 0, 1))
    local sX = b - f2
    local polyline = CreatePolyline2D({Point2D(sX, -f2), Point2D(0, -f2), Point2D(0, f2), Point2D(sX, f2)})
    local arc = CreateArc2DByCenterStartEndPoints(Point2D(sX, 0), Point2D(sX, f2), Point2D(sX, -f2), true)
    local contour = CreateCompositeCurve2D({polyline, arc})
    return Revolve(contour, initialCurvePlacement, rotationAxis, RevolutionParameters(v * math.pi))
end

function motor()
    local function boxContour(a)
        return CreateRectangle2D(Point2D(0, 0), 0, a, a)
    end
    -- Предварительные вычисления
    local h4 = H3 - H1 - H2
    local hTop = (h4 - 40 - hBox) / 3
    local hCenter = h4 - hTop - 40
    

    -- Создание placements
    local bottomPlac = Placement3D(Point3D(0, 0, H2 + sZ), Vector3D(0, -1, 0), Vector3D(1, 0, 0))
    local centerPlac = bottomPlac:Clone():Shift(0, 0, 40)
    local topPlac = bottomPlac:Clone():Shift(0, 0, h4)
    local boxPlac = Placement3D(Point3D(B2, 0, zBox), Vector3D(-1, 0, 0), Vector3D(0, 1, 0))
    local boxPlac2 = boxPlac:Clone():Shift(-15, 0, 0)
    local boxPlac3 = boxPlac:Clone():Shift(-23, 0, 0)

    -- Вычисления радиусов
    local r1, r2, r3, r4 = D * 0.5, B3 * 0.5, B1 * 0.5 - 5, B1 * 0.5

    -- Создание контуров и тел
    local contour = CreatePolyline2D({Point2D(0, 0), Point2D(r1, 0), Point2D(r1, 10), Point2D(r2, 10), Point2D(r2, 25),
                                      Point2D(r3, 25), Point2D(r3, 40), Point2D(0, 40), Point2D(0, 0)})
    FilletCornerAfterSegment2D(contour, 5, 10)
    local bottom = Revolve(contour, bottomPlac, CreateZAxis3D(), RevolutionParameters(math.pi * 2))

    local centerContour = CreateRectangle2D(Point2D(0, hCenter * 0.5), 0, B1, hCenter)
    FilletCorners2D(centerContour, 5)
    local edge = Extrude(centerContour, ExtrusionParameters(1, 1), centerPlac)
    local center = {CreateRightCircularCylinder(r4 - 10, hCenter):Shift(0, 0, H2 + 40 + sZ)}
    for i = 0, 17 do
        table.insert(center, edge:Clone():Rotate(CreateZAxis3D(), math.pi / 18 * i))
    end
    center = Unite(center)

    local topContour = CreatePolyline2D({Point2D(0, 0), Point2D(r4 - 15, 0), Point2D(r4, -30), Point2D(r4, -hTop),
                                         Point2D(0, -hTop), Point2D(0, 0)})
    local top = Revolve(topContour, topPlac, CreateZAxis3D(), RevolutionParameters(math.pi * 2))

    local boxTop = Loft({boxContour(hBox - 20), boxContour(hBox - 10)}, {boxPlac, boxPlac2})
    local box = Unite({boxTop, Extrude(boxContour(hBox), ExtrusionParameters(8), boxPlac2),
                       Extrude(boxContour(hBox - 20), ExtrusionParameters(B2 - 23), boxPlac3)})

    return Unite({bottom, center, top, box})
end

function symbolic()
    local r = B1 * 0.5
    local symbolicSet = GeometrySet2D()
    local contours = {CreateCircle2D(Point2D(0, 0), r),
                      CreatePolyline2D(
        {Point2D(r, 0), Point2D(r * 0.5, -r * 0.4), Point2D(r * 0.5, r * 0.4), Point2D(r, 0)}),
        CreateLineSegment2D(Point2D(-L1 * 0.5,0),Point2D(-r,0)), CreateLineSegment2D(Point2D(L1 * 0.5,0),Point2D(r,0))
    }
    for i, v in ipairs(contours) do
        symbolicSet:AddCurve(v)
    end
    symbolicSet:AddMaterialColorSolidArea(FillArea(contours[1]))
    symbolicSet:AddLineColorSolidArea(FillArea(contours[2]))
    Style.SetSymbolicGeometry(ModelGeometry():AddGeometrySet2D(symbolicSet, Placement3D(Point3D(0,0,sZ),Vector3D(0,0,1),Vector3D(1,0,0))))
end

local body = Unite({cylinder(F0, 0, 25, inletPortPlac), cylinder(F0, 0, 25, outletPortPlac),
                    cylinder(F1, 0, L1, outletPortPlac), loft(), support(), plate(), bodyTop(), broadening(B4, -1),
                    broadening(B3, 1)})

local modelGeometry = ModelGeometry()
modelGeometry:AddSolid(body:ShowTangentEdges(false))
modelGeometry:AddSolid(motor())
Style.SetDetailedGeometry(modelGeometry)

symbolic()


Style.GetPort("InletPort"):SetPlacement(inletPortPlac)
Style.GetPort("OutletPort"):SetPlacement(outletPortPlac)
Style.GetPort("PowerSupply"):SetPlacement(powerSupplyPlac)

