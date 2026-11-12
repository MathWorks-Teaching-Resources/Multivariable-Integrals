%[text] # Applications of Multiple Integrals
%[text] [⇦ Main Menu](file:MainMenu.m)
%[text] To build on the fundamentals discussed in [Multiple Integrals](file:./MultipleIntegralsSoln.m), work through exercises where multiple integration appears in several different fields.
%[text:tableOfContents]{"heading":"Table of Contents"}
%[text] %[text:anchor:H_BF646A47] This live script is intended to be used with the code hidden. On the **View** tab of the MATLAB Toolstrip, in the **View** section, select **Hide Code**.  Alternately, select **Hide Code** using the icon ![live script code hidden icon](text:image:56dc) at the top right of the Live Editor pane.
%[text] ![Lightbulb mark](text:image:60a9) Although the code is hidden, some interactivity requires familiarity with MATLAB. If you need more instruction, consider taking [MATLAB Onramp](https://matlabacademy.mathworks.com/details/matlab-onramp/gettingstarted), a free 2-hour online tutorial that teaches the essentials of MATLAB.
%[text] ## ![Earth](text:image:93bb)Physics
%[text] A nonconducting solid occupies the region $0\\leq z \\leq h${"altText":"0\leq z \leq h"} inside a right circular cylinder of radius $R${"altText":"R"}. The volume charge density is given by
%[text]{"align":"center"} $\\rho(r,z) = \\rho\_0 \\frac{z}{h}${"altText":"\rho(r,z) = \rho\_0 \frac{z}{h}"},
%[text] where $\\rho\_0${"altText":"\rho\_0"} is a constant.
%[text] ### Total Charge in a Cylinder
%[text] ![Pencil on board](text:image:70dc) **Exercise 1:**  Find the total charge contained in the cylinder.
%[text] a. Which coordinate system is optimal for this problem?
CheckCoordinateChoice("Cylindrical",5) %[control:dropdown:4668]{"position":[23,36]} %[output:5b432ef4]
%%
%[text] %[text:anchor:TMP_0f0e] b. Compute the total charge. You can give your answer in terms of `rho0, h, R,` and `pi`. 
%[text] $\\int\_0^h\\int\_0^{R}\\int\_0^{2\\pi}\\rho\_0\\frac{z}{h}r\\; d\\theta \\; dr\\; dz = \\int\_0^h\\int\_0^R2\\pi\\rho\_0\\frac{z}{h}r\\; dr\\; dz ${"altText":"\int\_0^h\int\_0^{R}\int\_0^{2\pi}\rho\_0\frac{z}{h}r d\theta  dr dz = \int\_0^h\int\_0^R2\pi\rho\_0\frac{z}{h}r dr dz "}
%[text] $= \\int\_0^h\\pi\\rho\_0\\frac{zR^2}{h}\\; dz${"altText":"= \int\_0^h\pi\rho\_0\frac{zR^2}{h} dz"}
%[text] $=\\pi\\rho\_0\\frac{R^2h}{2}${"altText":"=\pi\rho\_0\frac{R^2h}{2}"}
syms R rho0 h

CheckExercise1b(pi*rho0*R^2*h/2) %[control:editfield:1a1f]{"position":[17,32]} %[output:8fe6e405] %[output:255dd20c]
  %[control:button:2317]{"position":[1,2]}
%%
%[text] ## ![Earth](text:image:4c73)Wireless Communications
%[text] In a wireless system, each base station covers a service area. The received signal power varies with distance. Set the origin for our system at the base station. Using a simplified free-space path-loss model, we can assume that the power received is $P(r) = \\frac{P\_0}{r^2}${"altText":"P(r) = \frac{P\_0}{r^2}"}. The average power of this signal over the region $A${"altText":"A"} is 
%[text]{"align":"center"} $\\displaystyle P\_{\\text{avg}} = \\frac{1}{\\text{Area}(A)} \\int\\!\\!\\!\\!\\int\_A P\\; dA${"altText":"P\_{\text{avg}} = \frac{1}{\text{Area}(A)} \int\int\_A P dA"}.
%[text] ### Average Received Power Over a Coverage Area
%[text] ![Pencil on board](text:image:0fb5) **Exercise 2.** Compute the average power over an annular shaded region $A${"altText":"A"} around the power station denoted as a star.
%[text]{"align":"center"} ![A star in the center of a small circle of radius r_0 and a large circle of radius R. The area between the two circles is shaded in yellow.](text:image:3f40)
%[text] **Solution**
%[text] a. Which coordinate system is optimal for this problem?
CheckCoordinateChoice("Polar",6) %[control:dropdown:6d01]{"position":[23,30]} %[output:06f3908e]
%%
%[text] %[text:anchor:TMP_0f0e] b. Compute the average power. You can give your answer in terms of `P0, r0, R` and `pi`. 
syms R r0 P0
CheckExercise2b(2*P0*log(R/r0)/(R^2-r0^2)) %[control:editfield:272c]{"position":[17,42]} %[output:324beda8] %[output:90eb4d3b] %[output:3254b1ae]
  %[control:button:24dc]{"position":[1,2]}
%%
%[text] ## ![Earth](text:image:2604)Statics
%[text] Consider a skewed triangular prism of length $L${"altText":"L"} that has a right‑triangle cross‑section at $z=0${"altText":"z=0"} defined by $0 \\leq x \\leq B${"altText":"0 \leq x \leq B"} and $0\\leq y \\leq \\frac{H}{B}x${"altText":"0\leq y \leq \frac{H}{B}x"}. As $z${"altText":"z"} increases, the cross-section is translated in the $x${"altText":"x"}-direction by an amount $kz${"altText":"kz"}. The prism has a constant density $\\rho\_0${"altText":"\rho\_0"}.
%[text] ![Pencil on board](text:image:8dcf) **Exercise 3a.** Which coordinate system is optimal to compute integrals over this prism?
CheckCoordinateChoice("Cartesian",7) %[control:dropdown:3bd7]{"position":[23,34]} %[output:9487e433]
%%
  %[control:button:588f]{"position":[1,2]}
DrawPrism(7,1,3,0.3,ShowProjection=true) %[output:3a3fb27c]
%%
%[text] ### Mass
%[text] %[text:anchor:TMP_0f0e] ![Pencil on board](text:image:640b) **Exercise 3b.** Compute the mass of the prism. You can give your answer in terms of `rho0`, `H`, `B`, `L`, `k`, and `pi`.
%[text] $M = \\int\_0^L\\int\_{kz}^{B+kz}\\int\_0^{\\frac{H}{B}(x-kz)}\\rho\_0\\; dy \\; dx\\; dz${"altText":"M = \int\_0^L\int\_{kz}^{B+kz}\int\_0^{\frac{H}{B}(x-kz)}\rho\_0 dy  dx dz"}
%[text] $= \\int\_0^L\\int\_{kz}^{B+kz}\\rho\_0 \\frac{H}{B}(x-kz)\\; dx \\; dz${"altText":"= \int\_0^L\int\_{kz}^{B+kz}\rho\_0 \frac{H}{B}(x-kz) dx  dz"}
%[text] $=\\int\_0^L \\rho\_0\\frac{H}{B}\\left(\\frac{(B+kz)^2}{2}-(B+kz)kz-\\frac{(kz)^2}{2}+kz^2\\right) \\; dz${"altText":"=\int\_0^L \rho\_0\frac{H}{B}\left(\frac{(B+kz)^2}{2}-(B+kz)kz-\frac{(kz)^2}{2}+kz^2\right)  dz"}
%[text] $= \\int\_0^L \\rho\_0\\frac{HB}{2}\\; dz${"altText":"= \int\_0^L \rho\_0\frac{HB}{2} dz"}
%[text] $=\\frac{\\rho\_0}{2}HBL${"altText":"=\frac{\rho\_0}{2}HBL"}
syms rho0 H B L k
CheckExercise3b(rho0/2*H*B*L) %[control:editfield:91cc]{"position":[17,29]} %[output:7278c38a] %[output:3e12e71e]
  %[control:button:76b1]{"position":[1,2]}
%%
%[text] ### Center of Mass
%[text] ![Pencil on board](text:image:3669) **Exercise 3c.** The center of mass of an object with mass density $\\rho${"altText":"\rho"} and volume $V${"altText":"V"} is found at $(\\overline{x}, \\overline{y}, \\overline{z})${"altText":"(\overline{x}, \overline{y}, \overline{z})"}, where
%[text]{"align":"center"} $\\displaystyle \\overline{x} = \\frac{1}{M}\\int\\!\\!\\!\\!\\!\\int\\!\\!\\!\\!\\!\\int\_Vx\\rho\\; dV${"altText":"\overline{x} = \frac{1}{M}\int\int\int\_Vx\rho dV"},    $\\displaystyle \\overline{y} = \\frac{1}{M}\\int\\!\\!\\!\\!\\!\\int\\!\\!\\!\\!\\!\\int\_Vy\\rho\\; dV${"altText":"\overline{y} = \frac{1}{M}\int\int\int\_Vy\rho dV"},    and    $\\displaystyle \\overline{z} = \\frac{1}{M}\\int\\!\\!\\!\\!\\!\\int\\!\\!\\!\\!\\!\\int\_Vz\\rho\\; dV${"altText":"\overline{z} = \frac{1}{M}\int\int\int\_Vz\rho dV"}.
%[text] Compute the center of mass of the prism. You can give your answers in terms of `rho0`, `H`, `B`, `L,` `k`, and `pi`.
syms rho0 H B L k
% M = rho0/2*H*B*L;
% xbarSoln = int(int(int(x*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/M
% ybarSoln = int(int(int(y*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/M
% zbarSoln = int(int(int(z*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/M
xbar = 2*B/3+L*k/2; %[control:editfield:95b0]{"position":[8,19]}
ybar =  H/3; %[control:editfield:9aea]{"position":[8,12]}
zbar = L/2; %[control:editfield:0fcd]{"position":[8,11]}
CheckExercise3c([xbar ybar zbar]) %[output:39b2f143] %[output:7b17e0b3] %[output:534ded50]
  %[control:button:3fc1]{"position":[1,2]}
%%
%[text] ### Moment of Inertia
%[text] ![Pencil on board](text:image:62c1) **Exercise 3d.** Let the mass of this prism be `M`. Calculate the moment of inertia around the $z${"altText":"z"}-axis and the vertical line through the center of mass.
%[text]{"align":"center"} $\\displaystyle I\_z = \\int\\!\\!\\!\\!\\!\\int\\!\\!\\!\\!\\!\\int\_V (x^2+y^2)\\rho\_0\\; dV${"altText":"I\_z = \int\int\int\_V (x^2+y^2)\rho\_0 dV"}       and       $\\displaystyle I\_{zCM} = \\int\\!\\!\\!\\!\\!\\int\\!\\!\\!\\!\\!\\int\_V \\left((x-\\overline{x})^2+(y-\\overline{y})^2\\right)\\rho\_0\\; dV.${"altText":"I\_{zCM} = \int\int\int\_V \left((x-\overline{x})^2+(y-\overline{y})^2\right)\rho\_0 dV."}
%[text] You can leave your answer in terms of `M`, `B`, `L`, `H`, and `k`.
%%
DrawPrism(7,1,3,0.3,ShowInertiaAxis = true) %[control:dropdown:8163]{"position":[21,43]} %[output:4c7a4886]
%%
syms M H B L k
Iz = M*(B^2/2+2*B*L*k/3+H^2/6+L^2*k^2/3);    % M*(B^2/2+2*B*L*k/3+H^2/6+L^2*k^2/3) %[control:editfield:37d2]{"position":[6,41]}
IzCM =  M*(B^2/18+H^2/18+L^2*k^2/12);  % M*(B^2/18+H^2/18+L^2*k^2/12) %[control:editfield:90dd]{"position":[8,37]}
  %[control:button:2fa9]{"position":[1,2]}
CheckExercise3d(Iz,"z") %[output:739e84d3] %[output:5a43d090]
CheckExercise3d(IzCM,"CM") %[output:0dd7e470] %[output:344cba8c]



%%
%[text] [⇦ Main Menu](file:MainMenu.m)

%%
%[text] ## Help us Improve
%[text] [Share your feedback](<matlab: ShareFeedback>) to help us improve this module.

%%
%[text] ## Local Helper Functions
%[text] If you want to see the details of the code, select the **View** tab and switch to **Output Inline**. Alternately, select **Output inline** using the icon ![live script output inline icon](text:image:3f7b) at the top right of the Live Editor pane.
function CheckCoordinateChoice(opt,prob)
arguments
    opt {mustBeMember(opt,["default" "Polar" "Cartesian" "Cylindrical" "Spherical"])}
    prob
end
if opt == "default"
    disp("Please try this problem.")
    return
end

switch prob
    case 4
        CorrectAns = "Spherical";
    case 5
        CorrectAns = "Cylindrical";
    case 6
        CorrectAns = "Polar";
    case 7
        CorrectAns = "Cartesian";
end
AnsIsCorrect = opt == CorrectAns;

if AnsIsCorrect
    disp("Correct!")
    switch opt
        case "Polar"
            disp("This 2D integral has rotational symmetry and works well in polar coordinates.")
        case "Cartesian"
            disp("This integral works well in Cartesian coordinates.")
        case "Cylindrical"
            disp("This integral has cylindrical symmetries.")
        case "Spherical"
            disp("This integral simplifies elegantly in spherical coordinates.")
    end
else
    disp("No, " + opt + " is not the best choice.")
    switch opt
        case "Polar"
            disp("What is the dimension of this integral?")
        case "Cartesian"
            disp("I don't want to work with all those square roots!")
            disp("Are there any symmetries to take advantage of?")
        case "Cylindrical"
            if CorrectAns == "Spherical"
                disp("Yes, there is x-y symmetry to this figure, but that still leaves square roots.")
                disp("Is there any other symmetry?")
            elseif CorrectAns == "Polar"
                disp("What is the dimension of this integral?")
            elseif CorrectAns == "Cartesian"
                disp("Are the region boundaries curves or straight lines?")
            else
                disp("What else have you considered?")
            end
        case "Spherical"
            if CorrectAns == "Cartesian"
                disp("Are the region boundaries curves or straight lines?")
            else
                disp("What symmetries appear in this problem?")
            end
        otherwise
            error("Unexpected option:" + opt)
    end
end
end

function CheckExercise1b(MyAns)
arguments
    MyAns = NaN;
end

if isnan(MyAns)
    disp("That is the default value. Please solve the problem.")
    return
end

syms R rho0 h r z theta
% Compute the total charge contained in the cylinder using the volume charge density
Q = int(int(int(rho0 * z/h * r, r, 0, R), z, 0, h), theta, 0, 2*pi);

if isAlways(Q==MyAns,"Unknown","false")
    disp("Correct!")
    displayFormula(['"The total charge Q is "' "int(int(int(rho0 * z/h * r, r, 0, R), z, 0, h), theta, 0, 2*pi)==Q" '"."'])
else
    disp("No, that is incorrect.")
    Qnor = int(int(int(rho0 * z/h, r, 0, R), z, 0, h), theta, 0, 2*pi);
    Qdouble = int(int(int(rho0 * z/h * r, r, -R, R), z, 0, h), theta, 0, 2*pi);
    Qhalfcircle = int(int(int(rho0 * z/h * r, r, 0, R), z, 0, h), theta, 0, pi);
    if isAlways(MyAns == Qnor,"Unknown","false")
        syms dV dr dz %#ok<NASGU>
        displayFormula(['"Did you forget "' "dV == r*dr*d*theta*dz" '"?"'])
    elseif isAlways(MyAns == Qdouble,"Unknown","false")
        displayFormula('"Did you remember that the lower bound for each integral is 0?"')
    elseif isAlways(MyAns == Qhalfcircle,"Unknown","false")
        displayFormula(['"Did you remember that the angular bounds are "' "0 <= theta" '" and "' "theta <= 2*pi" '"?"'])
    else
        disp("Please check your integral and try again.")
    end
end
end

function CheckExercise2b(MyAns)
arguments
    MyAns = NaN;
end
if isnan(MyAns)
    disp("That is the default value. Please solve the problem.")
    return
end
syms R r0 P0 theta r
assume(R>r0>0)
A = int(int(r,r,r0,R),theta,0,2*pi);
P = int(int(P0/r,r,r0,R),theta,0,2*pi)/A;

if isAlways(MyAns == P,"Unknown","false")
    disp("Correct!")
    displayFormula(['"The area of the annulus is "' "int(int(r,r,r0,R),theta,0,2*pi) == A" '"."'])
    displayFormula(['"The average power is "' "int(int(P0/r^2*r,r,r0,R),theta,0,2*pi)/A == MyAns" '"."'])
else
    disp("That is not correct.")
    % Compute several potential wrong approaches to check for
    Pnor = int(int(P0/r^2,r,r0,R),theta,0,2*pi)/A;
    PnoA = int(int(P0/r,r,r0,R),theta,0,2*pi);
    PnoAnor = int(int(P0/r^2,r,r0,R),theta,0,2*pi);
    if isAlways(MyAns == Pnor,"Unknown","false")
        syms dA dr d %#ok<NASGU>
        displayFormula(['"Did you forget "' "dA == r*dr*d*theta" '"?"'])
    elseif isAlways(MyAns == PnoA,"Unknown","false")
        displayFormula('"Did you forget to average over the area?"')
    elseif isAlways(MyAns == PnoAnor,"Unknown","false")
        syms dA dr d %#ok<NASGU>
        displayFormula(['"Did you forget "' "dA == r*dr*d*theta" '"?"'])
        displayFormula('"Did you forget to average over the area?"')
    else
        displayFormula('"Please check your integral and try again."')
    end
end
end

function DrawPrism(L,H,B,k,opts)
arguments
    L = 7
    H = 1
    B = 3
    k = 0.3
    opts.ShowProjection = false
    opts.ShowCenterOfMass = false
    opts.ShowInertiaAxis = false
    opts.ShowInertiaCM = false
end
% Plot skewed triangular prism
% Define grid in (x,y,z) for prism surfaces
zv = linspace(0,L,30);
% Triangular cross-section corners at each z: (kz,y,z), (kz+B,y,z) careful:
% At given z, x runs from k*z to B + k*z, and y from 0 to (H/B)*(x-k*z).
% Represent three faces: bottom (y=0), slanted hypotenuse y=(H/B)*(x-kz), front and back x=kz and x=B+kz
% Create surface for hypotenuse: parametrize by s in [0,1] along x range and z
sz = zv;
sx = linspace(0,1,50);
[SS,ZZ] = meshgrid(sx,sz); % SS across x fraction, ZZ across z
Xh = (k*ZZ) + SS.*B;               % x = kz + s*B
Yh = (H/B)*(Xh - k*ZZ);           % y = (H/B)*(x-kz) = (H/B)*s*B = H*s
Zh = ZZ;

% Bottom face y=0 (rectangle in x-z)
[XXb,ZZb] = meshgrid(linspace(0,1,2),zv);
Xb = k*ZZb + XXb*B;
Yb = zeros(size(Xb));
Zb = ZZb;

% Vertical face at x = B + k*z (right face)
[YYr,ZZr] = meshgrid(linspace(0,1,30),zv);
Xr = B + k*ZZr + 0*YYr;
Yr = (H*YYr);
Zr = ZZr;

figure
hold on
surf(Xh,Yh,Zh,FaceColor=[0.8 0.3 0.3],EdgeColor="none",FaceAlpha=0.2) % hypotenuse
surf(Xb,Yb,Zb,FaceColor=[0.3 0.6 0.9],EdgeColor="none",FaceAlpha=0.2) % bottom
surf(Xr,Yr,Zr,FaceColor=[0.9 0.7 0.3],EdgeColor="none",FaceAlpha=0.2) % right
if opts.ShowProjection
    plot3([k*L+B k*L+B],[0 0],[0 L],"--",SeriesIndex=2,LineWidth=2)
    plot3([k*L k*L],[0 0],[0 L],"--",SeriesIndex=2,LineWidth=2)
end
if opts.ShowCenterOfMass
    xbar = 2*B/3+L*k/2;
    ybar = H/3;
    zbar = L/2;
    scatter3(xbar,ybar,zbar,"filled")
end
if opts.ShowInertiaAxis
    plot3([0 0],[0 0],[0 L],"--",SeriesIndex=2,LineWidth=2)
end
if opts.ShowInertiaCM
    xbar = 2*B/3+L*k/2;
    ybar = H/3;
    plot3([xbar xbar],[ybar ybar],[0 L],"--",SeriesIndex=2,LineWidth=2)
end
fill3([0 B B 0],[0 0 H 0],[0 0 0 0],[0.3 0.9 0.5],EdgeColor="none",FaceAlpha=0.2)
fill3([k*L B+k*L B+k*L k*L],[0 0 H 0],[L L L L],[0.3 0.9 0.5],EdgeColor="none",FaceAlpha=0.2)

% Edges for clarity
% Outline at z=0
x0 = [0 B B 0 0];
y0 = [0 0 H 0 0];
z0 = zeros(size(x0));
plot3(x0,y0,z0,SeriesIndex="none",LineWidth=1.5)
% Outline at z=L
xL = k*L + [0 B B 0 0];
yL = [0 0 H 0 0];
zL = L*ones(size(xL));
plot3(xL,yL,zL,SeriesIndex="none",LineWidth=1.5)

% Axes labels and view
axis equal
xlabel("x"); ylabel("y"); zlabel("z");
zlim([0 L+0.1])
ylim([0 H+0.1])
xlim([0 k*L+B+0.1])
xticks([0 k*L B k*L+B])
yticks([0 H])
zticks([0 L])
xticklabels(["0" "k*L" "B" "k*L+B"])
yticklabels(["0" "H"])
zticklabels(["0" "L"])
view([6.82 40.08])
camlight headlight
lighting gouraud

hold off
end

function CheckExercise3b(MyM)
arguments
    MyM = NaN;
end
if any(isnan(MyM))
    disp("This is the default value.")
    disp("Please enter a computed value in terms of rho0, H, B, L, k, and pi.")
    return
end
syms rho0 H B L k x y z
Mans = int(int(int(rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);

if isAlways(MyM==Mans,"Unknown","false")
    disp("Correct!")
    displayFormula(['"The total mass is "' "int(int(int(rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)==Mans" '"."'])
else
    disp("No, that is incorrect.")
    if isAlways(MyM == rho0*H*B*L,"Unknown","false")
        disp("Did you properly incorporate the skew in your bounds?")
    elseif isAlways(MyM == H*B*L/2,"Unknown","false")
        disp("Did you remember to include the mass density?")
    else
        disp("Please try again.")
    end
end
end

function CheckExercise3c(MyCM)
arguments
    MyCM = NaN;
end
if any(isnan(MyCM))
    disp("This is the default value.")
    disp("Please enter a computed value in terms of rho0, H, B, L, k, and pi.")
    return
end

syms rho0 H B L k x y z
M = rho0/2*H*B*L;
xbarSoln = int(int(int(x*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/M;
ybarSoln = int(int(int(y*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/M;
zbarSoln = int(int(int(z*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/M;

SolnOpts = isAlways(MyCM==[xbarSoln ybarSoln zbarSoln],"Unknown","false");
if all(SolnOpts)
    disp("Correct!")
    syms xbar ybar zbar %#ok<NASGU>
    displayFormula(['"The center of mass is "' "xbar == xbarSoln" '", "' "ybar == ybarSoln" '", and "' "zbar == zbarSoln" '"."'])
    DrawPrism(7,1,3,0.3,ShowCenterOfMass=true)
else
    disp("Incorrect.")
    if any(isAlways(MyCM == [xbarSoln ybarSoln zbarSoln]*M,"Unknown","false"))
        displayFormula('"Did you forget to divide by the mass?"')
    elseif any(SolnOpts)
        coords = ["xbar" "ybar" "zbar"];
        disp("Please check your work for the " + coords(~SolnOpts) + " calculation.")
    else
        disp("Please try again.")
    end
end
end

function CheckExercise3d(MyM,MyAxis)
arguments
    MyM = NaN
    MyAxis = "z"
end
if isnan(MyM)
    disp("This is the default value.")
    disp("Please enter a computed value in terms of rho0, H, B, L, k, and M.")
    return
end
syms rho0 H B L k x y z M
MyMass = int(int(int(rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);
MyI = subs(MyM,M,MyMass);
xbar = int(int(int(x*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/MyMass;
ybar = int(int(int(y*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L)/MyMass;
if MyAxis == "z"
    ISoln =  int(int(int((x^2+y^2)*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);
    IWrong1 = int(int(int(((x-xbar)^2+(y-ybar)^2)*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);
    msg = '"The moment of inertia around the z-axis is "';
elseif MyAxis == "CM"
    ISoln = int(int(int(((x-xbar)^2+(y-ybar)^2)*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);
    IWrong1 = int(int(int((x^2+y^2)*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);
    msg = '"The moment of inertia vertically around the center of mass is "';
end
IWrong2 = int(int(int((x^2+z^2)*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);
IWrong3 = int(int(int((y^2+z^2)*rho0,y,0,H/B*(x-k*z)),x,k*z,B+k*z),z,0,L);

if isAlways(MyI==ISoln,"Unknown","false")
    disp("Correct!")
    displayFormula([msg "MyM" '"."'])
else
    disp("No, that is incorrect.")
    if isAlways(MyI == IWrong1,"Unknown","false")
        disp("It looks like you computed around the wrong axis. Please try again.")
    elseif isAlways(MyI == IWrong2,"Unknown","false")
        disp("That is the moment around the y-axis! Please try again.")
    elseif isAlways(MyI == IWrong3,"Unknown","false")
        disp("That is the moment around the x-axis! Please try again.")
    elseif isAlways(MyI==ISoln/MyMass,"Unknown","false")
        disp("You forgot to include the mass factor.")
    else
        disp("Please try again.")
    end
end
end

function GraphicHandle = DrawSlice(XData,YData,ZData,SliceData,GraphicHandle,idx)
if idx == 2
    tmpX = XData(SliceData);
    tmpY = YData(SliceData);
    tmpZ = ZData(SliceData);
else
    tmpX = XData;
    tmpY = YData;
    tmpZ = ZData;
    tmpX(~SliceData) = nan;
    tmpY(~SliceData) = nan;
    tmpZ(~SliceData) = nan;
end
set(GraphicHandle.Children(idx), "XData", tmpX, "YData", tmpY, "ZData", tmpZ);
end

function Slice = MakeSlices(CapData,StemData,PumpkinData,CavityData,Slice)
Slice.Cap = CapData > Slice.Endpoints(1) & CapData < Slice.Endpoints(2);
Slice.Stem = StemData > Slice.Endpoints(1) & StemData < Slice.Endpoints(2);
Slice.Pumpkin = PumpkinData > Slice.Endpoints(1) & PumpkinData < Slice.Endpoints(2);
Slice.Cavity = CavityData > Slice.Endpoints(1) & CavityData < Slice.Endpoints(2);
end

function WholePumpkin = PlotSlice(Slice,StemCap,StemData,Cavity,Punkin,WholePumpkin)
Slice.Endpoints = [-Slice.Width/2 Slice.Width/2] + Slice.Location;
switch Slice.Direction
    case "dx"
        Slice = MakeSlices(StemCap(:,1),StemData.Xstem,Punkin.X,Cavity.X,Slice);
    case "dy"
        Slice = MakeSlices(StemCap(:,2),StemData.Ystem,Punkin.Y,Cavity.Y,Slice);
    case "dz"
        Slice = MakeSlices(StemCap(:,3),StemData.Zstem+StemData.heightratio^2,Punkin.Z,Cavity.Z,Slice);
end

if any(Slice.Cap == 1)
    WholePumpkin.Children(2).Visible = "on";
    WholePumpkin = DrawSlice(StemCap(:,1),StemCap(:,2),StemCap(:,3),Slice.Cap,WholePumpkin,2);
else
    WholePumpkin.Children(2).Visible = "off";
end

WholePumpkin = DrawSlice(StemData.Xstem,StemData.Ystem,StemData.Zstem+StemData.heightratio^2,Slice.Stem,WholePumpkin,3);
WholePumpkin = DrawSlice(Punkin.X,Punkin.Y,Punkin.Z,Slice.Pumpkin,WholePumpkin,4);
WholePumpkin = DrawSlice(Cavity.X,Cavity.Y,Cavity.Z,Slice.Cavity,WholePumpkin,5);

set(WholePumpkin, "XLim", [-1 1], "YLim", [-1 1], "ZLim", [-1 1]);
end


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"hidecode","rightPanelPercent":40}
%---
%[text:image:56dc]
%   data: {"align":"middle","height":24,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAArElEQVR42mP4\/\/8\/AwgnJiYapKamfgfS\/ynBUDMMYOYywBggiYcPH\/6nFIDMAJmFYQHIdmoBqFm4LZjrYPd\/gpoyGIPYVLeA5j4gbEASHJNlwZYtW\/93dHTixDCDQTRMDKRn8FhATBDNmTOH\/CAiBI4cOQI2HETTLBW9fv2a\/FRUtPXVf\/WeuyRhkB6iLQBp2HLvP0kYpGfUglELhpMFNM9oNKlw6FHp06TZAgAoeVix9Bg9oQAAAABJRU5ErkJggg==","width":24}
%---
%[text:image:60a9]
%   data: {"align":"baseline","height":24,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAACgAAAAsCAYAAAAXb\/p7AAADlklEQVR42u1YS0hUYRQejR4UvR+SvaCyWiS2DIoCKWjVYzG2SsYWQ+a8HRwXFkOgqdGLSoSeqyBaJUGLCKGkNpGtgiyScnpYBpaU5au+E+eH03Wu93rvP2OEFw46955z\/u8\/7\/\/3eDQ+4XD4Eui65199AK4d1DEJcBLgfw0wGo2ujkQi1yoqKlY5AFgDqnWw5lpaMxaLrbBkDgaDm7HIEKjTCcjxPqFQqABrdYEGsHaRXaESCAyCXpNFMwwuReDw\/77xusurQGJna0ysPR2K94CnGdQKesnUyu92J5PJaelk4c51Chzcu9dp0O9nkO3yvd\/vnwqlEbzvAf2yoB5sIkwyBt0doJ+0Qbdu2AXyC8UrOVuNQH5Q3IJegfrTfH8ikwC\/A9hjsdaYCQQCG6D4vVj0DShB7+HKXMGaQ\/EFADEGrPhJdn1GAhoZvRDKX4jFTvt8vhlWchSD4D0OGiE5AH9eXl4+PxNF+IoCB8sccyBfreQB8qJWcAC0CYqHeYE2cqEDNTmQvcc6hlC+CnXWq\/PCtTtdeGGr0HNWFz7aeTcr\/eT1eqe41PVWJYxd62zkovwXqQ6Cv8vErm9r8MZNEctLVf9Ph4GwecSOjPSQu8V28e6chmRrFPq28btHJhhSBKDIBH0B726HEDilAWCtsGCx6MmjMNgaHqBkiygPl3UmHE1OrjOEiqoqsqDHGizYxrqGAXCOriL9jJUOoq3lO9UDQItpQGD3PtXZRapFHB51oSchwiWsDWA8Hl8Cpb2svA+WWO4AXJ7Q0Z1IJObq7sUBN\/UQLr0hrHfANSCaQihrobiBf+dC+QOxSNk4MrdEyN1VvRy6T+DdVbOp2wpcCyutN8yDahjtVZ3A4sS2ALwflYxhaK1n0C22QfL8dkuNRYZBlKxxRLj6gg3XNgj+w8beLOriHcv50gocJ8wsfP\/ASgfMDlRs8XzwfGPeThMr2QcpEqFprJmPSoSwSvMYfCcFX6nFlNPEfAGrUuC1GkhxQpspTnTfKysrFxl5qqqqZouy0mU81ZmApB6cp2vKlrFVk+Z7TGRuPOsXRZSNfGYmEO\/ofoXmOiKKS3Ga6wPYeRNxk9Vo49BONAIL1mUdIBa9bxPgn+zMOkAqIXDdQbp1sKAy6uWeyWd0Cyuk5LDh3pTtez\/NSVJqNwbh5kNZB8htkTrP1zHA9dM1nZ07nExmc50ZQGA7M+GxyLden9MA\/OLm\/KKe34xPoKAD7jPkAAAAAElFTkSuQmCC","width":22}
%---
%[text:image:93bb]
%   data: {"align":"bottom","height":25,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAE0AAABMCAYAAAAoVToVAAAEVElEQVR42u2c4ZG0IAyGrwRLoARLoIQtwQ7WEizBEiyBEiiBEiiBDjydifM5jiCQBPU+fuTX3e7iIyRvEuBnnuefamlWIVRoFVqFVqEx2\/f7FYtJMFGh\/QPTLPZZbFhML2YXmy\/Mwv8O8Nnmz0ODGdQvZiIAxZqB7xR\/ChrMCk0Iymfrb3xeDQ1ghZadW0zBclv9Vxv4Lrlbzgo+G1rGn1dBWx8+MLPWBxpDgBJ\/Zwy8GE3xO+zQYCb4HkAyzuou8KKGR0IDJ29KwzoZRx8IGOIx0MDfuJJ+xSNhxotA4SheINWyOA5OldRQMAaXEGW726B5gHVMUAaP2Ux50hWH5gG22kQchQ2jruuKQQMfFhrMQATMFRDEkh0aREkX4XDFC4BljTXngWKXy4CIgvZELnCCM2zQAsL1zARC721OvgeIssCMG8ihwZKZOWcZwodSWUsNTQd8wlHUNi+FpsmgQXXBm5ocwHXEKl+CWJ4L2YcKmvUAaw6+zuXMsl29TRequwWrw2hogaUhDjPC5fgyT7S82yQWmm9pjMfZQlxKutNUNjTwV+hok\/n97qLAODMLYJELrb\/44hEJTQcKlmK3fI+JuYbcd2SE1udCMxQhOuH7XWiwAEpcRHT2LOHKQc\/M0JodOBWbRUTmvxTWpEL7cEPbgWszxK69S7Nho9pI2F9Yl94E\/ipKvsD\/F89Hc6TGpe8h6iBtArq9Ua6oVGi+IKCwXZ0CFVnWYBB6MJZW3EPFrNcw0CSR75oKPrCjSPSzoRE6ezbf42uc7Pa5yZyXdjc0TvU+eAKKOZE3rtTyFATQOEs+OtBSbBN86nT8OwYaRUtOcVdcPQ0ZEeEm1C49k1TQLAG0vgC04TBrmoiAZEL1Q5TkeHggmMFfbT6rS2gSydDOAYy4NS+QHGpz9gnuYrzQkQaTRlHuz+AMCAbbCTs8t8Im7IZi2ycsIcUsalvE+CwmYZcXIV4QJOsWbNoKjFCSclxV10S\/K6mLkCSVDoYNMBPyReYXIRP8Dxc4WRLYiT\/TXI0V8n0bEU3qrLZbpK8laawI7sES5qsDsfgWHM1isj4BUe1tIJzVimtbwn6XkGCCZkpAOwkAuG0JCQGB9DRcYtqF3a5qU1YOVyT7EDVdWHWZxwVIEmgZ6Y8m0mqopm5G05luU1\/GctEFJYch9JmCFFpiNNMFBK7G+NATOUO\/UTlxmWrCCHp2fHsi9pdJ481Vzo4znQn8bodN206AJW955Uio3feB10IEgCWXkTgkQf8SYGUPlF0MZHwgsPERRxcvDqiaJyxRzxFx973zkOyFj3OcZaNIeeQoS+EcB\/8bjxyxHKeNI8roZ7qO5PhRyXKOhQdqGOWIfdUVEye+JHQAbcJesLS74GnibADdcW2OjMggttZgf3b91+FasAEgmYgNMWx3gZTyM6VO0qkSF6fccWdaTwxQbSeQ\/4ub+nZLTsUWAva3YNXrDeudkBVatQoNb78ox6WFMDJfcAAAAABJRU5ErkJggg==","width":25}
%---
%[text:image:70dc]
%   data: {"align":"baseline","height":20,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAADUAAAAxCAYAAAB6d+FmAAAC0ElEQVR42u2aO4gTURSGs6Lugo1WW2ghgiyCr1VWbRSR9YEgKoKohcQmEDAviYhBIaVbbKEWYi22YidoobUItoqwjSui6wt119Wsj+\/onXAcJslMZpI7AxP4Sbh37pnz3TP3zJ2TyWQS9imVStvRK1G5XL5ZqVRWZpL8MUCf0G+lz+hYIoGIyDYPIEc\/i8ViLmkRGkMfWwA5WkD7EwHEutmCs+87ADl6zfHLm4MLhcIqGs7RcV0WoA1xCa3vIkL\/CTsX\/w7G2Bka5oIMjlo4M6GBmOTRABHSeirh3S0LzSYQugHHgAPEJG+l7UOXtr6LgQeqYQZdRVf6Jc5frdfriyKIkOgHQToi1+0XpxGD+ywnhc348a5bICboqLMYmx02784hgRYAOqEzjHWoSIHiABU5kG2osECMP9lqC2IFiqS0qSdAtqAM0Ey3QOhUp81iX6F6DtRvKM6xsedA\/YQKCdQgyx0PcrKeQ4WNkE4K+LhGb6usQOHQOnnOCb31+WdrNW1TQC22BoW9Ddh9i6bRfNDdNkCH1c59LW0vpc8qFDYfo\/tkvMFqtbqM3xdkffgAmseXQ44dM3ba6bcGlc1mh9yzbaK3k\/Y37YAYc9Dl47A+xhoU0dlh7A579I3qRx6lbwAd8PAxHlA4V5BF3ea8Z11Ac62e52IDhb1bZuZL+lFdRWtQpflZzj3exlZsIvVc2b7jdW8xiWSWVL2ng4\/2ofL5\/Ars\/XJdXudN9wC\/R4Ce5PurFH58RN0+FLb2et130D1VVJlCu3zasw9FFC67dwboialUnZadQcBJsg+F09ewd9tkwLFcLrckZOTjkSgi3pmkUClUCpVCpVApVAqVQqVQ0UDp6s5IHKFMeaz5doufYuYz9bf\/XXmXQaqgcZH4I34pqBd+Qluz\/LpBUF3qCEUol3LgwyQAEbFHUrDxW6OTyk7NFEsaMYNpGL9qfoH+AOOEPfJuI6OmAAAAAElFTkSuQmCC","width":22}
%---
%[control:dropdown:4668]
%   data: {"defaultValue":"\"default\"","itemLabels":["I don't know","Cartesian","Polar","Cylindrical","Spherical"],"items":["\"default\"","\"Cartesian\"","\"Polar\"","\"Cylindrical\"","\"Spherical\""],"label":"The optimal coordinate system is: ","run":"Section"}
%---
%[control:editfield:1a1f]
%   data: {"defaultValue":"pi*rho0*R^2*h\/2","label":"The charge is: ","run":"Section","valueType":"MATLAB code"}
%---
%[control:button:2317]
%   data: {"label":"Check","run":"Section"}
%---
%[text:image:4c73]
%   data: {"align":"bottom","height":25,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAE0AAABMCAYAAAAoVToVAAAEVElEQVR42u2c4ZG0IAyGrwRLoARLoIQtwQ7WEizBEiyBEiiBEiiBDjydifM5jiCQBPU+fuTX3e7iIyRvEuBnnuefamlWIVRoFVqFVqEx2\/f7FYtJMFGh\/QPTLPZZbFhML2YXmy\/Mwv8O8Nnmz0ODGdQvZiIAxZqB7xR\/ChrMCk0Iymfrb3xeDQ1ghZadW0zBclv9Vxv4Lrlbzgo+G1rGn1dBWx8+MLPWBxpDgBJ\/Zwy8GE3xO+zQYCb4HkAyzuou8KKGR0IDJ29KwzoZRx8IGOIx0MDfuJJ+xSNhxotA4SheINWyOA5OldRQMAaXEGW726B5gHVMUAaP2Ux50hWH5gG22kQchQ2jruuKQQMfFhrMQATMFRDEkh0aREkX4XDFC4BljTXngWKXy4CIgvZELnCCM2zQAsL1zARC721OvgeIssCMG8ihwZKZOWcZwodSWUsNTQd8wlHUNi+FpsmgQXXBm5ocwHXEKl+CWJ4L2YcKmvUAaw6+zuXMsl29TRequwWrw2hogaUhDjPC5fgyT7S82yQWmm9pjMfZQlxKutNUNjTwV+hok\/n97qLAODMLYJELrb\/44hEJTQcKlmK3fI+JuYbcd2SE1udCMxQhOuH7XWiwAEpcRHT2LOHKQc\/M0JodOBWbRUTmvxTWpEL7cEPbgWszxK69S7Nho9pI2F9Yl94E\/ipKvsD\/F89Hc6TGpe8h6iBtArq9Ua6oVGi+IKCwXZ0CFVnWYBB6MJZW3EPFrNcw0CSR75oKPrCjSPSzoRE6ezbf42uc7Pa5yZyXdjc0TvU+eAKKOZE3rtTyFATQOEs+OtBSbBN86nT8OwYaRUtOcVdcPQ0ZEeEm1C49k1TQLAG0vgC04TBrmoiAZEL1Q5TkeHggmMFfbT6rS2gSydDOAYy4NS+QHGpz9gnuYrzQkQaTRlHuz+AMCAbbCTs8t8Im7IZi2ycsIcUsalvE+CwmYZcXIV4QJOsWbNoKjFCSclxV10S\/K6mLkCSVDoYNMBPyReYXIRP8Dxc4WRLYiT\/TXI0V8n0bEU3qrLZbpK8laawI7sES5qsDsfgWHM1isj4BUe1tIJzVimtbwn6XkGCCZkpAOwkAuG0JCQGB9DRcYtqF3a5qU1YOVyT7EDVdWHWZxwVIEmgZ6Y8m0mqopm5G05luU1\/GctEFJYch9JmCFFpiNNMFBK7G+NATOUO\/UTlxmWrCCHp2fHsi9pdJ481Vzo4znQn8bodN206AJW955Uio3feB10IEgCWXkTgkQf8SYGUPlF0MZHwgsPERRxcvDqiaJyxRzxFx973zkOyFj3OcZaNIeeQoS+EcB\/8bjxyxHKeNI8roZ7qO5PhRyXKOhQdqGOWIfdUVEye+JHQAbcJesLS74GnibADdcW2OjMggttZgf3b91+FasAEgmYgNMWx3gZTyM6VO0qkSF6fccWdaTwxQbSeQ\/4ub+nZLTsUWAva3YNXrDeudkBVatQoNb78ox6WFMDJfcAAAAABJRU5ErkJggg==","width":25}
%---
%[text:image:0fb5]
%   data: {"align":"baseline","height":20,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAADUAAAAxCAYAAAB6d+FmAAAC0ElEQVR42u2aO4gTURSGs6Lugo1WW2ghgiyCr1VWbRSR9YEgKoKohcQmEDAviYhBIaVbbKEWYi22YidoobUItoqwjSui6wt119Wsj+\/onXAcJslMZpI7AxP4Sbh37pnz3TP3zJ2TyWQS9imVStvRK1G5XL5ZqVRWZpL8MUCf0G+lz+hYIoGIyDYPIEc\/i8ViLmkRGkMfWwA5WkD7EwHEutmCs+87ADl6zfHLm4MLhcIqGs7RcV0WoA1xCa3vIkL\/CTsX\/w7G2Bka5oIMjlo4M6GBmOTRABHSeirh3S0LzSYQugHHgAPEJG+l7UOXtr6LgQeqYQZdRVf6Jc5frdfriyKIkOgHQToi1+0XpxGD+ywnhc348a5bICboqLMYmx02784hgRYAOqEzjHWoSIHiABU5kG2osECMP9lqC2IFiqS0qSdAtqAM0Ey3QOhUp81iX6F6DtRvKM6xsedA\/YQKCdQgyx0PcrKeQ4WNkE4K+LhGb6usQOHQOnnOCb31+WdrNW1TQC22BoW9Ddh9i6bRfNDdNkCH1c59LW0vpc8qFDYfo\/tkvMFqtbqM3xdkffgAmseXQ44dM3ba6bcGlc1mh9yzbaK3k\/Y37YAYc9Dl47A+xhoU0dlh7A579I3qRx6lbwAd8PAxHlA4V5BF3ea8Z11Ac62e52IDhb1bZuZL+lFdRWtQpflZzj3exlZsIvVc2b7jdW8xiWSWVL2ng4\/2ofL5\/Ars\/XJdXudN9wC\/R4Ce5PurFH58RN0+FLb2et130D1VVJlCu3zasw9FFC67dwboialUnZadQcBJsg+F09ewd9tkwLFcLrckZOTjkSgi3pmkUClUCpVCpVApVAqVQqVQ0UDp6s5IHKFMeaz5doufYuYz9bf\/XXmXQaqgcZH4I34pqBd+Qluz\/LpBUF3qCEUol3LgwyQAEbFHUrDxW6OTyk7NFEsaMYNpGL9qfoH+AOOEPfJuI6OmAAAAAElFTkSuQmCC","width":22}
%---
%[text:image:3f40]
%   data: {"align":"baseline","height":246,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAVsAAAFGCAYAAADEhzyoAAABIGlDQ1BzUkdCAAAYlWNgYHzAAAQsDgwMuXklRUHuTgoRkVEKDEggMbm4gAEv+HaNgRFEX9YNLGHjwK8WA3AVAS0E0n+AWCQdzGYUALGTIGwVELu8pKAEyLYAsZMLikBsHyBbKTkjMQXIBrlPpygkyBnIngNkK6QjsZOQ2CmpxclA9h4gWwXhz\/z5DAwWXxgYmCcixJKmMTBsb2dgkLiDEFNZyMDA38rAsO0yQuyzP9jvjGKHcnNKk6F+AonwpOaFBgNpNiCWYfBj0GdwZGAoTjM2gqjgcWBgYL37\/\/9nLQYG9kkMDH\/7\/\/\/\/vej\/\/7+Lge64xcBwoL0gsSgRrJYZiJnS0hgYPi1nYOCNZGAQvgAMtmgc9nGA7StmCGJwZ3ACAHaFTnIw7xNCAAAACXBIWXMAAA7DAAAOwwHHb6hkAAAgAElEQVR4nO3df2yV9d3\/8efZ2gRkxW3OQneYFFYhgILRex1x3PcoUxe9g6jf1Izdt52aQFY0W9xw2ukGfNVUNjKj4Yc\/8kXFLCY0N6YydU5H2e5FHeIiBCUcG1s2LoGOLePXwLVbv39c\/Zxz9XDannP9ONeP83r8c9pyflyd7uWb9+f9+VypwcHBQURCYmWGHg\/Yj4ffy\/1Z3x9Ke6\/ay+3Hujn2Y3rm0OMM99cn4peUwlaC4AzRw+\/B+232938DTgMDZb6eqqHHCcCngc8129\/Pu8V+bFxc5guSiqOwFU+szPBAHTtM+wEYxxkm1p8G4IJrTzPpkr9nn1E361T26\/SM00Vcw4Ts14f3fwqAo\/vOy\/7sL69M4ESv\/ZyzTBzxfaqww7jBEcQKYfGLwlaKZmVg97ZcqB4v+Cw7TGvrjwEw++4\/UzfrFOkZp0mnT5brUsdkWTVYmQkc3v8pju47LxvIhcI4P4SXbS3rpUpCKGylIGfF+kZboWDtz1anJlAbm46EcKX+M0H8bkctAD2bas8JYWcAqwKWYihsBciF657noLsjP1xz1WrSgrUUllXD7s5JHN133ogBPE\/hKyNQ2FYw0xY4t3Ltr\/hgLZZl1fDSQ9NGDd\/rHtREhChsK4qpXn99fX7P1W4JTGvt47LmPoWrByOFr6peUdgmnHNR6+CwP7Gr169t7lG4BmhX12Te7ahl\/6apQDWQC97ay2HJvaFenpSRwjaBnBVsfsDOaj2o6jUkhapeVbyVQ2GbIFYGXr4f9nQ451ztgP3P+3oiNXpV6UzwFqp41eNNJoVtzBVe5FIFGyejBa9mepNDYRtTVga2zHS2CdSDTYJc8DZkf3aFqt1EUNjGyEhV7MIN+1myojvEK5MgPLlirqrdBFHYxsC5vVhVsZUkv9pV6MaTwjbCTMi+02F+Yvdil2\/cG+ZlSUgK9XbVYogPhW0EFQpZtQrEqXNjAzvvmIVCNz4UthFSaNFr6Y631SqQEVlWDVsWXEJfbx0A5wPfOaDQjSKFbQTkV7K19YfVj5WSKHSjT2EbIoWs+C0\/dK\/QQlpkKGxDUKgnq3aB+Mmyalg\/5cvZbcEK3fApbMuo0AiXQlaCtKtrMs8v+hJQrZGxkClsy8TKQPvMXMhqhEvKyd4gkZvTbXlRB9+Um8I2YMNbBgpZCZczdM8H1ur\/\/WWjsA1IocWvlt\/t08lbEjotooVDYRuA\/JaB+rISRfn9XLUWgqWw9ZFaBhJHztaCqtzgKGx9kl\/Nrjy0Uy0DiQ3nqFgUqty1a9fyxBNPjPjn6XSaG264gZaWFi688MIyXpl7VWFfQNypmpUkSKdP0j74erbK3Xw97IlAlXvfffcxc+bMYT87deoUr776Kk888QRvv\/02jz32GLW1tSFdYfEUth6ompWkWb5xL9Z9Payf8mXe6ZjInlS4Ve6cOXOYP3\/+OT+\/5ppruPTSS3nwwQf55S9\/SUtLSwhXV5pPhH0BcWRl4Kmb4YGZMEA\/s1q7eWRwu4JWEsFUubNauxkANl9v\/\/seJZ\/4xCdYsGABdXV17Nmzh48\/\/jjsSxqTKtsSWRl4bKa5U4KqWUmu\/Cq3OxWtudxUKkUqlWJgYIB\/\/etfYV\/OmFTZlmDXdruaPQ6qZqUiOKvc48CdKfv\/B1Hwpz\/9ib6+PhoaGhg3blzYlzMmhW0RTNtg8\/XAUNtAi2BSSZZv3MvSHW9Eoq3wj3\/8g9dff50f\/\/jHfOELX+C6664jlUqFd0FFUhthDGobiNgam46QPvRaWdsK3\/zmN0f8s6amJn74wx\/yxS9+MdiL8InCdhTOaQNVsyLnjojdGfC0gnP069ixYzz77LMcO3aMNWvW0NTUFIuK1lAbYQT50wYKWpGc\/LZC58PBfM6cOXNYsGABCxYs4IYbbmDz5s3MmTOH1tZWXnjhBeK0J0thm8f0Z80mhZWHdipoRQpobDrCykOvAf280gbtZSgyP\/OZz\/C9732PKVOm8LOf\/YxMJhP8h\/pEYetgbrhoglbTBiKjS6dPsvLQTsZxgoPAPWUI3Isvvpjly5fz0UcfsX79ek6dOhX8h\/pAYTvE9GcPkhvrEpGxlXs8LJVKcd1113HVVVfx6quv8qtf\/Sq4D\/ORwhbnQpj6syJuLd+4l4Ub9jIAbLk+2MCtqamhtbWV8ePH8\/jjj9Pb2xvch\/mk4sO282HnQpgOkRHxYsmK7mELZ0EG7qWXXsrtt99Od3c3W7ZsYWBgILgP80FFH7GYvxCm\/qyIPyyrhnVTrgbg2nZYcm\/IFxQBFRu2ClqRYDnPyNWh5BUatgpakfJwBu5UoK3i0ianosI2\/6BvTRyIlEdb6qqKD9yKCVtn0I7jBO2Dr4d9SSIVxQRupd5CvSKmEZxBW1t\/WEErEoL2wdcZxwmOU57ND1GT+LDND9q2njfDviSRilXJgZvosFXQikRPpQZuosNWQSsSTc7ALccBNlGQ2AUyM96lxTCR6KqkKYVEVrbOOVoFrUh0mQr3ING7g6\/fEhe2zqDVHK1I9JnAfacjuEPIoyBRYdv58PCdYSISD3ce+j3jOMErbdG5e6\/fEtOztTL26V3agisST87Da24P8L5mYUlEZWvOo4V+lu54W0ErEkPp9EmW7ngDCP483DDEvrJ1Hvy9dMfbNDYdCfuSRMSDXV2TeX7RlVQB62OdTsPFurK1MvBY9lbjBxW0IgnQ2HQke8eHJG16iHXYvnw\/HAfdykYkYZas6Ka2\/nCidpnFNmzN5ME4TihoRRKorefN7C6zJIyExbJn65w80CytSLKZXWZxn1CIXWWbP3kgIsl256HfA\/aEQpzFKmydC2ILN+zXgphIBTAjYXFfMItV2DoXxJas6A77ckSkTBqbjjCrtZvjxPcMhdj0bDsfhlfaQH1akcoV5\/5tLCpbK5MLWp15IFK5TP928\/V2LsRJ5MPW9GkBbcUVqXDOLb0mF+Ii8mFr+rS19Ye1ICYise3fRrpnq3laERlJ3Pq3ka1sNU8rIqOJ2\/xtZMP25ft1wIyIjCydPsms1m4GiMdNIyMZtru269wDERnb8o17s\/cwi\/r5t5ELWytj\/lrQn\/1rgojISOLSTohc2DrbBxrzEpGxpNMns+ffRrmdEKmwtTJqH4hI6Zas6I58OyEyYZvbvNDPjTv2hX05IhIzpp3wPxFtJ0QmbHdvM4fMaPpAREpnphOiutkhEpsatHlBRPxiNjv86ACkZ4R9NTmRqGydZx+IiHhh2pBROzsh9LDdtV1nH4iIfxqbjmTvXRalxbJQw9bKmGZ2Py2\/06KYiPgjirO3oYatWRSrrT+mmVoR8Y1zK29U7swb2gKZFsVEJGh3pRYD1Twe+hhAiJXty\/fbjws37A\/rEkQk4Uy+RGFnWShha3aKQb9u3CgigXHuLAv7NjqhhO0WjXqJSJmYUbAtIY+ClT1srQwcxD7\/QKNeIhI0MwoWdnVb9rA1g8Y6\/0BEyiUK1W1Zw9bK2KNeqmpFpJyc1W1YGx3KGraqakUkLCZ3fh3SRoeyha2qWhEJU9jVbdnCdouqWhEJWZjVbVnCVhMIIhIFYU4mlCVsVdWKSFSENZkQeNiqqhWRKAmrug08bHdvsx9V1YpIVMzf0Avkzmgph0BP\/bIy0D4TBnSyl4hETLlPBAu0st29DQbQyV4iEj0ml8p13m2gle09KTiuqlZEIuqu1E2cD6wtQ3UbWGWbu7fYsaA+QkTEk9r6w2W7V1lgYWuGhr+2uSeojxAR8cTkUzk2OQQSthr3EpE4cI6BBS2QsNW4l4jEhRkDC3qhLJAFMi2MiUiclGOhzPfK1pzupYUxEYmLciyU+R62ZkeGFsZEJC7KsVDma9g675qrhTERiQs7r\/oDXSjzN2wP2I+zWsuxtici4h+zoyyoVoKvYfs\/QyX4Zc19fr6tiEjglqzoBoJrJfgWtrrtjYjEXZAzt\/6F7VALYVqrqloRiacgZ259C1u1EEQk7kwr4f02\/9\/bl7BVC0FEkiKoVoI\/YasWgogkhGkl+D2V4EvY7nnOflQLQUTiLqipBF\/CtlsbGUQkUfzf4OA5bE2\/VhsZRCQpzNkuft5913PYmrMQ1EIQkaSYffefgdxxsX7wHLZqIYhI0gQxAuYpbHMjX2d8uhwRkWiorT\/sa9\/WW9hq5EtEEsq0EvzaTeYpbDXyJSJJVTfrFOBfK8FT2KpfKyJJZc649YvrsFW\/VkSSrrb+mG99W\/dhq36tiCScn31b12Grfq2IJJ3p2\/b9wft7uQ5b9WtFJOlMvh3r8P5ersNW\/VoRqQz+nJNQ5eZFZr+w+rUSFMuqAWB35yQAju47r+DzTBtLf8OSoNTWH6Ovtw4rA+kZ7t\/HXdgOLY6pXyt+sawadndO4v2fXsiJ3gmcZWJRr9u\/qQGA5wHoZ1brQS5r7lP4im9m3\/1n+u6oY\/c2SN\/r\/n1Sg4ODg6W+6Kmb4Z0OWLrjDf1LLa45A7avty778yogPfT17Haom2N\/nZ6Z9\/oDcPg9e\/Giu8NubTmN4wTzN\/Rm97mLuHVX6iamAm0lp2WOq7C9JwXH6eeRwYBusC6JZlk1vPTQNPZvmgpUUwVMAK4cCtbGxR7eO2OfRDc8fO2Kd\/nGvV4vXSrUXanFTKW6\/GH77ZRdNbQPvu7+k6XiFArZec1w3YPeemEjft5Q8L6TXUlW6Io7d6UWA9U87iFsS55G0OKYuGFZNaybspD9mxqoopormmH9ICzbGkzQgv2+y7bC44NwRTNANfs3NXBXajG7uiYH86GSSH4cJl562A4tjk265O\/uP1UqhmXV8OSKuaybcvU5IVtO+aH7\/KIreXLF3PJehMSWH4eJlxy2ZueY2VkhMpLh1Sy0HSh\/yOZbthV+dADOh2yVa8bMREbiR96VHLZmJ0V6xmnPHy7JZYIWRzUbVLugVOkZsNZR5a6bslBtBRmVmbryctxiyWH7NwD6SadPuv9USbRdXZOHtQ3CrmZHsmwr3P4imLaCAldG1z+Uf+6UHLan0TZdGdmursk8v+hKqoCWF6MbtEbjYhO4KHBlTPmz3KUoKWytDAx4+DBJNsuqyQZt2wFv87JenDlzhu9+97s8\/PDDvPTSS3zlK19h3rx5\/PznP+ef\/\/znOc9vXGz3cUGBKyPzOpHgaruuxr4kn+nRmoo2Cv3ZX\/ziF\/z2t79l5cqVfPzxx8ydO5dPfvKTBZ+bnmFXuJuvh+cXfYn0oZ1qlckwF1x7mr5N7l9fWmWrsS8pwLJqWD\/ly0A1V7cHW9E+88wzRT\/3+PHjPPDAA9x444184xvfYPbs2aM+P9dSqB76fURyTO65Hf8qKWw19iWFvPTQNM4ykSuaYYmHgzrG0tvby2233UZvb29Rz58+fToXXXRRSZ\/RuNieUjjLRM3hyjBec8\/VebYa+xJjV9fk7Bxt0IthO3fuHPY4lkmTJjF+\/PiSP2fZ1twcrvq3Ypjcczv+VVLYdpsZW\/WyBLt98MKiS7ILYkF79tlnAfjNb35T1PPHjx9fsEf71ltvMX36dKZPn86CBQv44IMPznnOd7ILZl9yf8GSKF5zz0Vl69+tfSXedndO4iwTmdcc\/IJYb29vtqItpW+b74MPPmDt2rW8+uqrfPjhh6xbt44f\/OAH\/PWvfx32vPSM3KaHzo0Nrj9Pksb9rG1JYavmgRiWVcPOO2aVpX0AnNOndRu427ZtY\/78+Vx88cUAzJs3j4suuohM5tx5nmVb7XGdnXeodys5bnOwpLAdQBsaxGbfrsaePiiHNWvWDPu+2FaC05kzZ\/joo4+or6\/P\/mz8+PF8\/vOfH\/H9zO+n6lbAzj+3ew2KDlszyDuxXvVtpbOsGt66o54qgp0+MJwtBMNLK2Hq1KnDvneGb74l96q6lRwv+Vdyz\/aCaxW2lc7KTMj2asvB2UK4\/eu5n3sJ3FKoupV8bnaRub6VuVQuM4Ew75byfJ5pIdRPhv93d+7nI\/3Vf\/z48Tz66KM8+uijBUe\/Dh4cfmPqseZ2TfX+\/k8vLP6iJZG8FJvFtxG0e0ywWwhnmcgEynP2gbOFMG1o5NVUt6VWtqY\/6wxX08f96le\/Ouprz4dhN6WUymTyz3Ix6qjKVkpiZSYA0BBCC2HNUCW9cF7uz0sN3Jtuuom33norO1u7Z88e\/vjHPzJjxuiza1eqlSAOh98r\/TVFh615c23VrWzvdtQC4bQQ\/n0oZG+5JvfnpU4lXHzxxdxzzz18\/etfZ\/r06axcuZKf\/OQnfPaznx31dWoliFeqbKUkPZtqqSK8FoLhtpUAMH\/+fD788EM+\/PBDfve732VnbsdSBZzonVDy50lyeCk2iz5ise8Prj9DEsL0a88v8XXPPPPMOXOypVqTV0kvnAebX7W\/njZtmqv3XLVqFbfeemvRz08DB5no6rMkWdzkoavzbKWyldqvvfXWW6mvr6epqcnV5zlbCMYt10DLT+yviz0FLPt+9fXceuutJQUtwOea4WCH\/R8dnQ8ipSo5bHXiV+Uyi2Nu+rULFy6kp6eH22677ZwNCs7Z2ULqJxX++ZYfwM49o7\/WVL\/Z96qvp6ura9SNDCOpvRzosHfPpVcobCuRl\/xTZStFM4tjbpmgW7NmDatXr87+vOco7FhX+vvdcs3wxTKnQ0fhaUfQmmp21apVpX\/QkLo5rl8qogUyKV16prfXr1q1iq6uruz3Xe\/CtP+G\/x2jSi3WoaPw79+HH2+xv6+vr+fpp5\/2FLSQ+72P7jvP4xVKJVLYSihMW2HhwoUA9B6B\/\/g+PLDF\/XseOmq\/\/gv\/Zb+f+Zyurq7s5\/jhL69oIkFKp7CVovkdMqat4Gwp\/HgLLFpZ+nsdOgotPx1eza5evdp1f1bEbwpbCd2qVauGVbmlthX+d4\/dNuh61\/7ehLjXtsFIdBiTuKGwlaIFGTL5VW7vEVj1XHGvXfVcrm2wevVqenp6VM1K5ChspWheDuEo1re+9a3s101FHiF7m2Miwfl6vwX5e0vyKWylZG4O4SiWuakjDD9wZjTO8S+vO9WKcVlzX+CfIcmjsJWimX3hQW7dNhsemi47d9fYoaPw3K8Kv67pMvsxyAPF9xTZ1hAppOSwNbuIpPI0NtmN0WMdwby\/8+CZ\/BaCmZ1t+UnhxTNnK6HU7bvF6h76vc3\/DlJ5vORf0WFbe7nrz5BE6efg2E9ypVALodDsbKGZ3PK1EvoDfG+JCzd5WHJle3j\/p0r\/FEmM2vpjgLt7MI3FVLXm4JlCs7POw2PyZ3Lrh45hDKKytTJwnNzvL1Iq9WylJLPv\/jMAu7f5+77OFsLt19htgi\/817mzs08\/\/fSIM7n\/t8V+7s6dO30PXPP7fm1zj6\/vK\/Fiik0352QUHbY6hEMAlqzoBuD9Nn\/f19lC6NprtwmM\/NnZQjO5\/\/H94SeA5Z8s5tUbbQD96teKayVXtjqEQ2rrD3MQf1sJznB0VrOrV68ecSdY\/oE2zuMUneHtlWkhjOOMb+8p8eQl\/4oOW3PikQ7hEL9bCc4WglHsltv8A20MP1sJ5ve8ccc+X95P4s\/NyXfFh+3oNx+VCmK3Evp5xadWgjNoTTVbypbbQgfa5L+vW1ZGLQTJMcWmmzzUApm4snDDfgA6H\/b+Xuav\/F7Pnc1vK5R6591Cdm+zWwizWoMaeJM4OdE7wfUdF0oKW91dVAyzUPaax+rWtBBGageUyvk+zzzzjKdWgrOqXb5xr6frEikpbCcAZ3V3URmycMNeBoCnbnb\/Hr29vdlzZ\/3iHBPz0kpQVSv5zjIet+VmanBwcLDYJ7en4CDwyKDPQ5YSW3elFgPV\/OhAsvr6VgYemAnQzyOD28O+HImIu1I3cT6wtujUzHHVs7WsGjcvkwRauuNtAB7zeF+yqDG\/j\/n9REzuNTS7e31JYTu7fehDdRiNDGlsOkJt\/WGO462dECVP3Wy25h7WBIJkec09V5WtzkcQp7aeNxnHCd7pgF0x\/xv3ru3wTgdAP209b4Z9ORJB825x97qSwtZs2dUuMsl356HfA7D5+vgGrpWxrx\/6WXloZ8hXI1Hzbketp9eXFLaNi+1H7SKTfOn0SZbueAOALTEMXCsD7UMLYkt3vE06fTLsS5KIMblncrBUJbcRNGsrI2lsOsLSHW8wQLwC1wTtAP3Maj2oPq0U5GVDA7js2WrWVkbiDNw4tBR2bbdHvEzQavOCjMTLjC24CNv00KPGv2QkJnDBDtyoTik8dXOuR7t0x9sKWhmRnXfVfNrDe5Qctmb8S2Q0jU1HWHnoteyUwj2pYO7u4IaVsa\/HTB2sPLRTrQMZlRn7+pzLGVvwcBDN7s5J7j9VKkI6fZL2wdeZ1drNcey\/rodZ5VoZ+\/MfmGm24XbzyOB2LYbJmMy4q9uxL3ARtkvutR\/f\/+mF7j9VKsryjXuH2gr9vNMBd6bKG7pWxj6drH1mrppduuMNtQ2kaGbc1c05toarxTUvK3JSmRqbjtA4uJ0nV8xl\/6YG3umAPSmY1wzLtgbzmVYGXr4f9nTAAIAWwcSlnk21VOHt\/I+SDqIx7kzZ\/\/LqQBpxw7JqeOmhaezf1JD9WRX+BK+VsU\/rer8Nxy3XFbLijZcDaAxXYWtO\/1p56DX1u8STJ1fM5S+vTKCvty77syrsqZfPNUPt5fbOxUJ\/fbMOwOH37K\/fb4O\/Yfdibf2M4wzzN\/Rmz94VccOyalg35Wqu8FgMuOoIzG6Hg232Ill6hcJW3DPVpmXVsLtzEkf3nUfPploOMpGDHUBHKe\/WT239MWbf\/WcFrPjGTCJ4WRwDl2H7bzfBK232Ipn+pRY\/pNMnc\/\/h3pib4zYBbJgtkxdce5pJl\/wdgLpZpzS6JYHxeiaC4Spsk3RItESTaU\/pb04SNrM45vZMBMP1nO1UGNZnExFJGsuq4SwTPW3TNVyHrdlJoW27IpJ0bu\/O4OQ6bGsvtx+1k0xEkuqlh6YB3hfHwEPYaieZiCRdzyZ7ccxrvxY8hC3Yq2vq24pIUp1lvG87Zj2FrY5bFJGkMscqzvOhXwsew9Yct6i+rYgkjZ\/9WvAYturbikhS+TVfa3gKW4DzUd9WRJLFz\/law3PYXjnUStjVNdnrW4mIRII5D8GP+VrDc9jWzbEff337NK9vJSISCeY8BL\/6teBD2DYu1giYiCSL3\/1a8CFsQSNgIpIcpl+bHvupJfElbDUCJiJJYUa+vvaiv+\/rS9hqBExEkiKIFgL4FLaQO3JRrQQRiasgRr4M38JWrQQRiTuTX\/\/H5xYC+Bi2aiWISNy9dUd9IC0E8DFsQa0EEYmvIFsI4HPYqpUgInEVZAsBIDU4ODjo5xvemYIqTtA++LqfbysiEqi21FUMMJH1viZijq+VLdgbHM4yUWcliEhsBLWRwcn3sDWDwDorQUTiYsuCSwD\/NzI4+R62OitBROLEsmro660LbArB8D1sAa4eWijr3NgQxNuLiPjGHKfo1+1vRuL7Apnx7RTU1h+mrefNIN5eRMQXQS+MGYFUtqCZWxGJvqBna50CC1vTaDaNZxGRqDH5FNRsrVNgYdu4WPcnE5HoKtfCmBFY2ELu\/mRaKBORqDE7xsyCftACWyAz7kzBAP08Mrg9yI8RESlJuRbGjEArWzDjFNXaUSYikbGra3LgO8byBR62y7bajy8s0kKZiETDC4suoQpoOVC+zww8bMEeA9N5CSISBc6qNj2jfJ9blrA1\/\/XQeQkiEjZT1QZ5DkIhZQnb9IzcGJiqWxEJi3MTQznGvZzKEraQGxpWdSsiYVk\/5ctAeTYx5Ctb2Do3Oai6FZFyM1Xt+ZS\/qoUyhi2ouhWR8IRZ1UKZw1bVrYiEIeyqFsoctpD7r4rmbkWkXMKuaiGEsG1crLlbESkfM1c7lfCqWgghbCE3d6vqVkSCFtZcbb5QwjY9Q9WtiASvc2NDdrdYmFUtlOHUr9F8OwXoRDARCYBl1bBuykKqqC7byV6jCaWyNa5tB6jmyRVzw7wMEUkg+7za6sBv5FisUCtbMOfdwspDr5FOnwzzUkQkIeyq9mqqIBJVLYRc2QK06F5lIuIzkyctIS+KOYUettroICJ+2tU1mb7eulA3MBQSetgCfGdoFOz5RV8K90JEJNYsqyY76hXmBoZCIhG26RlwxdDtc7RYJiJu7e6cxFkmMq85WlUtRGCBzOmeFBxHi2UiUrooLoo5RaKyNUzZb\/Yxi4gUy+RGlBbFnCIVts5zEzo3NoR9OSISE2anWNjnH4wmUm0EQ7O3IlKsqLcPjEhVtkaL2gkiUqSotw+MSIatmb1VO0FERhOH9oERyTaCYdoJS3e8QWPTkbAvR0QiJC7tAyOSla3Rors6iEgBllXD+ilfporotw+MSIdt42J7s8NZJmqzg4hkvfTQtMhuXhhJpNsIhtnsoHaCiOzqmszzi66MTfvAiHRla+jsBBEBu33w\/KIvUQW0HQj7akoTi7BNz4DbXwSopi11VdiXIyIhMH1aqObqdjsX4iQWYQvDx8HUvxWpPKZPOxVYcm\/YV1O62IQtwNpBO3D3b2rQ2bciFaRzYwP7NzXY7YMY9WmdYhW24OzfXqnAFakAllXDzjvmxrJP6xS7sM31b7VgJpJ0+fO0cevTOsUubCE3f6sFM5Hksqwatiy4JHbztCOJZdgCLNuqBTORJHvpoWn09dYxFfv\/73EX27AFLZiJJFUSFsTyxTpswV4wq0ILZiJJkZQFsXyxD9v0jNw\/EAWuSLw5T\/JqOxDvBbF8sQ9b0ISCSBLYQbswEZMHhSQibMFeqTRbeu9KxXzZUqTCmKCF6kRMHhSSmLAF+x\/Qte2gkTCR+HCeeXBFczImDwqJxRGLpXrqZninA8ZxgvbB18O+HBEZgQnas0xMdNBCwipbY9nW3C3RVeGKRJNl1WQPl0l60EJCK1vDHDquClckWkzQ7t\/UwFSSM0s7mkRWtobZ9KAKVyQ6KjFoIeFhCwpckSip1KCFCghbUOCKREElBy1USNiCAlckTN9URJgAAAR6SURBVJUetJDwBbJCtGgmUl7mqERzglclBi1UUGVrrB3UWJhIuZg52r7eOq5ortyghQoMW7D\/gV\/RbAeutvaKBMNswa2UOdqxVGTYgv0P3mztvSu1WKeFifjIedaBgtZWcT3bfLu2w+br7a+X7niDxqYj4V6QSMw5j0mcp6DNqviwheGBu3DDXpas6A73gkRi6skVc7N3WLi6HZbcG\/YVRYfCdoiVgfaZMADMau1m+ca9YV+SSGw4R7uSePC3HxS2DlYGHpup0TCRUihoi6OwLaA9BQcB6GfloZ2k0ydDviKRaNJCWPEqdhphNGY0DKpZN2WhJhVECtjVNXloIUxBWwxVtqNwLpypjytiy28baCGsOArbMaiPK5Lj3Hqr\/mxpFLZFMrfagX6W7nhb87hScdSf9UZhWwK1FaQS5bcNtFHBHYVtiZxtBU0rSNI5q1m1DbxR2LqUayuoypVkcu4GUzXrncLWg13bYcv19q4zLZ5JUuS3DVpehEYdjueZwtYHzsWzWa0HVeVKbJlqFtAimM8Utj5xLp6N4wR3Hvq9erkSG+aQ77NMVNsgIApbH1kZePl+9XIlPpwtA1A1GySFbQCcvVzN5UpU5U8aqDcbLIVtgJwTC7X1h2nreTPcCxJBc7NhUdgGbPhcrloLEp78lsH5wHc0N1s2CtsyyW8tLNywX3eEkLLp3NjAzjtmYVoGOjym\/BS2ZeZsLaifK0HTlEF0KGxDkD+1oFEx8Vv+6VzzmuG6B9UyCJPCNkQKXfGbM2QBpgIt6stGgsI2AqwMbJlpbsWj0JXSFQrZr2mUK1IUthGi0JVSKWTjQ2EbQfmhq+kFyde5sYG37qjnLBMBhWwcKGwjLL+nq4NuKptl1bC7c1I2ZKuANArZuFDYxsBIofuf9\/WoxVAB8jcjaLognhS2MfPUzbCnw2yOAFW7yZRfxQKak405hW1MqdpNpkJVrFoFyaCwjTkTuqp248sEbM+mWlWxCaawTZBzq11Q8EbTSG0CVbHJpbBNqF3bYc9zhYNXrYZwjBaws3UwTOIpbBPOVLvHOpxzu2CC97LmPh2EExDLqsHKTODdjtpzWgQK2MqjsK0wI1W84zjDtNY+Vb0emer1\/Z9emN3VBQpYUdhWNFP1dnfkDje39VNbf4wLrj2tyncMo4Ur2Itc825RD1YUtjLEyoB1wK56C4WvqXwrOXxNsB7dd96wtoCh6lVGo7CVgkYPX3AGMJCoELasGoBsxXqid0LBYJ0AfBpND0hxFLZSNNN2gJECGEwIT6w\/zQXXnmbSJX+nbtapyAWxWbw6vP9TAI5QHQ9UD3uuM1hnt0PdHIWrlE5hK544K+BjHfA3Rgphox9gWCADTLrk7wDUzTqVfWZ6xukSrmNC9msToEf3ncdfXrF\/fqLXfiwUpobps5pWAChYxT8KWwmElbEfd2+Dvj\/YX5swPo1zt1t5mCA1FSooUKW8FLYSGhPIYFfHh9\/LfW8C2ulYx\/DvP9c8\/Pvay3Nf182xH9MzdTKWRIPCVkSkDP4\/zhY782FHkwoAAAAASUVORK5CYII=","width":262}
%---
%[control:dropdown:6d01]
%   data: {"defaultValue":"\"default\"","itemLabels":["I don't know","Cartesian","Polar","Cylindrical","Spherical"],"items":["\"default\"","\"Cartesian\"","\"Polar\"","\"Cylindrical\"","\"Spherical\""],"label":"The optimal coordinate system is: ","run":"Section"}
%---
%[control:editfield:272c]
%   data: {"defaultValue":" ","label":"The charge is: ","run":"Section","valueType":"MATLAB code"}
%---
%[control:button:24dc]
%   data: {"label":"Check","run":"Section"}
%---
%[text:image:2604]
%   data: {"align":"bottom","height":25,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAE0AAABMCAYAAAAoVToVAAAEVElEQVR42u2c4ZG0IAyGrwRLoARLoIQtwQ7WEizBEiyBEiiBEiiBDjydifM5jiCQBPU+fuTX3e7iIyRvEuBnnuefamlWIVRoFVqFVqEx2\/f7FYtJMFGh\/QPTLPZZbFhML2YXmy\/Mwv8O8Nnmz0ODGdQvZiIAxZqB7xR\/ChrMCk0Iymfrb3xeDQ1ghZadW0zBclv9Vxv4Lrlbzgo+G1rGn1dBWx8+MLPWBxpDgBJ\/Zwy8GE3xO+zQYCb4HkAyzuou8KKGR0IDJ29KwzoZRx8IGOIx0MDfuJJ+xSNhxotA4SheINWyOA5OldRQMAaXEGW726B5gHVMUAaP2Ux50hWH5gG22kQchQ2jruuKQQMfFhrMQATMFRDEkh0aREkX4XDFC4BljTXngWKXy4CIgvZELnCCM2zQAsL1zARC721OvgeIssCMG8ihwZKZOWcZwodSWUsNTQd8wlHUNi+FpsmgQXXBm5ocwHXEKl+CWJ4L2YcKmvUAaw6+zuXMsl29TRequwWrw2hogaUhDjPC5fgyT7S82yQWmm9pjMfZQlxKutNUNjTwV+hok\/n97qLAODMLYJELrb\/44hEJTQcKlmK3fI+JuYbcd2SE1udCMxQhOuH7XWiwAEpcRHT2LOHKQc\/M0JodOBWbRUTmvxTWpEL7cEPbgWszxK69S7Nho9pI2F9Yl94E\/ipKvsD\/F89Hc6TGpe8h6iBtArq9Ua6oVGi+IKCwXZ0CFVnWYBB6MJZW3EPFrNcw0CSR75oKPrCjSPSzoRE6ezbf42uc7Pa5yZyXdjc0TvU+eAKKOZE3rtTyFATQOEs+OtBSbBN86nT8OwYaRUtOcVdcPQ0ZEeEm1C49k1TQLAG0vgC04TBrmoiAZEL1Q5TkeHggmMFfbT6rS2gSydDOAYy4NS+QHGpz9gnuYrzQkQaTRlHuz+AMCAbbCTs8t8Im7IZi2ycsIcUsalvE+CwmYZcXIV4QJOsWbNoKjFCSclxV10S\/K6mLkCSVDoYNMBPyReYXIRP8Dxc4WRLYiT\/TXI0V8n0bEU3qrLZbpK8laawI7sES5qsDsfgWHM1isj4BUe1tIJzVimtbwn6XkGCCZkpAOwkAuG0JCQGB9DRcYtqF3a5qU1YOVyT7EDVdWHWZxwVIEmgZ6Y8m0mqopm5G05luU1\/GctEFJYch9JmCFFpiNNMFBK7G+NATOUO\/UTlxmWrCCHp2fHsi9pdJ481Vzo4znQn8bodN206AJW955Uio3feB10IEgCWXkTgkQf8SYGUPlF0MZHwgsPERRxcvDqiaJyxRzxFx973zkOyFj3OcZaNIeeQoS+EcB\/8bjxyxHKeNI8roZ7qO5PhRyXKOhQdqGOWIfdUVEye+JHQAbcJesLS74GnibADdcW2OjMggttZgf3b91+FasAEgmYgNMWx3gZTyM6VO0qkSF6fccWdaTwxQbSeQ\/4ub+nZLTsUWAva3YNXrDeudkBVatQoNb78ox6WFMDJfcAAAAABJRU5ErkJggg==","width":25}
%---
%[text:image:8dcf]
%   data: {"align":"baseline","height":20,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAADUAAAAxCAYAAAB6d+FmAAAC0ElEQVR42u2aO4gTURSGs6Lugo1WW2ghgiyCr1VWbRSR9YEgKoKohcQmEDAviYhBIaVbbKEWYi22YidoobUItoqwjSui6wt119Wsj+\/onXAcJslMZpI7AxP4Sbh37pnz3TP3zJ2TyWQS9imVStvRK1G5XL5ZqVRWZpL8MUCf0G+lz+hYIoGIyDYPIEc\/i8ViLmkRGkMfWwA5WkD7EwHEutmCs+87ADl6zfHLm4MLhcIqGs7RcV0WoA1xCa3vIkL\/CTsX\/w7G2Bka5oIMjlo4M6GBmOTRABHSeirh3S0LzSYQugHHgAPEJG+l7UOXtr6LgQeqYQZdRVf6Jc5frdfriyKIkOgHQToi1+0XpxGD+ywnhc348a5bICboqLMYmx02784hgRYAOqEzjHWoSIHiABU5kG2osECMP9lqC2IFiqS0qSdAtqAM0Ey3QOhUp81iX6F6DtRvKM6xsedA\/YQKCdQgyx0PcrKeQ4WNkE4K+LhGb6usQOHQOnnOCb31+WdrNW1TQC22BoW9Ddh9i6bRfNDdNkCH1c59LW0vpc8qFDYfo\/tkvMFqtbqM3xdkffgAmseXQ44dM3ba6bcGlc1mh9yzbaK3k\/Y37YAYc9Dl47A+xhoU0dlh7A579I3qRx6lbwAd8PAxHlA4V5BF3ea8Z11Ac62e52IDhb1bZuZL+lFdRWtQpflZzj3exlZsIvVc2b7jdW8xiWSWVL2ng4\/2ofL5\/Ars\/XJdXudN9wC\/R4Ce5PurFH58RN0+FLb2et130D1VVJlCu3zasw9FFC67dwboialUnZadQcBJsg+F09ewd9tkwLFcLrckZOTjkSgi3pmkUClUCpVCpVApVAqVQqVQ0UDp6s5IHKFMeaz5doufYuYz9bf\/XXmXQaqgcZH4I34pqBd+Qluz\/LpBUF3qCEUol3LgwyQAEbFHUrDxW6OTyk7NFEsaMYNpGL9qfoH+AOOEPfJuI6OmAAAAAElFTkSuQmCC","width":22}
%---
%[control:dropdown:3bd7]
%   data: {"defaultValue":"\"default\"","itemLabels":["I don't know","Cartesian","Polar","Cylindrical","Spherical"],"items":["\"default\"","\"Cartesian\"","\"Polar\"","\"Cylindrical\"","\"Spherical\""],"label":"The optimal coordinate system is: ","run":"Section"}
%---
%[control:button:588f]
%   data: {"label":"Draw figure","run":"Section"}
%---
%[text:image:640b]
%   data: {"align":"baseline","height":20,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAADUAAAAxCAYAAAB6d+FmAAAC0ElEQVR42u2aO4gTURSGs6Lugo1WW2ghgiyCr1VWbRSR9YEgKoKohcQmEDAviYhBIaVbbKEWYi22YidoobUItoqwjSui6wt119Wsj+\/onXAcJslMZpI7AxP4Sbh37pnz3TP3zJ2TyWQS9imVStvRK1G5XL5ZqVRWZpL8MUCf0G+lz+hYIoGIyDYPIEc\/i8ViLmkRGkMfWwA5WkD7EwHEutmCs+87ADl6zfHLm4MLhcIqGs7RcV0WoA1xCa3vIkL\/CTsX\/w7G2Bka5oIMjlo4M6GBmOTRABHSeirh3S0LzSYQugHHgAPEJG+l7UOXtr6LgQeqYQZdRVf6Jc5frdfriyKIkOgHQToi1+0XpxGD+ywnhc348a5bICboqLMYmx02784hgRYAOqEzjHWoSIHiABU5kG2osECMP9lqC2IFiqS0qSdAtqAM0Ey3QOhUp81iX6F6DtRvKM6xsedA\/YQKCdQgyx0PcrKeQ4WNkE4K+LhGb6usQOHQOnnOCb31+WdrNW1TQC22BoW9Ddh9i6bRfNDdNkCH1c59LW0vpc8qFDYfo\/tkvMFqtbqM3xdkffgAmseXQ44dM3ba6bcGlc1mh9yzbaK3k\/Y37YAYc9Dl47A+xhoU0dlh7A579I3qRx6lbwAd8PAxHlA4V5BF3ea8Z11Ac62e52IDhb1bZuZL+lFdRWtQpflZzj3exlZsIvVc2b7jdW8xiWSWVL2ng4\/2ofL5\/Ars\/XJdXudN9wC\/R4Ce5PurFH58RN0+FLb2et130D1VVJlCu3zasw9FFC67dwboialUnZadQcBJsg+F09ewd9tkwLFcLrckZOTjkSgi3pmkUClUCpVCpVApVAqVQqVQ0UDp6s5IHKFMeaz5doufYuYz9bf\/XXmXQaqgcZH4I34pqBd+Qluz\/LpBUF3qCEUol3LgwyQAEbFHUrDxW6OTyk7NFEsaMYNpGL9qfoH+AOOEPfJuI6OmAAAAAElFTkSuQmCC","width":22}
%---
%[control:editfield:91cc]
%   data: {"defaultValue":" ","label":"The mass is: ","run":"Section","valueType":"MATLAB code"}
%---
%[control:button:76b1]
%   data: {"label":"Check","run":"Section"}
%---
%[text:image:3669]
%   data: {"align":"baseline","height":20,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAADUAAAAxCAYAAAB6d+FmAAAC0ElEQVR42u2aO4gTURSGs6Lugo1WW2ghgiyCr1VWbRSR9YEgKoKohcQmEDAviYhBIaVbbKEWYi22YidoobUItoqwjSui6wt119Wsj+\/onXAcJslMZpI7AxP4Sbh37pnz3TP3zJ2TyWQS9imVStvRK1G5XL5ZqVRWZpL8MUCf0G+lz+hYIoGIyDYPIEc\/i8ViLmkRGkMfWwA5WkD7EwHEutmCs+87ADl6zfHLm4MLhcIqGs7RcV0WoA1xCa3vIkL\/CTsX\/w7G2Bka5oIMjlo4M6GBmOTRABHSeirh3S0LzSYQugHHgAPEJG+l7UOXtr6LgQeqYQZdRVf6Jc5frdfriyKIkOgHQToi1+0XpxGD+ywnhc348a5bICboqLMYmx02784hgRYAOqEzjHWoSIHiABU5kG2osECMP9lqC2IFiqS0qSdAtqAM0Ey3QOhUp81iX6F6DtRvKM6xsedA\/YQKCdQgyx0PcrKeQ4WNkE4K+LhGb6usQOHQOnnOCb31+WdrNW1TQC22BoW9Ddh9i6bRfNDdNkCH1c59LW0vpc8qFDYfo\/tkvMFqtbqM3xdkffgAmseXQ44dM3ba6bcGlc1mh9yzbaK3k\/Y37YAYc9Dl47A+xhoU0dlh7A579I3qRx6lbwAd8PAxHlA4V5BF3ea8Z11Ac62e52IDhb1bZuZL+lFdRWtQpflZzj3exlZsIvVc2b7jdW8xiWSWVL2ng4\/2ofL5\/Ars\/XJdXudN9wC\/R4Ce5PurFH58RN0+FLb2et130D1VVJlCu3zasw9FFC67dwboialUnZadQcBJsg+F09ewd9tkwLFcLrckZOTjkSgi3pmkUClUCpVCpVApVAqVQqVQ0UDp6s5IHKFMeaz5doufYuYz9bf\/XXmXQaqgcZH4I34pqBd+Qluz\/LpBUF3qCEUol3LgwyQAEbFHUrDxW6OTyk7NFEsaMYNpGL9qfoH+AOOEPfJuI6OmAAAAAElFTkSuQmCC","width":22}
%---
%[control:editfield:95b0]
%   data: {"defaultValue":" nan","label":"xbar = ","run":"Nothing","valueType":"MATLAB code"}
%---
%[control:editfield:9aea]
%   data: {"defaultValue":" nan","label":"ybar = ","run":"Nothing","valueType":"MATLAB code"}
%---
%[control:editfield:0fcd]
%   data: {"defaultValue":" nan","label":"zbar = ","run":"Nothing","valueType":"MATLAB code"}
%---
%[control:button:3fc1]
%   data: {"label":"Check","run":"Section"}
%---
%[text:image:62c1]
%   data: {"align":"baseline","height":20,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAADUAAAAxCAYAAAB6d+FmAAAC0ElEQVR42u2aO4gTURSGs6Lugo1WW2ghgiyCr1VWbRSR9YEgKoKohcQmEDAviYhBIaVbbKEWYi22YidoobUItoqwjSui6wt119Wsj+\/onXAcJslMZpI7AxP4Sbh37pnz3TP3zJ2TyWQS9imVStvRK1G5XL5ZqVRWZpL8MUCf0G+lz+hYIoGIyDYPIEc\/i8ViLmkRGkMfWwA5WkD7EwHEutmCs+87ADl6zfHLm4MLhcIqGs7RcV0WoA1xCa3vIkL\/CTsX\/w7G2Bka5oIMjlo4M6GBmOTRABHSeirh3S0LzSYQugHHgAPEJG+l7UOXtr6LgQeqYQZdRVf6Jc5frdfriyKIkOgHQToi1+0XpxGD+ywnhc348a5bICboqLMYmx02784hgRYAOqEzjHWoSIHiABU5kG2osECMP9lqC2IFiqS0qSdAtqAM0Ey3QOhUp81iX6F6DtRvKM6xsedA\/YQKCdQgyx0PcrKeQ4WNkE4K+LhGb6usQOHQOnnOCb31+WdrNW1TQC22BoW9Ddh9i6bRfNDdNkCH1c59LW0vpc8qFDYfo\/tkvMFqtbqM3xdkffgAmseXQ44dM3ba6bcGlc1mh9yzbaK3k\/Y37YAYc9Dl47A+xhoU0dlh7A579I3qRx6lbwAd8PAxHlA4V5BF3ea8Z11Ac62e52IDhb1bZuZL+lFdRWtQpflZzj3exlZsIvVc2b7jdW8xiWSWVL2ng4\/2ofL5\/Ars\/XJdXudN9wC\/R4Ce5PurFH58RN0+FLb2et130D1VVJlCu3zasw9FFC67dwboialUnZadQcBJsg+F09ewd9tkwLFcLrckZOTjkSgi3pmkUClUCpVCpVApVAqVQqVQ0UDp6s5IHKFMeaz5doufYuYz9bf\/XXmXQaqgcZH4I34pqBd+Qluz\/LpBUF3qCEUol3LgwyQAEbFHUrDxW6OTyk7NFEsaMYNpGL9qfoH+AOOEPfJuI6OmAAAAAElFTkSuQmCC","width":22}
%---
%[control:dropdown:8163]
%   data: {"defaultValue":"ShowInertiaAxis = true","itemLabels":["Moment around z-axis","Moment vertically around center of mass"],"items":["ShowInertiaAxis = true","ShowInertiaCM = true, ShowCenterOfMass=true"],"label":"Show axis: ","run":"Section"}
%---
%[control:editfield:37d2]
%   data: {"defaultValue":" NaN","label":"Moment around z-axis: ","run":"Nothing","valueType":"MATLAB code"}
%---
%[control:editfield:90dd]
%   data: {"defaultValue":" NaN","label":"Moment vertically around the center of mass: ","run":"Nothing","valueType":"MATLAB code"}
%---
%[control:button:2fa9]
%   data: {"label":"Check","run":"Section"}
%---
%[text:image:3f7b]
%   data: {"align":"middle","height":24,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAAjElEQVR42mP4\/\/8\/AwgnJiYapKamfgfS\/ynBUDMMYOYywBggiYcPH\/6nFIDMAJmFYQHIdmoBqFm4LZjrYPd\/gpoyGIPYVLeA5j6gmwUlJaVAxUlgDGKPBhFODaQG1QgIoqKtr\/6r99wlCYP0EG0BSMOWe\/9JwiA9oxaMWkBHC2ieD2iSk+lR6dOk2QIAjF+EgB\/BqfoAAAAASUVORK5CYII=","width":24}
%---
%[output:5b432ef4]
%   data: {"dataType":"text","outputData":{"text":"Correct!\nThis integral has cylindrical symmetries.\n","truncated":false}}
%---
%[output:8fe6e405]
%   data: {"dataType":"text","outputData":{"text":"Correct!\n","truncated":false}}
%---
%[output:255dd20c]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{t}\\mathrm{o}\\mathrm{t}\\mathrm{a}\\mathrm{l}~\\mathrm{c}\\mathrm{h}\\mathrm{a}\\mathrm{r}\\mathrm{g}\\mathrm{e}~\\mathrm{Q}~\\mathrm{i}\\mathrm{s}~\\int_0^{2\\,\\pi } \\int_0^h \\int_0^R \\frac{\\rho_0 \\,z}{h}\\,r\\;\\textrm{d}r\\;\\textrm{d}z\\;\\textrm{d}\\theta =\\frac{\\pi \\,R^2 \\,h\\,\\rho_0 }{2}\\ldotp"}}
%---
%[output:06f3908e]
%   data: {"dataType":"text","outputData":{"text":"Correct!\nThis 2D integral has rotational symmetry and works well in polar coordinates.\n","truncated":false}}
%---
%[output:324beda8]
%   data: {"dataType":"text","outputData":{"text":"Correct!\n","truncated":false}}
%---
%[output:90eb4d3b]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{a}\\mathrm{r}\\mathrm{e}\\mathrm{a}~\\mathrm{o}\\mathrm{f}~\\mathrm{t}\\mathrm{h}\\mathrm{e}~\\mathrm{a}\\mathrm{n}\\mathrm{n}\\mathrm{u}\\mathrm{l}\\mathrm{u}\\mathrm{s}~\\mathrm{i}\\mathrm{s}~\\int_0^{2\\,\\pi } \\int_{r_0 }^R r\\;\\textrm{d}r\\;\\textrm{d}\\theta =\\pi \\,\\left(R^2 -{r_0 }^2 \\right)\\ldotp"}}
%---
%[output:3254b1ae]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{a}\\mathrm{v}\\mathrm{e}\\mathrm{r}\\mathrm{a}\\mathrm{g}\\mathrm{e}~\\mathrm{p}\\mathrm{o}\\mathrm{w}\\mathrm{e}\\mathrm{r}~\\mathrm{i}\\mathrm{s}~\\frac{\\int_0^{2\\,\\pi } \\int_{r_0 }^R \\frac{P_0 }{r^2 }\\,r\\;\\textrm{d}r\\;\\textrm{d}\\theta }{\\pi \\,\\left(R^2 -{r_0 }^2 \\right)}=\\frac{2\\,P_0 \\,\\log \\left(\\frac{R}{r_0 }\\right)}{R^2 -{r_0 }^2 }\\ldotp"}}
%---
%[output:9487e433]
%   data: {"dataType":"text","outputData":{"text":"Correct!\nThis integral works well in Cartesian coordinates.\n","truncated":false}}
%---
%[output:3a3fb27c]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAA0gAAAH6CAYAAAA9emyMAAAAAXNSR0IArs4c6QAAIABJREFUeF7t3Xvwb1VdP\/71OYeLDApqXjCVHxwD8zKVEgqKOV5iGk0TpwPJTwNCuRRIkAgUaXhJDQPxoCCKXPLHBEcajS6TmTOWBP2h5MyvHHE6OF7BSueH9kUU+vxmvTnv4+fzOe\/PZ9\/3Xmvvx5lpTNl7rdd6vNbncJ5n7fd+Ly0vLy8HvwgQIECAAAECBAgQIEAgLAlIdgEBAgQIECBAgAABAgQeEhCQ7AQCBAgQIECAAAECBAjsFBCQbAUCBAgQIECAAAECBAgISPYAAQIECBAgQIAAAQIEVgs4QbIjCBAgQIAAAQIECBAg4ATJHiBAgAABAgQIECBAgIATJHuAAAECBAgQIECAAAECCwU8YmdjECBAgAABAgQIECBAYKeAgGQrECBAgAABAgQIECBAQECyBwgQIECAAAECBAgQILBawAmSHUGAAAECBAgQIECAAAEnSPYAAQIECBAgQIAAAQIEnCDZAwQIECBAgAABAgQIEFgo4BE7G4MAAQIECBAgQIAAAQI7BQQkW4EAAQIECBAgQIAAAQICkj1AgAABAgQIECBAgACB1QJOkOwIAgQIECBAgAABAgQIOEGyBwgQIECAAAECBAgQIOAEyR4gQIAAAQIECBAgQIDAQgGP2NkYBAgQIECAAAECBAgQ2CkgINkKBAgQIECAAAECBAgQEJDsAQIECBAgQIAAAQIECKwWcIJkRxAgQIAAAQIECBAgQMAJkj1AgAABAgQIECBAgAABJ0j2AAECBAgQIECAAAECBBYKeMTOxiBAgAABAgQIECBAgMBOAQHJViBAgAABAgQIECBAgICAZA8QIECAAAECBAgQIEBgtYATJDuCAAECBAgQIECAAAECTpDsAQIECBAgQIAAAQIECDhBsgcIECBAgAABAgQIECCwUMAjdjYGAQIECBAgQIAAAQIEdgoISLYCAQIECBAgQIAAAQIEBCR7gAABAgQIECBAgAABAqsFnCDZEQQIECBAgAABAgQIEHCCZA8QIECAAAECBAgQIEDACZI9QIAAAQIECBAgQIAAgYUCHrGzMQgQIECAAAECBAgQILBTQECyFQgQIECAAAECBAgQICAg2QMECBAgQIAAAQIECBBYLeAEyY4gQIAAAQIECBAgQICAEyR7gAABAgQIECBAgAABAk6Q7AECBAgQIECAAAECBAgsFPCInY1BgAABAgQIECBAgACBnQICkq1AgAABAgQIECBAgAABAckeIECAAAECBAgQIECAwGoBJ0h2BAECBAgQIECAAAECBJwg2QMECBAgQIAAAQIECBBwgmQPECBAgAABAgQIECBAYKGAR+xsDAIECBAgQIAAAQIECOwUEJBsBQIECBAgQIAAAQIECAhI9gABAgQIECBAgAABAgRWCzhBsiMIECBAgAABAgQIECDgBMkeIECAAAECBAgQIECAgBMke4AAAQIECBAgQIAAAQILBTxiZ2MQIECAAAECBAgQIEBgp4CAZCsQIECAAAECBAgQIEBAQLIHCBAgQIAAAQIECBAgsFrACZIdQYAAAQIECBAgQIAAASdI9gABAgQIECBAgAABAgScINkDBAgQIECAAAECBAgQWCjgETsbgwABAgQIECBAgAABAjsFBCRbgQABAgQIECBAgAABAgKSPUCAAAECBAgQIECAAIHVAk6Q7AgCBAgQIECAAAECBAg4QbIHCBAgQIAAAQIECBAg4ATJHiBAgAABAgQIECBAgMBCAY\/Y2RgECBAgQIAAAQIECBDYKSAg2QoECBAgQIAAAQIECBAQkOwBAgQIECBAgEAzgS1btoQdO3Y0G8TdBAgkJeAEKal2KIYAAQIECBBITSCGoKJfQlKRkH9OIB8BASmfXqmUAAECBAgQ6ECgTAAqmlZAKhLyzwnkIyAg5dMrlRIgQIAAAQI1BdoIQbOpNy+Fpc1LIey1OYQHl8PyfQ\/M\/mcBqWZj3EYgQQEBKcGmKIkAAQIECBCoJtB6ANq8KWzab69ZEde9\/\/0Li3nt8W+YhSQBqVqvXE0gdQEBKfUOqY8AAQIECBCYCbQegvbaHDbtu+e6AaiI\/bXHvX7XJU6QirT8cwL5CAhI+fRKpQQIECBAYNQCrQegEqdATUAFpCZ67iWQroCAlG5vVEaAAAECBEYl0FoAiiorPgvU5BSoLvDrTjzN54\/q4rmPQOICAlLiDVIegbICN954Y7jgggvCDTfcEI444oiyt7mOAAECrQq0FoLmAajjU6C6i3\/d604Jyz\/639ntHq+rq+g+AmkKCEhp9kVVBCoLCEiVydxAgEANgdYC0IpToKW9NoelBp8FqrGMxrcISI0JDUAgWQEBKdnWKIxANQEBqZqXqwkQWF+gtRCU+ClQkz3g80dN9NxLIG0BASnt\/qiOQGkBAak0lQsJTF6gtQCU+SlQ3Y1w36YHwhu2nrbrdo\/Y1ZV0H4E0BQSkNPuiKgKVBQSkymRuIDBqgdZC0IhPgepuAAGprpz7COQhICDl0SdVEigU6DogxT9s+VvSwja4gEBvAq0FoImeAtVtlHBUV859BPIREJDy6ZVKCWwoICDZIATGJ9BaCFpzCnTd+98\/PqyeViQg9QRtGgIDCghIA+KbmkCbAgJSm5rGItCPQGsBaMUpUNj5WmwhqJseCkjduBqVQEoCAlJK3VALgQYCAlIDPLcS6EhAAOoIdqBhYziKv7ygYaAGmJZATwICUk\/QpiHQtUDTgFTmD3I+g9R1F42fo0CZn53S6\/IoXGmqIS4UkIZQNyeB\/gUEpP7NzUigE4GmAamoKC9pKBLyz8cq0FUAWtq8FK6\/+oqxso1uXcLR6FpqQQTWFRCQbA4CIxEQkEbSSMsYRKCrELRpv72CzwIN0tLWJxWQWic1IIFkBQSkZFujMALVBASkal6unpZAVwHIKdB09pGANJ1eWykBAckeIDASgXlAevWrXx2e+MQnLlzVr\/3ar4W6f1D0iN1INsqIl1F3by8k8VmgEe+U6kubh6N4pxc0VPdzB4HcBASk3DqmXgLrCMwD0kZAN9xwQzjiiCNqGQpItdjc1KJAqwEohLC016YQX4ntFKjFJo10KAFppI21LALrCAhItgYBAqUEBKRSTC5qKNBqCFpxCvRn117ZsDK3T1VgvXAUPbzZc6q7wrrHLiAgjb3D1kegJQEBqSXIiQ\/TagByCjTx3dTP8p0e9eNsFgIpCQhIKXVDLQQSFhCQEm5OQqW1HYCCU6CEujvNUgSkafbdqqctICBNu\/9WT6C0gIBUmmoSF7YWhFYEIJ8FmsTWyWqRK8NRLNwLGrJqn2IJ1BYQkGrTuZHAtAQEpGn1u8xqm4Skj934kTJTuIbAoAIC0qD8JicwmICANBi9iQnkJSAg5dWvrqttEo7q1iZU1ZVzXx2BteHICVIdRfcQyFNAQMqzb6om0LuAgNQ7ebIT7ti6tKq2l37+4GRrFaqSbU3yhTk9Sr5FCiTQmYCA1BmtgQmMS0BAGlc\/m6xmbUD6zu\/+a+Xhjn\/dMZXv6esGoaov6bTnEZDS7o\/qCHQpICB1qWtsAiMSEJBG1MyGS2kjINUpQaiqo+aeOgIer6uj5h4C4xEQkMbTSysh0KmAgNQpb1aDDxWQ6iAJVXXU3CMg2QMEpi0gIE27\/1ZPoLSAgFSaatQX3n7rF8Pj3vcLq9ZY5xG7lJGEqpS7031t\/2fTA2H1p+wemtMrvru3NwOBVAQEpFQ6oQ4CiQsISIk3qKfyphCQ6lAKVXXU0rzH6VGafVEVgT4FBKQ+tc1FIGMBASnj5rVUegxH8dfYT5Ba4iocRqgqJBrkAgFpEHaTEkhKQEBKqh2KIZCugICUbm\/6qkxA6kt6\/XmEqm574PG6bn2NTiAXAQEpl06pk8DAAgLSwA1IYHoBKYEm1ChBqCqPtuj0KN7t80flDV1JYAwCAtIYumgNBHoQEJB6QE54ink4iiV6xC7hRrVU2hRD1XqnRwJSS5vKMAQyEhCQMmqWUgkMKSAgDak\/\/NwC0vA9SL2C3ENVmcfrYg927NiReivUR4BAQwEBqSGg2wlMRUBAmkqnd1\/nynDkBGm6+6CLlaccqj68\/crZkj1e10XnjUkgbQEBKe3+qI5AMgICUjKt6L0QAal3chNuIDBkqHJ6ZGsSmIaAgDSNPlslgcYCAlJjwmwHEJCybZ3Cdwq0FaoEJFuKwDQEBKRp9NkqCTQWEJAaE2Y5wNpwFBfhJQ1ZtlLR6wis99mjk\/\/vravuEI5sIQLTERCQptNrKyXQSEBAasSX7c0CUratU3hJgY3eXheH+L8u+cVVI23ZvlxyZJcRIJCrgICUa+fUTaBnAQGpZ\/AEplsUjpwgJdAYJbQqICC1ymkwAqMQEJBG0UaLINC9gIDUvXFqM6wXkFKrUz0E6grEcBR\/LW0wgBOkurruI5CvgICUb+9UTqBXAQGpV+4kJhOQkmiDIjoUKDo9etGRh4UdW1fHJ4\/YddgQQxNIREBASqQRyiCQuoCAlHqH2q1POGrX02jpCZQ5PRKQ0uubigj0ISAg9aFsDgIjEBCQRtDECksQkCpguTRLAQEpy7YpmkAvAgJSL8wmIZC\/gICUfw\/LruD2W\/91waUbfUqj7MiuIzC8wPwddPdtemDDzx7F06P4yyN2w\/dMBQT6FhCQ+hY3H4FMBQSkTBtXo+zFAWm9gQSnGsRu6Vlg7Yu5YziKvzbavQJSz00yHYGEBASkhJqhFAIpCwhIKXen3dqqBSTBqV19o7UlsNG3FRUFpHk4coLUVjeMQyAvAQEpr36plsBgAgLSYPS9TtxOONqoZCdOvTZ0YpOV+QrXonAUyQSkiW0cyyWwRkBAsiUIECglICCVYsr+ou4D0iIioSn7jTPwAsoEo3mJAtLAzTI9gQwEBKQMmqREAikICEgpdKHbGoYJR06buu3qeEevEopWKhQFpJWnR\/E+L2kY7x6yMgLrCQhI9gYBAqUEBKRSTFlflF5AWvdfXVk7K76+QN1QVPf0SECq3yt3EshZQEDKuXtqJ9CjgIDUI\/ZAU+UTkASngbbIINM2DUVNTo8EpEFablICgwsISIO3QAEE8hAQkPLoU90q8w9HG63cZ5zq7ouh7mszFK09PYr\/fb0dsfbxOgFpqB1gXgLDCghIw\/qbnUA2AgJSNq2qVei4A9IiEqGp1kbp8KYuQlGV06N4rYDUYYMNTSAjAQEpo2YplcCQAgLSkPrdzj29cOS0qdsdVX70rkNR09Oj8itxJQECYxIQkMbUTWsh0KGAgNQh7sBDVw1Ij3vfs1ZV\/J3fvWPgFfQxvROntpT7CkWLTo\/i\/1bl8bq21mwcAgTyEhCQ8uqXagkMJiAgDUbf+cQCUhNiwamM3hChqEpAWvRoXZl1uYYAgXEKCEjj7KtVEWhdQEBqnTSJAauGo1j0NE+QqrRLaIpaQ4eiecfm33vk9KjKHnYtgWkLCEjT7r\/VEygtICCVpsrqQgGpz3aNPzilEoqqnB7Fa50g9flzYC4C6QsISOn3SIUEkhAQkJJoQ6tF1AlHTpBabcHOwfIOTimGokWnR+udIAlHXexpYxLIW0BAyrt\/qifQm4CA1Bt1bxMJSL1R15wo3eCUcihyelRzu7mNAIFdAgKSzUCAQCkBAakUU1YXCUhZtWtFscMEp1xCUZWA5PQo158BdRPoVkBA6tbX6ARGIyAgjaaVs4XUDUfxXi9pSHEvdBOacgxF8+6sfDlD\/N8WCQlIKe5lNREYXkBAGr4HKiCQhYCAlEWbShcpIJWmyvzC6sEp51BU5fQoXisgZb69lU+gIwEBqSNYwxIYm4CANJ6ONglHTpDGsg9WB6exhCKnR2PZn9ZBYFgBAWlYf7MTyEZAQMqmVYWFCkiFRJO4YHEoqn7ilCKWx+tS7IqaCOQjICDl0yuVEhhUQEAalL\/VyQWkVjmzGqzeSVF+oanoy2E9WpfVtlUsgd4FBKTeyU1IIE8BASnPvq2tumk4iuN5SUNee6FeKCqzxjSDk9OjMr1zDQECGwkISPYHAQKlBASkUkzJXyQgJd+iVgrsLhSVKW\/Y4CQglemRawgQEJDsAQIEGgsISI0JBx+gjXDkBGnwNq5bwLChqIxL98FJOCrTB9cQIFAk4ASpSMg\/J0BgJiAg5b8Rbv\/cvy7+MpiKS\/OIXUWwDi9PPxQVLb7d0NRFQNqxdXWNW7bnr17UFf+cwNQFBKSp7wDrJ1BSQEAqCZXwZbOAtOhXxT+jCkjDNXk6fzSvuCl3tqQoINV5OYOANNx+NzOBoQQEpKHkzUsgMwEBKbOGrSl33XC00bLq\/Rk1b6gEq59OKCqDv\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\/sp5AFs\/gM0mD0JiYwmICANBi9iQnkJSAgDdMv4WgYd7P2J1AUjpZ6\/mLYtSsXkPrbC2YikIqAgJRKJ9RBIHEBAWmYBglIw7ibtT+B1ANSfxJmIkAgFQEBKZVOqINA4gICUv8NSjUcPf6yZ63CuOesO\/rHMeMoBIrCUVzkkI\/XjQLZIggQqCwgIFUmcwOBaQoISP33XUDq39yM\/QoUBaShH6\/rV8NsBAikIiAgpdIJdRBIXEBA6r9BAlL\/5mbsV6AoIDk96rcfZiNA4CEBAclOIECglICAVIqptYtSDUdxgR6xa63Nkx6oKBxFHAFp0lvE4gkMJiAgDUZvYgJ5CQhI\/fZLQOrX22z9CwhI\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\/8y7+EN73pTeE73\/lOeP3rXx\/OPPPMsM8++whIGe8BASnj5im9lEBRQBpzOHKCVGqLuIjA6AQEpNG11IJSEVgbkOZ1ff3rX58FpvjWupe+9KXhbW97W\/jsZz8b\/vzP\/9xb7FJpXsk6hKOSUC7LVqAoHI399EhAynbrKpxAIwEBqRGfmwmsL7BeQIp33HvvveGSSy4J119\/ffiZn\/mZcPjhh4d\/\/\/d\/F5Ay21ACUmYNU25lAQEphB1bV39Fg5c0VN5GbiCQnYCAlF3LFJyLwEYBKa7hgQceCDfeeOPsBOnHP\/7x7MUNvgcpl+56c10+nVJpE4GigDT2x+ucIDXZPe4lkK+AgJRv71SeuMD3vve98Ja3vCU84xnPCKeddtrCald+Lumxj32sgJR4T1eW5\/Qoo2YptZZAUTiKg04hINXCcxMBAlkLCEhZt0\/xYxG47777wg9\/+MOw\/\/7773qzXWpr27JlS9ixY0dqZQ1Wz5QD0uMve9Yq93vOumOwPpi4O4GigCQcdWdvZAIEhhUQkIb1NzuBbAQEpJ+0asrhKCoISNn82NYutCgcOT2qTetGAgQyEBCQMmiSEgmkICAgCUhzAQEphZ\/IbmsQkLr1NToBAmkLCEhp90d1BJIREJAeasXUT4+cICXzI9lpIUUByeN1nfIbnACBgQUEpIEbYHoCuQgISPOAtOjzNqtfA5xLT+vW6QSprlwe9xWFo7gKASmPXqqSAIF6AgJSPTd3EZicgIC0UUBabzuMMzgJSOP+8S8KSMLRuPtvdQQIhCAg2QUECJQSEJDi43VtvK0t\/9AkIJX6kcnyoqJw5PQoy7YqmgCBigICUkUwlxOYqoCA1FZAyv+0SUAa7+8CAtJ4e2tlBAiUFxCQylu5ksCkBaYekNo5Paq6hdI8bRKQqvYxn+uLApLH6\/LppUoJEKgvICDVt3MngUkJCEhtPF7XxpYZPjQJSG30Mb0xisJRrFhASq9vKiJAoH0BAal9UyMSGKWAgJRKQFpve\/UXnASkUf6Ih6KAJByNs+9WRYDA7gICkl1BgEApgSkHpGEeryvVloKLuglNAlIbvUlrjKJw5PQorX6phgCBbgUEpG59jU5gNAIC0lha2Tw0CUhj2Qs\/WYeANL6eWhEBAvUFBKT6du4kMCmBqQakfE+Pqm7P8sFJQKpqm\/71RQHJ43Xp91CFBAi0JyAgtWdpJAKjFhCQRt3edRa3ODQJSOPaC0XhKK5WQBpXz62GAIGNBQQkO4QAgVICAlIppglctBQEpHG1uSggTT0c7di6+i8KtmxfHtcGsBoCBHYTEJBsCgIESglMMSBN5\/G6Ultg10WPv+zZq26456wvhBDKP6JXbTZXdylQFI6cHoUgIHW5A41NIE0BASnNvqiKQHICAlJyLcmgIKEp9SYJSMUdEpCKjVxBYGwCAtLYOmo9BDoSmFpAcnrU0UZy0tQVbK1xiwLS1B+vi6gCUq2t5SYCWQsISFm3T\/EE+hMQkPqznuZMTpv67ntROIr1CEgCUt\/70nwEUhAQkFLoghoIZCAgIGXQpNGVKDR12dKigCQcPaTvBKnLXWhsAmkKCEhp9kVVBJITmFJA8nhdcttvRUFCUxvdKQpHTo9+oiwgtbHjjEEgLwEBKa9+qZbAYAIC0mD0Ji4UEJoKidZcICCVFxOQylu5ksBYBASksXTSOgh0LDCVgOT0qOON1OvwgtMibuGo2iYUkKp5uZrAGAQEpDF00RoI9CAgIPWAbIoeBIQmAanaNhOQqnm5msAYBASkMXTRGgj0ICAg9YBsioEEphWaigKSlzOs3oYC0kA\/lqYlMKCAgDQgvqkJ5CQwhYDk8bqcdmQftY4vOBWFo6gqIAlIffx0mYNAygICUsrdURuBhAQEpISaoZQBBfIOTQJS9a3jBKm6mTsI5C4gIOXeQfUT6Elg7AHpnz93x0LJvP843NPmmPw0eewS4ajeRhWQ6rm5i0DOAgJSzt1TO4EeBaYakBYR5\/HH4R43h6nWEUhrpwhI9TaqgFTPzV0EchYQkHLuntoJ9CggIG2MndYfhXvcGKaqKDDcTikKSD57tLiVAlLFLe5yAiMQEJBG0ERLINCHwJgD0nqP1zV1He6Pwk0rd3+\/At3vlKJwFNcrIAlI\/e57sxFIV0BASrc3KiOQlICA1F47uv\/jcHu1Lhrp8Zc9e9X\/fM9ZX+h2wsmO3t5OEZAmu4ksnACBGgICUg00txCYosBYA1JXp0dV90h7fxSuOnP16wWk6mbt3VF9pwhH7ekbiQCBaQgISNPos1USaCwgIDUmrDxA9T8KV56i1g0CUi22Dm\/aeKcISB3SG5oAgVEKCEijbKtFEWhfQEBq37TuiEMHJwGpbuf6vu+hnVIUkHz2qO++mI8AgdQFBKTUO6Q+AokIjDEgpfJ4XRst7jM0CUhtdKyfMXYPR7vvFAGpn16YhQCBfAQEpHx6pVICgwoISIPy15q8q9AkINVqxyA3FZ0exaJe\/LzDB6nNpAQIEEhVQEBKtTPqIpCYwNgC0phOj6pslTZCk4BURXy4a4Wj4ezNTIBA3gICUt79Uz2B3gQEpN6oB5moSnASkAZpUeVJBaTKZG4gQIDATEBAshEIECglICCVYhrVReuFJgEpjzYXBSSP1uXRR1USINC\/gIDUv7kZCWQpMKaANNXH69rYeDE0CUhtSHY7RlE4irMLSN32wOgECOQrICDl2zuVE+hVQEDqlTvpyQ647Nmr6rvnrC8kXe8UixOQpth1ayZAoC0BAaktSeMQGLnAWAKS06PmG3VtQLp7nYBU5XNNzasywlxAOLIXCBAg0ExAQGrm524CkxEQkCbT6sKFlg1IiwYSmgp5G18gIDUmNAABAhMXEJAmvgEsn0BZAQGprNT4r2sSkISm7vdHUUDy2aPue2AGAgTyFhCQ8u6f6gn0JjCGgOTxuna2S9sBSWhqpy9xlKJwFK8RkNrzNhIBAuMUEJDG2VerItC6gIDUOmm2A\/YRkNbD8YjexttGQGr\/x2rH1tW7bsv25fYnMSIBAkkJCEhJtUMxBNIVyD0gOT1qb28NGZCcNq3fR+GovT2+ciQBqRtXoxJIWUBASrk7aiOQkICAlFAzlFIoMMWTJgGpcFvUukBAqsXmJgJZCwhIWbdP8QT6ExCQ+rM2U3cCYw5ORQHJZ4\/q7SsBqZ6buwjkLCAg5dw9tRPoUSDngOTxuh43SoZTjSE0FYWj2BYBqd7mFJDqubmLQM4CAlLO3VM7gR4FBKQesU01uEBuoUlA6m7LCEjd2RqZQKoCAlKqnVEXgcQEcg1ITo8S20gZl5NqaBKOut1UAlK3vkYnkKKAgJRiV9REIEEBASnBpigpCYGhg5OA1O02EJC69TU6gRQFBKQUu6ImAgkKCEgJNkVJyQr0GZqKApLPHjXbJgJSMz93E8hRQEDKsWtqJjCAQI4ByeN1A2wUU64r0EVoKgpHsRgBqdmmFJCa+bmbQI4CAlKOXVMzgQEEBKQB0E05eoGmoUlA6n6LCEjdG5uBQGoCAlJqHVEPgUQFcgtITo8S3UjKKiVQJjgJR6UoG18kIDUmNACB7AQEpOxapmACwwgISMO4m5XAXGBtaBKQ+tkbAlI\/zmYhkJKAgJRSN9RCIGEBASnh5ihtkgIxIG100uSzR+1sCwGpHUejEMhJQEDKqVtqJTCgQE4ByeN1A24UU\/cisNHp0Tw0CUjttEJAasfRKARyEhCQcuqWWgkMKCAgDYhvagJrBMo8XveS5x3OrQUBAakFREMQyExAQMqsYcolMJRALgHJ6dFQO8S8fQkIR31Jm4cAgakKCEhT7bx1E6goICBVBBvx5Qdc9uxVq7v7rC+MeLXpLU1ASq8nKiJAYFwCAtK4+mk1BDoTEJA6o81uYAFp2JYVBSSP1g3bH7MTIJC\/gICUfw+tgEAvAjkEJI\/X9bIVgoDUj\/OiWYrCUbxHQBquP2YmQGAcAgLSOPpoFQQ6FxCQOifOZgIBabhWCUjD2ZuZAIHpCAhI0+m1lRJoJJB6QHJ61Ki9lW4WkCpxtXaxcNQapYEIECCwoYCAZIMQIFBKQEAqxTSJiwSkYdosIA3jblYCBKYnICBNr+dWTKCWgIBUi22UNwlIw7S1KCD57NEwfTErAQLjExCQxtdTKyLQiUDKAcnjdZ20fN1BBaR+veNsReEoXiMg9d8XMxIgME4BAWmcfbUqAq0LCEitk2Y7oIDUf+sEpP7NzUiAwHQFBKTp9t7KCVQSSDUgOT2q1MZWLhaQWmEsPYhwVJrKhQQIEGhFQEBqhdEgBMYvICCNv8dlVygglZVq5zoBqR1HoxAgQKCsgIBUVsp1BCYuICBNfAOsWL6A1O9eKApIPnvUbz\/MRoDA+AUEpPH32AoJtCKQYkDyeF0rra08iIBUmaz2DUXhKA4sINXmdSMBAgQWCghINgYBAqUEBKRSTJO4SEDqr80CUn\/WZiJAgMBcQECyFwgQKCWQWkByelSqbZ1cJCB1wrrboMJRP85mIUCAwFoBAcmeIECglICAVIppEhcJSP20WUDqx7lolh1bl1ZdsmX7ctEt\/jkBApkLCEiZN1D5BPoSEJD6kk5\/HgGpnx4VBSSfPeqnDwJSP85mIZCSgICUUjfUQiBhgZQCksfrEt4oSmtFoCgcxUkEpFaoCwcRkAqJXEBgdAIC0uhaakEEuhEQkLpxNSqBRQICUjr7QkBKpxcqIdCXgIDUl7R5CGQukEpAcnqU+UZSfqGAcFRI1OsFAlKv3CYjkISAgJREGxRBIH0BASn9HqlwHAICUlp9FJDS6odqCPQhICD1oWwOAiMQEJBG0ERLyEKgKCD57FG\/bRSQ+vU2G4EUBASkFLqgBgIZCKQQkDxel8FGUWIjgaJwFAcXkBoRV75ZQKpM5gYC2QsISNm30AII9CMgIPXjbJZpCwhI6fVfQEqvJyoi0LWAgNS1sPEJjERg6IDk9GgkG8ky1hUQjtLcHAJSmn1RFYEuBQSkLnWNTWBEAgLSiJppKUkKCEhJtiUISGn2RVUEuhQQkLrUNTaBEQkISCNqpqUkKVAUkHz2aJi2CUjDuJuVwJACAtKQ+uYmkJHAkAHJ43UZbRSl1hIoCkdxUAGpFm3jmwSkxoQGIJCdgICUXcsUTGAYAQFpGHezTkOgKCAJR8PtAwFpOHszExhKQEAaSt68BDITGCogOT3KbKMot7JAUThyelSZtNUbBKRWOQ1GIAsBASmLNimSwPACAtLwPVDBOAUEpLT7KiCl3R\/VEehCQEDqQtWYBEYoICCNsKmWlIRAUUDyeN2wbRKQhvU3O4EhBASkIdTNSSBDgSECksfr0twoB1z27FWF3X3WF9IsNIOqisJRXIKAlEEjlUiAwKgEBKRRtdNiCHQnICB1Z5vbyAJSex0rCkjCUXvWRiJAgEBZAQGprJTrCExcoO+A5PQo3Q0nILXTm6Jw5PSoHWejECBAoKqAgFRVzPUEJiogIE208QuWLSC1sxcEpHYcjUKAAIG2BQSktkWNR2CkAgLSSBtbY1kCUg20BbcUBSSP17XjbBQCBAhUFRCQqoq5nsBEBfoMSB6vS3uTCUjN+1MUjuIMAlJzZyMQIECgjoCAVEfNPQQmKCAgTbDp6yxZQGq+F4oCknDU3NgIBAgQqCsgINWVcx+BiQn0FZCcHqW\/sQSkZj0qCkdOj5r5upsAAQJNBQSkpoLuJzARAQFpIo0usUwBqQTSBpcISM383E2AAIGuBQSkroWNT2AkAr0FpH+64yGxpZHAjXAZAlKzphYFJI\/XNfN1NwECBJoKCEhNBd1PYCICfQSkf56Ho\/VMhaYkdpuAVL8NReEojiwg1fd1JwECBNoQEJDaUDQGgQkIJBGQFjkLTb3vPgGpPnlRQBKO6tu6kwABAm0JCEhtSRqHwMgFug5IhadHVX0Fp6pipa8XkEpTrbqwKBw5Parn6i4CBAi0LSAgtS1qPAIjFcguIDlt6mwnCkj1aAWkem7uIkCAQN8CAlLf4uYjkKnAKAKS0NTK7hOQ6jEWBSSP19VzdRcBAgTaFhCQ2hY1HoGRCnQZkFp\/vK5pDzyet6GggFR9gxWFoziigFTdtY87dmxd\/RvClu3LfUxrDgIEBhQQkAbENzWBnAQmFZCcNAlILf9wFgUk4ahl8BaHE5BaxDQUgUwEBKRMGqVMAkMLdBWQkjs9qgLtpKmK1mSvLQpHTo\/S3hoCUtr9UR2BLgQEpC5UjUlghAICUsmmCk0loaZzmYCUd68FpLz7p3oCdQQEpDpq7iEwQYEuAlLWp0dV9oDQVEVrdNcWBSSP16XdcgEp7f6ojkAXAgJSF6rGJDBCAQGp5aYKTS2DpjlcUTiKVQtIafZuXpWAlHZ\/VEegCwEBqQtVYxIYoYCA1FNTBaeeoPuZpiggCUf99KHJLAJSEz33EshTQEDKs2+qJtC7QNsBaTKP17XRKaGpDcXexygKR06Pem9JrQkFpFpsbiKQtYCAlHX7FE+gPwEBqT\/rUjMJTaWYhrxIQBpSv725BaT2LI1EIBcBASmXTqmTwMACbQYkp0cdNVNo6gi23rBFAcnjdfVc+75LQOpb3HwEhhcQkIbvgQoIZCEgIGXRpt2LFJoGaVxROIpFCUiDtKbypAJSZTI3EMheQEDKvoUWQKAfAQGpH+deZhGaOmcuCkjCUectaG0CAak1SgMRyEZAQMqmVQolMKxAWwHJ43XD9nHd2YWm1hpTFI6cHrVG3ctAAlIvzCYhkJSAgJRUOxRDIF0BASnd3nRWmdBUi1ZAqsWW7E0CUrKtURiBzgQEpM5oDUxgXAJtBCSnRyPYE0JTYROLApLH6woJk7pAQEqqHYoh0IuAgNQLs0kI5C8gIOXfw85WIDTtoi0KR\/FCAamzndjJwAJSJ6wGJZC0gICUdHsURyAdAQEpnV5kUclEQ1NRQBKOsti9iiRAYOICAtLEN4DlEygr0DQgebyurHT61x3w\/mevKvLuN36hfNEjDk5F4cjpUflt4koCBAgMKSAgDalvbgIZCQhIGTWr41IbBaRFtY0kNAlIHW88wxMgQKAnAQGpJ2jTEMhdoElAcnqUe\/dX1996QBpJaCoKSB6vG9fPgdUQIDBeAQFpvL21MgKtCghIrXJmPVgvASmz0FQUjuJyBKSst73iCRCYkICANKFmWyqBJgICUhO9cd07WEBKODQVBSThaFw\/A1ZDgMC4BQSkcffX6gi0JlA3IHm8rrUWJDNQUgEpgdBUFI6cHiWzdRVCgACBUgICUikmFxEgICDZA3OB5ANSz6FJQPKzQYAAgXEJCEjj6qfVEOhMoE5AcnrUWTsGHTjLgNRhaCoKSB6vG3S7mpwAAQKVBQSkymRuIDBNAQFpmn1ftOrRBKQWQlNROIpTCEh+dggQIJCXgICUV79US2AwAQFpMPrkJh51QKoYmooCknCU3PZVEAECBAoFBKRCIhcQIBAFqgYkj9eNd99MLiCtE5qKwpHTo\/H+DFgZAQLjFhCQxt1fqyPQmoCA1Bpl9gNNPSCdctZZ4X9DCNu2\/enqXi7t3lonSNlvdwsgQGCCAgLSBJtuyQTqCFQJSE6P6gjnc8\/YA9Jpv\/u74X+Xl2ch6IHl5Q0bc8Xll6z7z1\/y\/MPzaapKCRAgQGCXgIBkMxAgUEpAQCrFNImLcg9IZ59zTvifBx8sFYA2aujSUggf3CYgTWLTWyQBApMSEJAm1W6LJVBfQECqbze2O3MISFVOgTbsz+alsLRpKYTNm8LmR+w5u\/SB\/7xv9p+bN4Vw+fsXBySnR2Pb9dZDgMCUBASkKXXbWgk0ECgbkDxe1wA5k1tTCEgrT4Hmj8PV5Vvac9OqAHTJpZeuO9Q5Z5+9KyB5vK6ueF737di6+sNlW7Zv\/NhlXqtTLQECiwQEJPuCAIFSAgJSKaZJXNRXQOryFGijELRRE896\/Rlh+YcPzC4RkCax3YOANI0+WyWBlQICkv1AgEApgTIByelRKUoX7RRoLQCFEKqcAjVpwFkn\/XZY\/nF8fcP6AcnjdU2E07tXQEqvJyoi0LWAgNS1sPEJjERAQBpJI3texvyV2HHaojfCbVjams8C1T0Barr8N772tNkQG72gQUBqqpzW\/QJSWv1QDYE+BASkPpTNQWAEAgLSCJrYwRJaOwVa8DKEoULQRkzzgBTf2\/CBBW+wE4462GQDDykgDdwA0xMYQEBAGgDdlARyFCgKSB6vy7Gr5Wo+9ayzwoM7Lx3DKVC5Ve9+1crH6x62ZwiXXrr7G+wEpLq66d7XNCAV\/d6Z7spVRmC6AgLSdHtv5QQqCRT9S15AqsSZ1MWn7\/xi1BiC2gpA8dXYm\/bdI6R4ClQX\/40nnB7Cgw+9wWy9FzQISHV1071PQEq3Nyoj0JWAgNSVrHEJjExgo4AkHKXd7PhK7P\/z4INOgRq2af543XoBSThqCJzo7U0CUtFfLCW6ZGURmLyAgDT5LQCAQDmBjQPSF3YOsvr7QsqN7Ko2BFo7BVrxRrgxngI1sS56QYOA1EQ33XubBqSVK9uxY0e6C1UZAQK7BAQkm4EAgVIC5QLSoqGEplLABRetPAVq+sWoIZE3wrXh0ucYG72gQTjqsxP9ztU0IK0MRfH30bW\/hKZ++2k2AmUEBKQySq4hQCCsF5D++Z\/mp0dVkISmRVpOgarsof6vnQekPTaHsO2y1S9oEJD670dfM7YZkPqq2TwECDQTEJCa+bmbwGQE2g1I0zxpajMAOQXq90fP54\/69U5pNgEppW6ohUA\/AgJSP85mIZC9wKKAVO\/0qApFfidNrb0Se81ngd531bYqcK5tWWCjgOT0qGXsxIarG5C8oCGxRiqHQAUBAakClksJTFlgmICU3kmTU6Bp\/hRs9IIGAWnce2LIgHT77beH448\/PrzrXe8Kxx133ELo7373u+Hkk08OBx54YHj3u98d9tlnn3E3xOoI9CAgIPWAbAoCfQncf\/\/94ZZbbglXXHFFuOuuu8LBBx8cTj\/99PCKV7wi7L333o3KSCcgdRuaWn0ltlOgRnsupZvXC0jCUUpd6qYWAakbV6MSSFlAQEq5O2ojUEHggQceCNu2bQtXXnllOOmkk8JznvOccNttt4XrrrtuFpLOPPPMsMcee1QYcfWlawNS94\/X1S51543rP57nFKip7fTunwekzZtCuPz9P3lBg4A0\/r0gII2\/x1ZIYK2AgGRPEBiJwOc+97lZELrwwgvDscceG5aWlsLy8nK46aabwjve8Y5w7bXXhsMOO6z2anMKSOufAtX8TFN8Lfaem0P8XiCfBaq9hbK90eePsm1dK4ULSK0wGoRAVgICUlbtUiyBxQLx9Og973lPuPXWW8PVV18dnvCEJ+y68Nvf\/vbs+fTnP\/\/54bzzzqt9irQyIKVwetTeKdBS8Ea4aj9Zh\/7RM1fdcOcf\/b\/VBsjs6vUCktOjzBrZY7ltvaDBZ5B6bJqpCKwQEJBsBwIjELj33nvDGWecEfbff\/\/Zh3T33XffXau67777wvnnnx++973vhcsvvzzst99+tVbcd0Bq9YtR44ornQLVPGmqJZvfTVMNSEtLIXxwm8fr8tux\/VcsIPVvbkYCbQoISG1qGovAQALzU6KjjjoqXHDBBbPH6+a\/4mN28Q1In\/nMZ8I111wTnvzkJ9eqsouAFF+JHX89GEJ4YHm5Vl27booBaFM8DdoUNj9iz3DJpZc2G2+3u4WmOYmAFILTo5Z\/vEY2XNsBqQxPfBmPt9iVkXINgWIBAanYyBUEkhf4yle+MnsxQ\/wXZHyMbu2v+PhdfLtdDEiHHHJIrfXM\/4Vf5fG69h6D21lypVOgWsuseNM0Q9NUA1LM3x\/YeYIkIFX8UZnY5W0HpJe85CXh6U9\/+kLF+JTAJz\/5yXDEEUcISBPbZ5bbnYCA1J2tkQn0JjBkQGrzi04PFo0AABZqSURBVFFXfhboso9c3ptfuxONPzRNKSCt\/PzRPnuFcMklDz1iJyC1+1MzttHaDki+B2lsO8R6UhcQkFLvkPoIlBBoIyDFf6Gv\/LVjx45V\/z3+86VNm0PYtMfO\/9w8++eb9n5EiQpXXLLzUbj4VrjpvBFuXKFpqgHpisuFo2o\/7NO8uq1wFPW8pGGae8iqhxcQkIbvgQoINBYo8xmk+BrwtW+422jitYGpTpGzQDVLUatD1eXb\/586w43snnxDk4B0+Mj2ouW0KSAgtalpLALDCAhIw7iblUCrAvO32D3qUY\/a7Rn0Nt9i12rR6wy2K1TNg9Uee82unEaoyiM0TTEgzd9g59G6Pn4XyHsOASnv\/qmeQBQQkOwDAiMQ6Pt7kFaStXHS1LQF4w5V6YWmKQak+QsaBKSmP63jv19AGn+PrXD8AgLS+HtshRMRiI\/QnX766eHCCy8Mxx577OxV3\/EV39dff31473vfG6699tpw2GGH1dZo81\/6SYaq2eerNmdyUjVsaJpiQNq8KYTL33+JlzPU\/h1kGje2+ftkFPMZpGnsG6tMT0BASq8nKiJQSyCeIm3bti1cccUV4YQTTghHHnlkuO2228J11103C05nnnlm2GOPPWqNHW9q+1\/8VQsRqorE+gtNUwlIK99gF1\/Q4PSoaA\/6523\/Pikg2VMEhhEQkIZxNyuBTgTuv\/\/+sH379tn3Hd11113h4IMPnoWj+P1Ie++9d+052\/6Xfu1CKt4oVHUTmgSkihvR5ZMRyPX3ysk0yEIJlBQQkEpCuYzAlAWm9C\/98Yeq5qFpagEpvqDhy1\/4pyn\/FmDtJQWm9HtlSRKXEchSQEDKsm2KJtCvgH\/pb+ydf6iqFpqmFpBi9++8Q0Dq93edPGfze2WefVM1gbUCApI9QYBAoYB\/6RcSVb4g\/VC1fmgSkCq32w0TEPD75ASabImTERCQJtNqCyVQX8C\/+OvbtXlnCqEqrufTh921allH\/9vPhcu339DmUgcfa+ULGh74\/74ZduzYMXhNChhGYMfW1X9ZsGX78sJC\/D45TH\/MSqALAQGpC1VjEiBAIBGBLkLV2oD00s8fXLjaRd9VlXKoWhmQPF5X2N5RXyAgjbq9FkdgoYCAZGMQIECAwCqBLkJVHeLdQlX8nqqbb6wzVOV75gHJ6VFlutHdICCNrqUWRKBQQEAqJHIBAQIECKwVWPs40dhClYBkz88FBCR7gcD0BASk6fXcigkQINBIoK3PWqQcqjbt86iZkROkRltlFDeXCUht\/UyMAswiCIxAQEAaQRMtgQABAn0KDPmHwSFClRc09Lm70ptLQEqvJyoi0LWAgNS1sPEJECAwMoEhA1Idyr5DlUBVp0vp3iMgpdsblRHoSkBA6krWuAQIEBipQG4BqU4bmqyxTiATqup0qZ97BKR+nM1CICUBASmlbqiFAAECiQs0CQ6JL21VeX2vU6hKd3cISOn2RmUEuhIQkLqSNS4BAgRGKNB3cBiKMId1ClX97I6igJTDXulHyiwExiMgII2nl1ZCoDWBr33ta+Hiiy8On\/rUp2ZjHn300eHcc88NBx54YGtzGChPgSn8YXDMaxSqqv\/cCUjVzdxBIHcBASn3DqqfQMsCd955Zzj99NPDfvvtF0444YTZ6FdddVW4\/\/77wxVXXBEOPfTQlmc0HIG0BMYckOpITz1UCUh1do17COQtICDl3T\/VE2hV4L777gvnn39++Na3vhW2bdsWDjjggNn4d999dzjzzDPDwQcfHN7+9reHvffeu9V5DUYgJQEBqXk3xhSqBKTm+8EIBHITEJBy65h6CXQo8KUvfSmceOKJ4dRTTw2\/9Vu\/tWqmj370o+FDH\/pQuPbaa8PTnva0DqswNIFhBQSkYfxTDVUC0jD7wawEhhQQkIbUNzeBxAT++q\/\/enZSdP3114ejjjpqVXW33357OP7442cnSy9\/+csTq1w5BNoTEJDas+x6pD5C1UYByV7pusPGJzCMgIA0jLtZCSQpEE+Jrr766nDNNdfs9lmj+Nmkk046KbzmNa8JZ5xxRpL1K4oAAQJFAlVD1acPu2vVkFu2L+\/67wJSkbZ\/TiBPAQEpz76pmkAnAu95z3vCLbfcMgtIhxxyyKo5vvKVr8wC0ite8Ypw3nnndTK\/QQkQIJCiQJVQ5Ut\/U+ygmghUExCQqnm5msCoBQSkUbfX4ggQqClQ5aRoUZgSmmrCu43AQAIC0kDwpiWQooCAlGJX1ESAwJACVcLRkHWamwCB9gQEpPYsjUQge4Eyn0E6+eSTd3vDXfYLtwACBAisIyAg2RoEpicgIE2v51ZMYF2B+VvsbrjhhnDEEUesus5b7Ma1cap+piz2P54wxpd4PPrRj96FUXWccSlazRQEBKQpdNkaCawWEJDsCAIEdgn4HqTpbIaqweaOO+4Il19+ebj00kvDfvvtJyBNZ6tMfqV9BKT7779\/9oKcK664Itx1112zL+U+\/fTTZy\/F8cXck9+CAAYQEJAGQDclgVQF7rvvvnD++eeHb33rW7PvOzrggANmpX7zm98Mp5xySnjGM54R3v72t\/sXdqoNrFBXmYC0vLw8C0Wf+MQnwhOf+MTwn\/\/5n+GnfuqnQrz3T\/7kT8ILX\/jC2f\/v7YYV4F2alUAf4eiBBx6Y\/X575ZVXzn6WnvOc54TbbrstXHfddbOQFL+bbo899sjKTbEEchcQkHLvoPoJtCwQv+8o\/ks5\/q1lDEXx11VXXRXi33DGv9089NBDW57RcEMIlA02P\/rRj2bB6KKLLgqf\/vSnw7nnnhuOO+648MhHPjJs2rRJQBqieebsTaCPgPS5z31u9nvuhRdeGI499tiwtLQU4l9O3HTTTeEd73hHuPbaa8Nhhx3W25pNRIBACAKSXUCAwG4C\/\/Ef\/xH+9E\/\/NPzDP\/zD7J8dffTRsz8YH3jggbRGIrAoIMUQHE+MPvShD81OCrdu3Tr7w9rHP\/7xcPPNN4djjjlmFpb\/+I\/\/ODz3uc+dSZQNWqmxzeuOp6Vrf8VTsl\/+5V8Op512mj2fWuN6rqfrgBRPj+Jn+2699dbZ5\/ue8IQn7Frht7\/97RBfivP85z9\/9t1zTpF6br7pJi0gIE26\/RZPgMBUBdYGm\/ljPvGUMP5N9vHHHz\/7A1kMTR\/+8IfD05\/+9PBLv\/RLIb7p8KlPfers\/4\/hKfeA9PjHPz4cddRRq7ZB\/CzeZz\/72fCkJz3JqelUf0B6Wve9994bzjjjjLD\/\/vuHd7\/73WHffffdNfP8kefvfe97s7+4WPnZv57KMw2ByQoISJNtvYUTIDBlgZXB5vd+7\/dCfHPhu971rnDOOefMPgdR9m+rcw9I8UPw8W\/n1\/6KASn+wfU3fuM3\/O39lH9QOl77\/JQohvQLLrhg9pcO81\/xMbv4M\/mZz3wmXHPNNeHJT35yx9UYngCBuYCAZC8QIEBgggLzYPOrv\/qr4SlPeUp4y1veMnuk7Hd+53dKh6PINtaA9N3vfnf2eFN8rDT+zf4+++wzwV1iyV0LFP38bPTl3V3XZnwCUxYQkKbcfWsnQGCyAvM\/mEWA73\/\/+zOH+Nmjtd9\/VQRU9Ae8ovuH+udFdc\/\/Zv\/nfu7nwtve9raw1157DVWqeUcsULQPBaQRN9\/SkhYQkJJuj+IIECDQjcDKlxTEl3DE\/x4\/j3PZZZeFxz72saUnLfoDXumBer5wo7rjZz7iZ7FuvPHGWqGx56WYLmOBop8fASnj5io9awEBKev2KZ4AAQL1BOZ\/MDvyyCNnJyR\/+7d\/O\/sOrLPPPnv2qN3Kz0JsNEPRH\/DqVdf9XRu9xS7OHkNifJNjfINYWYvuqzbD2ATKfAYpvgZ87RvuxuZgPQRSExCQUuuIeggQINCDwNpgEx+ziy9r+OIXvzj7w9gzn\/nMUlXkHpAWvcXu61\/\/+uwV9\/GxuvjZrPg5LSGp1HZwUUWB+VvsHvWoR+32WTdvsauI6XICLQoISC1iGooAAQK5CCwKNnfccUc48cQTZ6\/wjm\/PevjDH164nNwD0npvsfvmN785C4zf+MY3Zm8QO+SQQwotXECgqoDvQaoq5noC\/QgISP04m4UAAQJJCSwKNvEPa\/EzSPFlDfHNba9+9asLa56Ps+gkZn7z0572tPArv\/IrhWP1eUGZYBc\/gxRfvRy\/GDe+7tsvAl0IxEfoTj\/99Nn3jx177LGz08r4iu\/rr78+vPe97w3XXnttOOyww7qY2pgECKwjICDZGgQIEJigwHoBIZ6cnHLKKeHHP\/5xuOqqq8JBBx20oU7RZ3nizaeeeurC7xoakr1MQLr99ttnX5ibYv1D2qUwd5WXF8wfVXve854XjjvuuFXlVxmnyrrnr4mPj6yu\/fWIRzwivOAFL5h91u8Zz3hGePDBB8O2bdtmLwY54YQTQvxc4G233Rauu+66WXA688wzK716v0qdriVAYLGAgGRnECBAgMDkBMoEpPkJUnxZwzHHHDM5o5QXXCXY\/OhHP5p9liyGkpe\/\/OW9BqT\/+Z\/\/CS996UvDnnvuuWve+Wfc4v\/wgQ98IMQvib3\/\/vvD9u3bZ49z3nXXXeHggw+ehaP4COjee++dcivURmCUAgLSKNtqUQQIECCwkUBRQPrOd74T3vjGN87+sBofcYqPCfqVjkCZgPTVr341\/PZv\/3aIJzbxJSTxzYSxr\/GLkeMjpPEzdmXGqbPqoi8a\/vKXvzz7IuL4MpT4GF2Zz\/vVqcM9BAjUExCQ6rm5iwABAgQyFtjos1P\/9V\/\/Ff7qr\/4qxEez4udCXve613mLXWK9LhNs4ud4YjC69dZbwznnnBO2bNkSLr744tnpzD777DNbUZlxFi19HoDiFyufd955u11SFJDmj\/197Wtfm7018tGPfnRiwsohMG0BAWna\/bd6AgQITFJgo89OzT8jEoPR4YcfHjZt2jRJo5QXvSjYfOlLXwpnnHHGru+weuITnzg7MYongfHLkONbGh\/zmMfM3k44P7EZKiD94Ac\/mIW2H\/7wh+Hyyy8P++23X8rcaiMwOQEBaXItt2ACBAgQIJC3wNpgc+edd84+sxNPYi655JLw5Cc\/ebbAGJpuuummWRiJX8r6iU98IrzhDW8I8XuHhjpBiuHo5ptvnj3m9853vrPU2yLz7pbqCeQnICDl1zMVEyBAgACBSQusDEgPe9jDZgEovqY+vlAjPkpX9lfXJ0iL3mIXa4svXojh6FWvepUTyrLNch2BHgUEpB6xTUWAAAECBAg0F5gHm3gKEx9Ri5\/5if956KGHVhq8bECaf2bolltu2XD8+AXL8VXi888gLXqL3X\/\/93+Hv\/u7vwv33ntvePOb3zx7tfcee+xRqW4XEyDQrYCA1K2v0QkQIECAAIGWBWKw+djHPhYe+chHhvjdXfFLjd\/+9rfvevlC2enKBqT4qvC\/\/Mu\/DPEV3fFXDEyf\/OQnw5Oe9KTZa7rnv+L\/Hz+3VvSShhiO\/uiP\/ij8\/d\/\/\/ez7j1aOUbZ21xEg0J2AgNSdrZEJECBAgACBDgRisPnQhz40eyPdIYccEj7zmc\/MPtMTg1KVX2UD0toxm77FLo4Xv4j4N3\/zN8OJJ54YLrjgAm9KrNI41xLoWEBA6hjY8AQIECBAgEC7AjHYfPzjHw\/btm2bfa\/RWWedFeLr2a+66qpw0EEHlZ5syIA0f5PiYYcdNgt381ePly7ehQQIdCYgIHVGa2ACBAgQIECgC4G1wSaeIJ122mnhta99bfj93\/\/90p\/pGTIgzU+QTj311Nmrx\/0iQCAdAQEpnV6ohAABAgQIECghsDbY3H\/\/\/eFtb3vb7HNC8WUNL3zhC0uMMtwXxcZXfb\/1rW8N8aUPH\/7wh0vXW2pRNS+KtcSTuPhGwPh9Umt\/ff7zn589DnjKKafM\/vnS0lLNmdxGIH0BASn9HqmQAAECBAgQWCGw6ORn\/sjagQceGC677LLZF8YW\/Zq\/7OGYY47Z9d1IK++Jr+OOn2s64IADioZa9c83eovd97\/\/\/dlb7OL3MsWwcfbZZ89e+z30r\/gCipNOOin89E\/\/9G5fXru8vDz7366\/\/vpwzTXXhGc+85lDl2t+Ap0KCEid8hqcAAECBAgQaFtgUUCKf4iPf4C\/6KKLwrnnnjt75K7olGP+sof16othIQaC+CKIKr\/mAWnR9yDtueee4bnPfe7sBQ0veMELkghHcW3xe6TimwD\/4i\/+Ilx77bUhfjZq\/it+viuGucc97nHhve99b3j4wx9ehcO1BLITEJCya5mCCRAgQIAAAQLtC3z2s58Nb3jDG8KZZ5656jG6+eelYoCK3\/PkF4GxCwhIY++w9REgQIAAAQIESgjcfffdIb40Yt999w0f+MAHZo8dxpO5iy++ePZY4NVXX13pLYElpnQJgSQFBKQk26IoAgQIjFvgy1\/+cjj55JNni4x\/6HrqU5+6a8Ff\/epXZ4\/zPPjgg7Mv0Tz00EPHjWF1BBIRmIehP\/uzP9v1mN08NP3CL\/xC+MM\/\/MPSbwhMZEnKIFBLQECqxeYmAgQIEGgiEP8gdtNNN82+IDN+CD4+uhO\/B+a+++6b\/SEsvo3sne98Z\/j1X\/\/1ws+RNKnDvQQIrBZY+7a6f\/zHf5x9nuvKK69M4m17+kWgDwEBqQ9lcxAgQIDAbgLxVccxIMVHd973vveFl73sZbMPiJ9\/\/vnhla985a7QhI4Agf4E7r333tnnj+JLG+LbAOOX78bQFP\/zMY95TH+FmInAgAIC0oD4piZAgMDUBeaP2u2\/\/\/7hzW9+8+y7bDZv3jz7w9hBBx00dR7rJzCIwEc\/+tFw6aWXzv7vgx\/8YHjRi17ku48G6YRJhxIQkIaSNy8BAgQIzD4APn\/ULn4wPH7hZ3yU58UvfjEdAgQGEvjSl740+1LYpzzlKeFrX\/va7GfSdx8N1AzTDiIgIA3CblICBAgQmAvER+3iY3V\/8zd\/E17zmteEt771rWGvvfYCRIDAQALxZ\/JNb3pT+NSnPhWOPvpo3300UB9MO5yAgDScvZkJECBAIIRw5513htNPPz3cdddd4eCDD\/bmOruCQAICN9544+wzgu9617t891EC\/VBCvwICUr\/eZiNAgACBFQLxb6rjiVH8m+r4Nrv4kob4N9YXXXRRePjDH86KAIGBBK6\/\/vpw3XXX+e6jgfxNO6yAgDSsv9kJECAwWYH4+aOPf\/zj4Q\/+4A\/Ca1\/72nDuuefOvpDyYx\/7mFd8T3ZXWHgKAt\/4xjdmXxj7vOc9L5x33nm++yiFpqihVwEBqVdukxEgQIDAXGD+aN3Kt9b5klj7g8AwAvEFKfFxujvuuCPEn8P4Su\/4Nsn4oga\/CExNQECaWsetlwABAgkIzB+tu+WWW3Z9B9K8rPl3Ib3iFa\/wqF0CvVLCdAS2bdsW4v\/FUBRfuX\/44YdPZ\/FWSmCFgIBkOxAgQIBArwIrH61b9IWwK79A9p3vfGfYunVrr\/WZjAABAgSmLSAgTbv\/Vk+AAAECBAgQIECAgBMke4AAAQIECBAgQIAAAQK7CzhBsisIECBAgAABAgQIECCwU0BAshUIECBAgAABAgQIECAgINkDBAgQIECAAAECBAgQWC3gBMmOIECAAAECBAgQIECAgBMke4AAAQIECBAgQIAAAQJOkOwBAgQIECBAgAABAgQILBTwiJ2NQYAAAQIECBAgQIAAgZ0C\/z8rc\/Yg\/EXtnQAAAABJRU5ErkJggg==","height":320,"width":531}}
%---
%[output:7278c38a]
%   data: {"dataType":"text","outputData":{"text":"Correct!\n","truncated":false}}
%---
%[output:3e12e71e]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{t}\\mathrm{o}\\mathrm{t}\\mathrm{a}\\mathrm{l}~\\mathrm{m}\\mathrm{a}\\mathrm{s}\\mathrm{s}~\\mathrm{i}\\mathrm{s}~\\int_0^L \\int_{k\\,z}^{B+k\\,z} \\int_0^{\\frac{H}{B}\\,\\left(x-k\\,z\\right)} \\rho_0 \\;\\textrm{d}y\\;\\textrm{d}x\\;\\textrm{d}z=\\frac{B\\,H\\,L\\,\\rho_0 }{2}\\ldotp"}}
%---
%[output:39b2f143]
%   data: {"dataType":"text","outputData":{"text":"Correct!\n","truncated":false}}
%---
%[output:7b17e0b3]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{c}\\mathrm{e}\\mathrm{n}\\mathrm{t}\\mathrm{e}\\mathrm{r}~\\mathrm{o}\\mathrm{f}~\\mathrm{m}\\mathrm{a}\\mathrm{s}\\mathrm{s}~\\mathrm{i}\\mathrm{s}~\\mathrm{x}\\mathrm{b}\\mathrm{a}\\mathrm{r}=\\frac{2\\,B}{3}+\\frac{L\\,k}{2},~\\mathrm{y}\\mathrm{b}\\mathrm{a}\\mathrm{r}=\\frac{H}{3},~\\mathrm{a}\\mathrm{n}\\mathrm{d}~\\mathrm{z}\\mathrm{b}\\mathrm{a}\\mathrm{r}=\\frac{L}{2}\\ldotp"}}
%---
%[output:534ded50]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAhMAAAFACAYAAAAGUf7gAAAAAXNSR0IArs4c6QAAIABJREFUeF7t3c2rZVl5gPFd6qQGIjRxooKN0E4Fk0ClMooiOHGQkNAaDEY6YkaNoHR3ieDMLhvNoBM00hERpLQwOIh\/gqbSEz96akMhgrPYGIX0xNBh36pTde6pfc7Za6+19l4fvzvR7rs+3vW877n36Xftc+6VN954443BFwIIIIAAAgggsJDAFTKxkJxpCCCAAAIIIHBBgEwoBAQQQAABBBCIIkAmovCZjAACCCCAAAJkQg0ggAACCCCAQBQBMhGFz2QEEEAAAQQQIBNqAAEEEEAAAQSiCJCJKHwmI4AAAggggACZUAMIIIAAAgggEEWATEThMxkBBBBAAAEEyIQaQAABBBBAAIEoAmQiCp\/JCCCAAAIIIEAm1AACCCCAAAIIRBEgE1H4TEYAAQQQQAABMqEGEEAAAQQQQCCKAJmIwmcyAggggAACCJAJNYAAAggggAACUQTIRBQ+kxFAAAEEEECATKgBBBBAAAEEEIgiQCai8JmMAAIIIIAAAmRCDSCAAAIIIIBAFAEyEYXPZAQQQAABBBAgE2oAAQQQQAABBKIIkIkofCYjgAACCCCAAJlQAwgggAACCCAQRYBMROEzGQEEEEAAAQTIhBpAAAEEEEAAgSgCZCIKn8kIIIAAAgggQCbUAAIIIIAAAghEESATUfhMRgABBBBAAAEyoQYQQAABBBBAIIoAmYjCZzICCCCAAAIIkAk1gAACCCCAAAJRBMhEFD6TEUAAAQQQQIBMqAEEEEAAAQQQiCJAJqLwmYwAAggggAACZEINIIAAAggggEAUATIRhc9kBBBAAAEEECATagABBBBAAAEEogiQiSh8JiOAAAIIIIAAmVADCCCAAAIIIBBFgExE4TMZAQQQQAABBMiEGkAAAQQQQACBKAJkIgqfyQgggAACCCBAJtQAAggggAACCEQRIBNR+ExGAAEEtiPwnve85+zmd+\/ePTvGAARiCZCJWILmI4AAAhkJzBGGU9uTiYzJsfQDAmRCMSCAAAIbEoiShTdfGb5z66XJ6D\/+5D9c\/HsysWFyO9qaTHSUbEdFAIFtCCwWhhOycO4kZOIcId9PSYBMpKRprQcEbt++Pdy5c2e4efPmcPXqVWQQaJrAYlkYhuE7t\/8tORsikRypBc8QIBNKJAsBMpEFq0U3JLBYGCK6C0uPSyaWkjNvKQEysZSceScJkAkFUhuBxbKQqbsQw49MxNAzdwkBMrGEmjlnCZCJs4gM2IBAS8JwDN\/rb\/rD8Km\/+ceLb3v4coMi63RLMtFp4nMfO6VMjL8A\/FDMnbE21u9BFs5likycI+T7OQiQiRxUrTmQCUWQg0CMLIzx5HjYMcc5Y9bcXXHoTMRQNDeUAJkIJWb8LAJLZOLULwqdiVnYmxgUIww9yMKpJOtKNPESqPIQZKLKtJUf9BKZOHYq1xzl5zskwhhZ6KW7EMJzfyyZWErOvFgCZCKWoPmTBMhE34URIwy9dxeWVs4oEuOXhy+XEjQvhgCZiKFn7lECo0zcuHHjke\/funVruHbtWhA5nYkgXKsMJgurYA7ahEwE4TI4MQEykRio5dITIBPpmc5ZkTDMoVTOGDJRTi56jIRM9Jj1ys5MJvIkjCzk4brFqkRiC+r23CdAJtRD8QTIRNoUzZUIzy6k5Z5zNTKRk6615xAgE3MoGbMpATKRDv\/L\/\/nK8Ld\/95fpFry\/EvFIjnT2gjuRGCd4+HI2NgMTEyATiYFaLj0BMpGO6SgT575yyMbUngTkXCbmfZ9MzONkVF4CZCIvX6snIEAmEkC8v8QcmViyGwFZQi3NHDKRhqNV4giQiTh+Zq9AgEykgZxLJJZGR0CWkns4j0jEM7RCGgJkIg1Hq2QkQCbSwC1NJpacioBcpkYmllSROTkIkIkcVK2ZlACZiMfZgkgspdCqgPzvm\/4wXNmD4uHLpRViXgoCZCIFRWtkJUAm4vH2LBNL6NUgIPtdifGMZGJJps1JRYBMpCJpnWwEyEQcWiIRx2\/u7LUFhEzMzYxxaxAgE2tQtkcUATIRhW8gE3H8cs7OISB3797NGbK1EZgkQCYURvEEyERcishEHL\/SZp8SECJRWrb6iYdM9JPrak9KJpanjkgsZ1fqzMMHL3dx\/sWf\/XGpIYurAwJkooMk135EMrE8g2RiObtSZ07JBJEoNVv9xEUm+sl1tSclE8tSRySWcSt91uGDl2O8ZKL0rLUfH5loP8fVn5BMLEshmVjGreRZrjhKzk7fsZGJvvNfxenJxLI0vfyfP5+YuP8xR8vWNWt9Am\/c33LsShxmUFdi\/XzY8VECZEJVFE+ATISnaFokjq1DMMIJ55+xE4jdTrvrDTKRn70dwgmQiXBmZqxMgEyEAw+TCZIRTjjPjEOB2N9FVyIPc6umIUAm0nC0SkYCZCIMbhqROLWnTkZYRk6PPiUQZCIlaWvlJEAmctK1dhICZCIMY36Z0MkIy8j06LkSMc52xZGCuDVyEiATOelaOwkBMhGGcTuZmIpTF2OfSohA6EqE1b3R2xIgE9vyt\/sMAmRiBqT7Q8oSiVNx9yMZSwViR09XYn79G7kdATKxHXs7zyRAJmaCGoahHplo+6okViAOuxLjP+\/rl7eDzn9NGLkOATKxDme7RBAgE\/Pg1S8SdXcyUgqEK455NW9UOQTIRDm5EMkRAmRiXmm0LRNldjJyCYQrjnk1b1Q5BMhEObkQCZmIqoE+ZWIKWd7nMXILhCuOqJeByRsRIBMbgbftfAI6E+dZEYnzjC4\/dTBn\/MMxawqErkRYbowugwCZKCMPojhBgEycLw8ycZ7R8RHTnYwtBEJXIiaP5m5JgExsSd\/eswiQidOYiMSsMpo16LJA5L0uORfQ1FtCvYvjHDXf34oAmdiKvH1nEyATZGJ2sSwYGNaBWEcwfLbEgkSasikBMrEpfpvPIUAmyMScOpk7Jkwe5q6aVjJ0JeZyN64UAmSilEyI4ygBMnG8OFxxzHvh5BGIOXuHS8ZOJMbVfVDVHMbGlECATJSQBTGcJEAmTsjEj3\/+6DfDf381WYHbCcQcnMeTNCUTnpWYw9SYLQmQiS3p23sWATIxjenlKZE4RbQDyShbIM6V+70EueI4x8n3SyRAJkrMipguESATiWTiWF1VLhl1C8TlpExfcVwZdCb8UCydAJkoPUPiG8hEZpmoUDJaEoh9\/NNXHH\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\/vUP\/vuRaP79r\/6ooAiHgUwUlQ7BFEiATBSYFCFdJkAm2q2IKZHYnbYkoXDF0W4NOlkaAmQiDUerZCRQk0y44ggrhBpkQlciLKdG90mATPSZ96pOTSaqStfsYE+JxLhIKZ0JXYnZKTWwYwJkouPk13L0WmRCVyK8okrvTOhKhOfUjD4JkIk+817VqclEVekKCpZMBOEyGIFiCZCJYlMjsB2BemTiZ\/dDviJ5AQRKfjeHK46ARBraNQEy0XX66zh8DTLxXz\/eicQppiSjjoq7F6UrjpqyJdatCZCJrTNg\/7ME2pGJqaMSjLMFsNEAXYmNwNu2SgJkosq09RV06TIxrysRkjOCEUIrx1hdiRxUrdkyATLRcnYbOVt\/MnEscSRjrZLWlViLtH1aIUAmWslkw+cgE6eSSzBylD6ZyEHVmi0TIBMtZ7eRs5UsE+mvOFIkjWDEUHTFEUPP3F4JkIleM1\/RuclEqmSRjDkkdSXmUDIGgcsEyISKKJ5AqTJRZlciNJ0EY5+YrkRo\/RiPwD0CZEIlFE+ATKydon4FQ1di7VqzXysEyEQrmWz4HGSilOS2LxlkopRaE0dtBMhEbRnrMN4SZaKNK44UxdSOYLjiSFEP1uiVAJnoNfMVnZtMVJSse7entQV8Ea+uRJVpE3QhBMhEIYkQxnECpcmErsSSai1bMHQlluTUHAQeEiATqqF4AmSi+BRFBFiGZOhKRKTQVAS8m0MN1ECgNJm48+OfVdrIryHb21yTkIlaakOcpRLQmSg1M+J6QKAkmRhF4thXGf+N3Wrh5KPriqPVmnGuNQmQiTVp22sRgVpkgmQsSm\/kpHjJ0JWITIHpCLjmUAM1EChFJk51JUI5xv8KDN2xp\/Hz6epK9FQXzpqTgM5ETrrWTkKgRZmYAjP\/V2ASrJ0tMk1XV6KzMnDcbATIRDa0Fk5FoBeZIBipKmb+Oq+\/6f8eGfyB638yfwEjEUDgggCZUAjFEyhBJlJecaQArosRT\/H4Fcefxi9uBQQ6I0AmOkt4jcclE\/OyRjDmcdqNmr7iIBJhFI1G4B4BMqESiiewtUyU1pUISRjBmKalKxFSRcYicJ4AmTjPyIiNCZCJtAkgGMf+DoeuRNpKs1pPBMhET9mu9KxkYp3E9SQZrjjWqSm79EOATPST62pPuqVM1HzFkSLhLQqGK44UlWENBC4TIBMqongCZKKsFNUuGLoSZdWTaNogQCbayGPTp9hKJnrvSoQWVQ2SoSsRmlXjEZhHgEzM42TUhgTIxIbwI7cuTTB0JSITajoCRwiQCaVRPAEyUXyKggLcUjDIRFCqDEZgNgEyMRuVgVsR2EImXHGsm+01BMMVx7o5tVtfBMhEX\/mu8rRkosq0JQk6pWToSiRJiUUQmCRAJhRG8QTWlgldibJLYolg6EqUnVPR1U+ATNSfw+ZPQCaaT3H0Ac8Jhq5ENGILIHCSAJlQIMUTIBPFp6jIAPcFg0wUmSJBNUSATDSUzFaPsqZMuOJor4oORWInGR+47m9xtJdtJ9qKAJnYirx9ZxMgE7NRGThBYKor8UEioVYQSEqATCTFabEcBNaSCV2JHNnbds1jD16SiW3zYvf2CJCJ9nLa3InIRHMpXe1AuhKrobZR5wTIROcFUMPxyUQNWSozRjJRZl5E1R4BMtFeTps70Roy4YqjubIZXHG0l1MnKpcAmSg3NyK7T4BMKIUlBHQlllAzB4FlBMjEMm5mrUggt0zoSqyYzJW20pVYCbRtELhPgEwoheIJkIniU1RcgLoSxaVEQI0TIBONJ7iF45GJFrK47hnIxLq87YYAmVADxRPIKROuOIpPf3CArjiCkZmAQDQBMhGN0AK5CZCJ3ITbWl9Xoq18Ok0dBMhEHXnqOspcMqEr0V5Z6Uq0l1MnqoMAmagjT11HSSa6Tn\/Q4XUlgnAZjEAyAmQiGUoL5SKQQyZ0JXJla9t1ycS2\/O3eLwEy0W\/uqzk5magmVZsG6opjU\/w275wAmei8AGo4PpmoIUvbx6grsX0ORNAvATLRb+6rOXlqmXDFUU3qZweqKzEblYEIZCFAJrJgtWhKAmQiJc0219KVaDOvTlUPATJRT666jTSlTOhKtFlGZKLNvDpVPQTIRD256jZSMtFt6mcd3BXHLEwGIZCVAJnIitfiKQiQiRQU211DV6Ld3DpZPQTIRD256jbSVDLhiqO9EtKVaC+nTlQnATJRZ966ippMdJXuoMPqSgThMhiBbATIRDa0Fk5FIIVM6EqkykZZ65CJsvIhmn4JkIl+c1\/NyclENalaNVBXHKvithkCJwmQCQVSPAEyUXyKNglQV2IT7DZFYJIAmVAYxROIlQlXHMWnODhAXYlgZCYgkJUAmciK1+IpCETLxI9+di+MKymisUYJBHQlSsiCGBB4SIBMqIbiCcTIxJ2dSBw7JcEoPv9TAZKJKtMm6IYJkImGk9vK0bLKxBQkglF06bjiKDo9guuUAJnoNPE1HXt1mSAYRZeHrkTR6RFcpwTIRKeJr+nYS2Xi7BVHLAQdjFiCwfN1JYKRmYDAKgTIxCqYbRJDoFiZ0MGISeuiuboSi7CZhEB2AmQiO2IbxBJYIhPZuxIhh9LBCKF1ciyZSIbSQggkJUAmkuK0WA4C1cuEDkaSsnDFkQSjRRDIQoBMZMFq0ZQEmpQJghFcIroSwchMQGA1AmRiNdQ2WkogVCaKuuJYeujdPFckFyR0JWILyXwE8hIgE3n5Wj0Bga5l4hi\/ziRDVyLBC8kSCGQkQCYywrV0GgIhMtFUVyIUX8OCQSZCi8F4BNYlQCbW5W23BQTIxAJoDV2TuOKIyL+pCKxEgEysBNo2ywmQieXsJmdW1sHQlUicf8shkIEAmcgA1ZJpCcyVia6vOGKRFyoYuhKxiTUfgXUIkIl1ONslggCZiIAXM7UAwdCViEmguQisR4BMrMfaTgsJzJEJXYmFcEOnrSgYuhKhyTEege0IkInt2Nt5JgEyMRPUVsMyCQaZ2Cqh9kUgnACZCGdmxsoEyMTKwFNsl0AwXHGkSIQ1EFiHAJlYh7NdIgickwlXHBFw15waIBi6Emsmxl4IxBMgE\/EMrZCZAJnIDHjL5Y8Ihq7ElkmxNwLhBMhEODMzViZwSiZ0JVZOxgrbXYjEhGR88PqfrrC7LRBAYAkBMrGEmjmrEiATq+JedbO\/f\/rpyf2+\/i\/\/9Mi\/\/+Cfk4lVk2MzBAIIkIkAWIZuQ4BMbMM9xa7HZOHc2ocyQSTOEfN9BLYlQCa25W\/3GQSOyYQrjhnwVhiyVBiGN18ZXvz21y9F+PTH\/\/Hin8nEComzBQIJCZCJhDAtlYcAmcjDde6qi2VhGIYXv\/Ovc7cZiMRsVAYiUBwBMlFcSgR0SGBKJnQl0tVJjCxMdReWRkYmlpIzD4HtCZCJ7XMggjMEyER8icQIQ0h3ISZSMhFDb97cc2+znreKUQg8SoBMqIriCZCJ8ymKkYWU3YXzkR4fMSUTHryMIfroXDKRlqfVHhIgE6qheAKHPwDv\/Oinw+QHERR\/krgAY4Rhre5CzAnJRAy983N3r6Pxfw+\/7t69e34BIxA4QYBMKI\/iCUzLxFTYAZ\/XXOCpW5eFc8hHmbhyZRi+9s\/3PmNCV+IcsbDv60qE8TI6jACZCONl9AYE9n8I3utKhHyVJRi9C8OxzOlKhNT0srFkYhk3s+YRIBPzOBm1IYE4mVi3g0EWlhUKmVjGLWTWEpl47bXXhqeeemp49tlnh2vXrj3Y7ti\/D4nH2LYIkIm28lnUaW7fvj3cuHHjIqbnn39+ePLJJxfFl14m4gSDMCxK48lJhzLhiiM9YzKRnqkVHxIgE6ohC4FXX311eOaZZ4YXXnjhYv3d\/3\/iiSeC99v9EAy\/4gje6mLCQ1kIvyKp4UHHZVTyziITefmOq5OJ\/Ix73oFM9Jz9jGcfuxJ37twZbt68OVy9enX48pe\/PDz++OOLuhOpZSKmszC+i4QwpC+cfZnQlUjPd4lIjFG45kifi1ZXJBOtZnbjc43yMH6Nd63j1+E\/h4Q3\/iD8zrf\/PWTKXnchaNrF4HBZCO9ghEfV7gxdify5jZWJV155ZTLIW7duXXqWIv9J7FAqATJRamYqj+uwEzF2Kn75y18+kIuQ403JRFx3YYkwhEQ8jiUYc4mRibmklo+LlQkPYC5n38tMMtFLplc+5xKZ2P8wnf0P0Zn6kJ23vO0dJ08U3l1YAxDBmKLsiiN\/7ZGJ\/Ix734FM9F4Bmc4fe80xJRCxoX7th\/8Ru0SG+QSDTGQoq4MlyUR+xr3vQCZ6r4BM5z+81kjxAOZ+qDlkYwrFNgLSl2DsZOIXP\/tRpmrse9mlIjFS8wBm37UTcnoyEULL2NkEcrw1dPbmRwbWLSBtCsZOJMaUkYnYCp+eTybycLXqZQJkQkVkI5DiQ6tifhCmOFjZAlK\/YLjiSFGlp9fY+jWU\/4R2KIEAmSghC2I4SqDGH4TbCkhdguGKI\/+Lv8bXUH4qdkhNgEykJmq9pAR6+UG4noD8MGl+YhcjE7EEz8\/v5TV0noQROQmQiZx0rY1ARgItCMgoE3\/4n18P+28Fzoisy6XJRJdpX\/3QZGJ15DZEYDsCpQkImchbC0QiL1+rPyRAJlQDAh0RWPLLJaeAvOVt7\/Qujoz1tyTfGcOxdMMEyETDyXU0BPYJrPWLJad8uA4Jq+m1ch4WldEtEiATLWbVmRCYIFDiL5bQmJaKSq8SEsrXCweBpQTIxFJy5iFQGYESf7GsFdMSCWlBQNbiW9lLQbgZCJCJDFAtiUCJBEr7xVJaPIc5WyIg4xolSUjpjEt8nYhpGQEysYybWQggEEmg1V90pUhIq3wjy870TATIRCawll1OYPyjYN\/4xjcuFrh169Zw7dq15YuZWSwBv+wupya1hOBbbOk3GRiZaDKt9R7q5ZdfHkaZ+OY3vzn84he\/ePD\/H3vssXoPJXIEMhKYIyElXb1kRGHpDQmQiQ3h2\/pRAqNIjF\/PPvvs8Prrrw\/PPffc8LGPfUx3QrEgcIbAqU7EoXCQC+WUmgCZSE3UeosJ7OTh+vXrw5NPPvlAJnb\/vHhhExHogIBrjQ6SXPARyUTByekttKlOxNipePzxxy\/kwhcCCEwTIBIqY2sCZGLrDNj\/AQEyoRgQWEYgpUy89tprw1NPPTW88sorw\/ve976L55c8s7QsLz3NIhM9Zbvws7rmKDxBwiuWQEqZ2H9uaf\/\/F3t4gRVBgEwUkQZB7AjsX2t4APN8XRwK2OGM8fsvvvji8KlPferBf136BXGea20jUsnErisxPgA9viX71VdfHb70pS8NX\/3qV3UnaiuKleMlEysDt91pAt4aGlYhp2RiZDl+Xsc73\/nO4fe\/\/\/3wjne84+JdMmQijHFPo0d5eOaZZ4YXXnhheOKJJy5kYv+fe2LhrGEEyEQYL6NXIOBDq+ZDPteZGH8ZfPKTnxy+8pWvPHh77RYycfv27eHGjRuXDjbKzbe+9a2LX1q+yiBw2IkYOxWf\/exnh89\/\/vPyVEaKio2CTBSbGoEhcJ7AoUzsfmmPnxz63ve+9+IXwWc+85nh+9\/\/\/vCJT3yxffkmAAADgElEQVTi4hfCVjJx586d4ebNm8PVq1cvDjbG+r3vfc8DfufTvNoIMrEa6uY2IhPNpdSBeiKwLxPvfve7Z31iaCkyoYVeXqW65igvJ7VERCZqyZQ4EZggsJOJ3\/72t8Pvfve7Wf+VX4pMjJ2Jw26FJG9L4PBawwOY2+ajpt3JRE3ZEisCBwR2MvGTn\/xkePvb3z589KMfPfsBX1vJxOEzEz7DoMxy9tbQMvNSelRkovQMiQ+BEwT2rzne\/\/73z3ryfiuZOOxCjO82+dznPuchzMIq3IdWFZaQSsIhE5UkSpgITBGYegDz3NVBKTJx7p0oMo4AAvUQIBP15EqkCDxC4PAX8u6\/Kk9dd+y\/9Xa3YO63aU49H9G7TJx7AHXM5UsvvTQ8\/fTTF++AOfxAqZCXw363YX\/epz\/96YvPHvGFQCwBMhFL0HwEEDhLYEomer\/mOCUTO15vfetbh1\/\/+tfDhz\/84eFDH\/rQxd\/M2H065VnoewOmRGSOeIbsYWzfBMhE3\/l3egRWITD1oVXjxuPnYYwf29zj17nOxKFsze1MjPO++93vXvpMj2Nzt7jy6jHXPZyZTPSQZWdEAIHiCOzLxLve9a7hueeeG371q19dvL33N7\/5zcXfxPjCF75w8bdVvvjFL17EP6czMVcm5spJceAEVCQBMlFkWgSFAAKtE9iXiR\/84AcXxz31\/MLcX\/6nZGL8s+L7X88\/\/\/zZtxK3ngfnS0OATKThaBUEEEAgiMBOJsZJ41XPuQchT8nEsQcsx7V3H61+2NXYPQC7+wNwQcEbjMABATKhJBBAAIENCOz+CNv4YWPj1+4vdR4LJUVn4vDhzf2\/0vvYY49tQMGWrRAgE61k0jkQQKAqAvvXHD\/96U\/PfrQ4magqvd0FSya6S7kDI4BACQSmHsC8fv360WcYUsuEa44SqqCdGMhEO7l0EgQQqIjA4VtDz33uxrHnIj7ykY9cehvoFIKYuRUhFeqGBMjEhvBtjQACCCCAQAsEyEQLWXQGBBBAAAEENiRAJjaEb2sEEEAAAQRaIEAmWsiiMyCAAAIIILAhATKxIXxbI4AAAggg0AIBMtFCFp0BAQQQQACBDQmQiQ3h2xoBBBBAAIEWCJCJFrLoDAgggAACCGxIgExsCN\/WCCCAAAIItECATLSQRWdAAAEEEEBgQwJkYkP4tkYAAQQQQKAFAv8PHKKQQAvPKZQAAAAASUVORK5CYII=","height":320,"width":531}}
%---
%[output:4c7a4886]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAA0gAAAH5CAYAAAC77h4iAAAAAXNSR0IArs4c6QAAIABJREFUeF7t3XusblddL\/yxdm80SLmosVja0GVaAxj\/qUCBIvGgxASJlqStNmCLHNpubeG0BtuaRoWigCA9pfWUloO9HN\/mpRsSsBrjrYmxtf3nnOofb4gQVw0K+HqBvEWtGwr7zXz2fnb3WvtZa8w5n3kZl8\/6R+kec8zf+PzG3nt995jPXBuHDh06FHwRIECAAAECBAgQIECAQNgQkOwCAgQIECBAgAABAgQIHBYQkOwEAgQIECBAgAABAgQIHBEQkGwFAgQIECBAgAABAgQICEj2AAECBAgQIECAAAECBLYLOEGyIwgQIECAAAECBAgQIOAEyR4gQIAAAQIECBAgQICAEyR7gAABAgQIECBAgAABAisFPGJnYxAgQIAAAQIECBAgQOCIgIBkKxAgQIAAAQIECBAgQEBAsgcIECBAgAABAgQIECCwXcAJkh1BgAABAgQIECBAgAABJ0j2AAECBAgQIECAAAECBJwg2QMECBAgQIAAAQIECBBYKeAROxuDAAECBAgQIECAAAECRwQEJFuBAAECBAgQIECAAAECApI9QIAAAQIECBAgQIAAge0CTpDsCAIECBAgQIAAAQIECDhBsgcIECBAgAABAgQIECDgBMkeIECAAAECBAgQIECAwEoBj9jZGAQIECBAgAABAgQIEDgiICDZCgQIECBAgAABAgQIEBCQ7AECBAgQIECAAAECBAhsF3CCZEcQIECAAAECBAgQIEDACZI9QIAAAQIECBAgQIAAASdI9gABAgQIECBAgAABAgRWCnjEzsYgQIAAAQIECBAgQIDAEQEByVYgQIAAAQIECBAgQICAgGQPECBAgAABAgQIECBAYLuAEyQ7ggABAgQIECBAgAABAk6Q7AECBAgQIECAAAECBAg4QbIHCBAgQIAAAQIECBAgsFLAI3Y2BgECBAgQIECAAAECBI4ICEi2AgECBAgQIECAAAECBAQke4AAAQIECBAgQIAAAQLbBZwg2REECBAgQIAAAQIECBBwgmQPECBAgAABAgQIECBAwAmSPUCAAAECBAgQIECAAIGVAh6xszEIECBAgAABAgQIECBwREBAshUIECBAgAABAgQIECAgINkDBAgQIECAAAECBAgQ2C7gBMmOIECAAAECBAgQIECAgBMke4AAAQIECBAgQIAAAQJOkOwBAgQIECBAgAABAgQIrBTwiJ2NQYAAAQIECBAgQIAAgSMCApKtQIAAAQIECBAgQIAAAQHJHiBAgAABAgQIECBAgMB2ASdIdgQBAgQIECBAgAABAgScINkDBAgQIECAAAECBAgQcIJkDxAgQIAAAQIECBAgQGClgEfsbAwCBAgQIECAAAECBAgcERCQbAUCBAgQIECAAAECBAgISPYAAQIECBAgQIAAAQIEtgs4QbIjCBAgQIAAAQIECBAg4ATJHiBAgAABAgQIECBAgIATJHuAAAECBAgQIECAAAECKwU8YmdjECBAgAABAgQIECBA4IiAgGQrECBAgAABAgQIECBAQECyBwgQIECAAAECBAgQILBdwAmSHUGAAAECBAgQIECAAAEnSPYAAQIECBAgQIAAAQIEnCDZAwQIECBAgAABAgQIEFgp4BE7G4MAAQIECBAgQIAAAQJHBAQkW4EAAQIECBAgQIAAAQICkj1AgAABAgQIECBAgACB7QJOkOwIAgQIECBAgAABAgQIOEGyBwgQIECAAAECBAgQIOAEyR4gQIAAAQIECBAgQIDASgGP2NkYBAgQIECAAAECBAgQOCIgINkKBAgQIECAAAECBAgQEJDsAQIECBAgQIBAf4HNzc3FxVtbW\/0ncSUBAskJOEFKriUKIkCAAAECBFIQWAagNrUISW2UjCGQh4CAlEefVEmAAAECBAiMINAlBO11ewFphOaYksBMAgLSTPBuS4AAAQIECIwvMFQAairdOHlfCCfsC\/tOO3lR+Lf+3\/84ugABafxeugOBqQQEpKmk3YcAAQIECBAYRWCwEHTCRtg4YWNbCLr3ox\/dtea3XPJfBaRROmpSAvMKCEjz+rs7AQIECBAgEBEYLACtOAXaKwDtVdZl73ynEyQ7l0ChAgJSoY21LAIECBAgkJPAYCFoeQp08glh37NPCn0DUMzurW\/fHw792zcXwzxeF9Py6wTyEhCQ8uqXagkQIECAQJYCgwegYz4LNFYI2gv6rW+9Ihz6xrcFpCx3o6IJ7C0gINkhBAoR+OQnPxluvPHGcP\/994fzzz+\/kFVZBgECOQmMFYLmCEAx97dc+o4QvnVIQIpB+XUCGQoISBk2TckEVgkISPYFAQJjC4wVgJq6UwxBe3l6QcPYu838BOYTEJDms3dnAoMKCEiDcpqMQJUCgwWgRm\/HG+FyC0B7bYCn9j0d3nHRVUeH+AxSlb9dLLpgAQGp4OZaWl0CAlJd\/bZaAn0FBgtBxwSg5tXYGyO+EKHvWse6zunRWLLmJZCGgICURh9UQWBtAQFpbUITEChCYLAAVPgpUN9mOz3qK+c6AvkICEj59EqlBPYUmCIgNd94eZTERiQwv8BgIajiU6C+XRSQ+sq5jkA+AgJSPr1SKQEByR4gUInAYAHIKdDgO0ZAGpzUhASSExCQkmuJggj0E3CC1M\/NVQTmEhgyBG2cvC+EE\/aF5rNA933ijrmWVPx9m3DUfHlBQ\/GttsDKBQSkyjeA5ZcjsG5AWvXN2s7H6TxiV85+sZLxBYYMQCW\/EW78Tgx3B6dHw1maiUDKAgJSyt1RG4EOAusGpFW3ahOaOpRoKIHiBIYMQU6B0t4eTo\/S7o\/qCAwpICANqWkuAjMKjBGQlsvZumhj28o2Dxz+6fG+CJQuMGQAcgqU924RkPLun+oJdBEQkLpoGUsgYQEBKeHmKC1ZgUEDUAjBKVCyrV67MAFpbUITEMhGQEDKplUKJbC3gIBkhxBYLTBoCDrmtdj7Tjs53PvRj2KvQGAZjpqlekFDBQ23xOoFBKTqtwCAUgSWAenNb35zOOOMM1Yu6yd\/8idDn28WPWJXyi4pcx199vSeEk0IOvkEb4Qrc7v0WpWA1IvNRQSyFRCQsm2dwglsF1gGpL1c7r\/\/\/nD++ed3phOQOpO5YGCBQUOQU6CBu1P2dMJR2f21OgKrBAQk+4IAgaiAgBQlMmBNgUEDUFOLU6A1O+LypYCAZC8QqE9AQKqv51ZMoLOAgNSZzAUrBAYNQcecAv2vez7Gm8BoAgLSaLQmJpCsgICUbGsURiAdAQEpnV6kXMmgAcgpUMqtrqa2Y8NRs2gvaKim9RZauYCAVPkGsHwCbQQEpDZKdY0ZJAw5Bapr02S4WgEpw6YpmcAAAgLSAIimIFC6gIBUeof7rW+QkBRC+N1P\/s9+BbiKwIgCwtGIuKYmkLiAgJR4g5RHIAUBASmFLqRVw2OP\/HW49K0XzlaUUDUbfTU3FpCqabWFEjhOQECyKQgQiAoISFGi6gY0AWnV15yhKdYEoSom5NePFRCQ7AcC9QoISPX23soJtBYQkFpTVTFwt3DUd\/FCVV85140lsDMcNffxgoaxtM1LID0BASm9nqiIQHICAlJyLZm1oKEDUp\/FCFV91FzTVkBAaitlHIEyBQSkMvtqVQQGFRCQBuXMfrIUAlIfRKGqj1p91\/zHvqfDxo5lH3t61PzS1tZWfTBWTKAiAQGpomZbKoG+AgJSX7nyrss1HPXthFDVVy7f65we5ds7lRMYSkBAGkrSPAQKFhCQCm5ux6XVFpA68iyGC1V91NK5RkBKpxcqITCXgIA0l7z7EshQoPm5Nx4tybBxA5UsHA0EuWIaoWo82y4zr3q8rrneCxq6KBpLIH8BASn\/HloBgckEBKTJqJO8kYCUVluEquH7ser0SEAa3tmMBFIXEJBS75D6CCQkICAl1IwZShGQZkAf+JZC1e6gu50eCUgDb0LTEchAQEDKoElKJJCKgICUSiemr0M4mt48lTvWEqo8XpfKjlMHgfkFBKT5e6ACAtkICEjZtGrwQgWkwUmLnjDHUOXxuqK3pMUR6CQgIHXiMphA3QICUp39F47q7PvUq045VC0tvKRm6l3hfgTmERCQ5nF3VwJZCghIWbZt7aIFpLUJTTCSwNShSkAaqZGmJZCYgICUWEOUQyBlAQEp5e6MV5uANJ6tmacXWCdUCUjT98sdCcwhICDNoe6eBDIVEJAybdwaZQtHa+C5NAuBvd5et1zAj7zqvCzWokgCBIYREJCGcTQLgSoEBKQq2rxtkQJSfT2vbcWxgCQc1bYjrJdACAKSXUCAQGsBAak1VREDhaMi2mgRewjEwlFzqYBkCxGoT0BAqq\/nVkygt4CA1JsuywsFpCzbpugOArGAJBx1wDSUQEECAlJBzbQUAmMLCEhjC6c1v4CUVj9UM6xAE46ar409phWQhjU3G4FcBASkXDqlTgIJCAhICTRhohKEo4mg3WY2AQFpNno3JpC8gICUfIsUSCAdAQEpnV6MXYmANLaw+ecW8Hjd3B1wfwLpCghI6fZGZQSSEdi6aPtDKJsHDiVTm0KGF3jskb\/aY9K9HkgavhYzEhhSYPkn11MerxuS1VwEihMQkIprqQURGF5AQBreNOUZ9w5Iu1UuOKXc05prW\/XPObGA5LNHNe8YayfgNd\/2AAECLQQEpBZIBQ3pF5BWAQhNBW2LrJay1xl3LBw1CxWQsmq3YgkMLuAEaXBSExIoT0BAKq+nu61ouHC0l5ngVM+Omm6lbR\/8FZCm64k7EchVQEDKtXPqJjChgIA0IfbMt5omIO22SMFp5vZnefu2wWi5uFhAcnqU5TZQNIFBBQSkQTlNRqBMAQGpzL7uXNW84ciJUx27bJhVdg1FbcNRM05AGqZHZiGQs4CAlHP31E5gIgEBaSLomW+TbkBaBeO0aebtMvnt+4aiYwt1ejR529yQQJYCAlKWbVM0gWkFBKRpvee6W14BaTclwWmu\/TPGfYcIRTtPj5r\/vdsucXo0RhfNSSA\/AQEpv56pmMDkAgLS5OST37CMcLQXm+A0+abqecMhQ1GX06NmrIDUs2kuI1CYgIBUWEMth8AYAgLSGKppzVl+QHLilNaO217NWKGoS0ASjlLeIWojMK2AgDStt7sRyFJAQMqyba2LrjccOXFqvUlGGDhFKFqWvfzsUfO\/PV43QjNNSaAwAQGpsIZaDoExBASkMVTTmVNAatsLj+m1ldpt3JShyOnRut1yPYF6BQSkentv5QRaCwhIramyHCggrds2wWkvwblCkdOjdfe16wnUKyAg1dt7KyfQWkBAak2V3UDhaMyW1Ruc5g5Fq06Pmv\/m8box97u5CZQjICCV00srITCagIA0Gu3sEwtIc7SgzOCUUijqEpC8nGGO3wPuSSBtAQEp7f6ojkASAgJSEm0YvAjhaHDSNSbMMzSlGoqWjfByhjW2pEsJVCwgIFXcfEsn0FZAQGorldc4ASmHfqUXnFIPRU6PctjXaiSQtoCAlHZ\/VEcgKYHNzc2wtbWVVE2K6S8gIPW3m\/\/KaYNTTqFo1elR899WiXm8bv6drAICKQoISCl2RU0EEhUQkBJtTI+yhKMeaFlcMlxwyjEUdTk9asYKSFlsakUSmFxAQJqc3A0J5CsgIOXbu52VC0jl9LLdStoFp9xDUZeAJBy12zlGEahRQECqsevWTKCngIDUEy6xy4SjxBoyWzmHQ1NJoWhJeezLGZr\/5vG62TaZGxPIUkBAyrJtiiYwj4CANI\/70HcVkIYWzW++vUNRu9OmlFcde3ud06OUu6c2AvMLCEjz90AFBLIREJCyadWehQpIZfSx6yrWPynKIzg5Peq6M4wnQGCngIBkTxAg0FpAQGpNlexA4SjZ1oxS2PqhqE1ZaQUnAalNz4whQGAvAQHJ\/iBAoLWAgNSaKtmBAlKyrRmssGlCUazc+UKTx+tivfHrBAjEBASkmJBfJ0DgqICAlPdmEI7y7t9e1acRitr4jhucnB616YExBAjEBASkmJBfJ0BAQCpkDzz28F8dXsm436MWopX+MvIJRW0sh9mUsYDk5QxtemEMAQICkj1AgEBrASdIramSHHg0IO1W3TDfoya59hKKKisQtelItw0ZC0fNHQWkNu7GECAgINkDBAi0FhCQWlMlNzAajvaquNv3qcmtPeeC6gtFbbq1ekMKSG3sjCFAoI2AgNRGyRgCBBYCAlK+G2GtgLRq2ULTaJtBKOpOezgcbd+UO7eo06Purq4gUKuAgFRr562bQA8BAakHWgKXDB6OnDYN3lWhaD3SvU+PDkclAWk9Y1cTqElAQKqp29ZKYE0BAWlNwJkunzQg7bZGJ07HyQhFw\/2GiD1e9yOv+qHhbmYmAgSKFxCQim+xBRJYX2Drou3f3W4e8K3d+qrTzZBEQBKcFgJ+5wy\/73eGo+YOxz9eJyANL29GAuUKCEjl9tbKCAwmICANRjn5REmHowpCk0A0\/pYXkMY3dgcCtQkISLV13HoJ9BAQkHqgJXJJlgEp8+AkFE23+YWj6azdiUBNAgJSTd22VgI9BQSknnAzX1ZUONrLMoHPNwlF82x2AWked3clULqAgFR6h62PwAACAtIAiDNMUU1AWmU7QWgSimbY1DtuGQtIXs4wf49UQCBHAQEpx66pmcDEAgLSxOAD3a7qgLSb4RrBSSAaaGMONE0sHDW3EZAGwjYNgcoEBKTKGm65BPoICEh91Oa9Rjjq6L9LcBKKOjpOOFxAmhDbrQhUJiAgVdZwyyXQR0BA6qM27zUCUn\/\/o6FojdOm\/nd3ZRuBVeGoue7Yljk9aiNpDAECqwQEJPuCAIGogIAUJUpqgHDUrR2dT4kEp27AI4x2ejQCqikJEDgqICDZDAQIRAUEpChRUgMEpHg7Ooei+JTH\/3TSNtcY00sgFpCcHvVidREBAkcEBCRbgQCBqICAFCVKaoCAtLodo4SiWOedNsWEOv+6x+s6k7mAAIGOAgJSRzDDCdQoICDl03Xh6JlezRKI2m4Vwamt1HHjYqdHzQVOkHrzupAAgebzjIcOHUr67xBdIkBgfgEBaf4etK2g9oCU\/V9ogtOeW93pUds\/CYwjQGAdAQFpHT3XEqhEQEDKo9G1hqPsQ1FsewlNR4UEpNhm8esECAwhICANoWgOAoULCEh5NLiWgFR8IGq73SoMTrHH6zxa13bzGEeAwF4CApL9QYBAVEBAihIlMaDkgCQUddhihQYnp0cd9oChBAisJSAgrcXnYgJ1CAhI6fe5tHAkEA285woITQLSwHvCdAQI7CogINkcBAi0Ftjc3AxbW1utxxs4nUAJAUkomm6\/HL1TJsFpt3DUrGO5BI\/XzbB\/3JJAoQICUqGNtSwCYwgISGOorj9nruFIIFq\/96PNkFhwcno0WqdNTIDACgEBybYgQKC1gIDUmmrSgTkFJKFo0q0x7M1mDE2xgOT0aNhWm41A7QICUu07wPoJdBAQkDpgTTg05YAkEE24Eea61cjByeN1czXWfQnUKyAg1dt7KyfQWUBA6kw2+gUphiOhaPS253GDgYJT7PSowXCClMeWUCWBXAQEpFw6pU4CCQgISAk0YUcJKQQkgSi9fZFsRR1Dk9OjZDupMAJFCwhIRbfX4ggMKyAgDeu57mxzhiOhaN3uuX6bwC7BSUCyTwgQmENAQJpD3T0JZCogIKXVuCkDkkCUVu+rqGYjhNjjdR6tq2InWCSByQUEpMnJ3ZBAvgICUlq9GzsgCUVp9bu2anY9Pdrws49q2wvWS2BqAQFpanH3I5CxgICUTvPGCEcCUTr9Vcnup0eNzdEfDvvqH0JFgACBwQUEpMFJTUigXAEBKZ3eDhGQBKJ0+qmS7QKtPnskHNk2BAiMJCAgjQRrWgIlCghIaXR1nXAkFKXRQ1XsLSAg2SEECMwpICDNqe\/eBDITEJDSaFiXgCQQpdEzVXQTiAWkH3F61A3UaAIEOgkISJ24DCZQt4CAlEb\/9wpIAlEaPVJFf4FYOGpmFpD6+7qSAIG4gIAUNzKCAIEjAgLS\/FthVTgSiubviwqGExCQhrM0EwEC\/QQEpH5uriJQlcDWRdt\/iuPmAd+Sz7UBmoBEfy599x1bYK9w1Ny7+ZPI6dHYXTA\/AQICkj1AgEBUQECKEk0y4NGH\/2qS+7gJgbkEBKS55N2XAIFjBQQk+4EAgaiAgBQlmmSAgDQJs5vMKBB7vM7p0YzNcWsCFQkISBU121IJ9BUQkPrKDXudgDSsp9nSEnB6lFY\/VEOgZgEBqebuWzuBlgICUkuoEYcJRyPimjoJAQEpiTYoggCB5vOOhw4d8nlfW4EAgT0FBKT5N4iANH8PVDCegHA0nq2ZCRDoLiAgdTdzBYHqBASkeVsuHM3r7+7jCwhI4xu7AwEC7QUEpPZWRhKoVkBAmrf1AtK8\/u4+vkAsIP2XV\/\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\/I\/XDbGBhKYhFEudQ0AqtbPWRYBAHwEBqY+aawhUKiAgldZ4oam0jvZdTywgebyur6zrCBDIUUBAyrFraiYwk0CNAamM06OuG0Zw6iqW8\/hYOGrWJiDl3GG1EyDQVUBA6ipmPIGKBQSkipvvZzYV2\/xYQBKOim29hREgsIuAgGRrECDQWkBAak1VyUAnTbk3OhaOnB7l3mH1EyDQR0BA6qPmGgKVCtQWkOp8vG6IzS04DaE4xRwC0hTK7kGAQG4CAlJuHVMvgRkFBKQZ8bO\/tdCUYgtjAcnjdSl2TU0ECIwtICCNLWx+AgUJ1BSQnB5NsXGFpimUd7tHLBw11wlIc3bIvQkQmEtAQJpL3n0JZCggIGXYtOxKFpqmalksIAlHU3XCfQgQSE1AQEqtI+ohkLCAgJRwc4ovTXAassWxcOT0aEhtcxEgkJuAgJRbx9RLYAaBrYu2f3O6eeDQDFVMd0uP101nvd6dhKa+fgJSXznXESBQg4CAVEOXrZHAmgIC0pqALp9QQGhqgx0LSB6va6NoDAECpQoISKV21roIDChQU0ByejTgxklqKsFp2Y5YOGrGCUhJbV7FECAwsYCANDG42xHIUUBAyrFrao4L1BmaYgFJOIrvHCMIEChbQEAqu79WR2AQAQFpEEaTZCFQdmiKhSOnR1lsUkUSIDCygIA0MrDpCZQgUEtA8nhdCbt1rDWUEZwEpLH2h3kJEChJQEAqqZvWQmAkgVoC0l8+\/PhCsIxvhUfaDKY9RiC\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\/kxWndDUijoWkDxe14rRIAIECMwmICDNRu\/GBPIRGCogOT3Kp+etKxWatlHFwlEzWEBqvbsMJECAwCwCAtIs7G5KIC8BASmvfs1ebcWhKRaQhKPZd6cCCBAgEBUQkKJEBhAgICDZA2sLVBCaYuHI6dHau8gEBAgQmERAQJqE2U0I5C0wREDyeF3ee2C06gsKTgLSaLvExAQIEJhUQECalNvNCOQpICDl2bdsq840NMUCksfrst2RCidAoDIBAamyhlsugT4C6wYkp0d91F2zTSDx0BQLR81aBCR7mgABAnkICEh59EmVBGYVEJBm5Xfz3QQSCk2xgCQc2cYECBDIR0BAyqdXKiUwm4CANBu9G3cVmCE0xcKR06OuTTSeAAEC8woISPP6uzuBLATWCUger8uixWUXOXJoEpDK3j5WR4BAfQICUn09t2ICvQU2NzfD1tZWp+sFpE5cBk8lMGBoigUkj9dN1VT3IUCAwDACAtIwjmYhUIVA14AkHFWxLcpZZI\/QFAtHDY6AVM4WsRICBOoQEJDq6LNVEhhEQEAahNEkOQlEQlMsIAlHOTVbrQQIEDgsICDZCQQItBYQkFpTGViywJHQFAtHTo9K3gTWRoBAyQICUsndtTYCAwt0CUgerxsY33TJCWwLSLucNDlBSq5tCiJAgEBUQECKEhlAgMBSQECyF2oRuPa668K\/f+tb4dshhKcPHVq57I2NEP7HbR\/ZleT1r3l5LVzWSYAAgaIEBKSi2mkxBMYVaBuQnB6N2wezDyNw1X\/7b+Hbhw7tGYL2upOANEwfzEKAAIHUBASk1DqiHgIJCwhICTdHaccJtDkFas12wkbYOOmEsLFvI3z7P765uOyEfSHc\/tHVJ0hOj1rLGkiAAIHkBASk5FqiIALpCghI6fam1srWPQU66tYEoH0bi9RzwnNOWvznj9xyy3Gs1117bXj6n59a\/Pc7bvd4Xa37zroJEChbQEAqu79WR2BQgTYByeN1g5JXP9mxp0DLx+H6omyctC8agGJzv+u\/Xh0O\/efTAlIMyq8TIEAgYwEBKePmKZ3A1AIC0tTiddzvine9a7HQvV6I0Eqi5SlQq7l2GfSut\/18OPTNb4e9Pn\/k8bp1hF1LgACB+QUEpPl7oAIC2QjEApLTo2xaOWmhUz8GN+bi3vmWqxbTC0hjKpubAAEC8woISPP6uzuBrAQEpKzaNWmxzSlQcwLUfO32WuxWBe04BVr1OaBW84w0aBmQmo8r\/faKV3w7PRoJ3rQECBCYUEBAmhDbrQjkLiAg5d7B\/vXvP\/JK7G8NGICalyLse\/aJK1+G0L\/S8a5cPl7X3OFZJ4Vwyy3Hv6RBQBrPP8eZY39m5rgmNROoQUBAqqHL1khgIIG9\/rL3eN1AyDNN07wM4T++9a3QBKDmq+RToL7E77xsfwjfOvxDY3d7g52A1Fe3zOsEpDL7alXlCwhI5ffYCgmsLbB10ca2OTYPHP4m8dgvAWlt5tEnGOwUqPkMzpE3wuV2CrQO8vLxut0CknC0jm551wpH5fXUiuoREJDq6bWVEugtEAtIf\/kX\/6f5lrn3\/C4cRsAp0DCOu80Se0GDgDSuf26zNwFp59fW1lZuy1AvgSoFBKQq227RBLoJtAtIq+YUmrpJx0c7BYobjTVirxc0CEdjqec776oTJKEp336qvC4BAamuflstgV4C\/QOS0NQV\/NhToHV\/MGpI\/I1wXW3mHr8MSCeeEMJtt25\/QYOANHd30ru\/R+zS64mKCLQVEJDaShlHoGKBvQLS4cfr1v2q66TpyiM\/GHXtN8JV+lmgdXdbn+t9\/qiPWt3XCEh199\/q8xYQkPLun+oJTCIwfkAq66RpyMfgnAJNssWjN9krIDk9ivJVOUBAqrLtFl2IgIBUSCMtg8CYArsFpGFOj7pWnsZpU3MKNMgrsXecAv33u27rCmL8BAJ7vaBBQJqgAZndYqhw9Nhjj4VLL700vP\/97w+XXHLJSoWvfvWr4e1vf3s466yzwgc+8IFw6qmnZqalXALpCQhI6fVERQSSE0grIE1z2uQUKLltOGtBu72gQTiatS3J3lxASrY1CiPQSkBAasVkEIE8BA4ePBgefPDBcMcdd4QnnnginH322WH\/\/v3hTW96UzjllFN6LyL9gNQ9NA36Suzm9s0LEU46ITQ\/F8gpUO+tluyFy4B0wr4Qbv\/oMy9oEJCSbdmshQlIs\/K7OYG1BQSktQlNQCANgaeffjrcdttt4WMf+1h429veFl7xileERx99NNx7772LkHTNNdeEE088sVexqwLSPI\/XdSv\/+FOgNR7P80a4bvgFjfb5o4KaOdFSBKSJoN2GwEgCAtJIsKYlMLXAww8\/vAhCN910U7j44ovDxsZGOHToUHjggQfC+973vnDPPfeE8847r1dZqQakYU6BjglNToF67Y\/SL9otIDk9Kr3z\/dcnIPW3cyWBFAQEpBS6oAYCawo0p0cf\/OAHwyOPPBI+8YlPhBe+8IVHZ\/zKV76y+ADva17zmnD99df3OkXaGZD+8Z3\/e82K218+z2eB1jhpar80IzMR2O0FDQJSJg2cuMyhwlFTtpc0TNw8tyNwREBAshUIFCDw5JNPhquvvjo897nPXbzF6NnPfvbRVT311FPhhhtuCF\/72tfC7bffHk477bTOKx4zIA36g1GblY12CiQ0dd44hVywKiAJR4U0d4RljBGQ2pTZfNbUW+zaSBlDIC4gIMWNjCCQvMDylOiCCy4IN9544+LxuuVX85hd84rYhx56KNx9993hzDPP7LyedQPSkD8YNa2fCyQ0dd5MGV6w6g12AlKGjZyo5DEC0utf\/\/rw0pe+dOUKmn8E++xnPxvOP\/98AWmiHrtN+QICUvk9tsIKBL7whS8sXszQ\/Ati8xjdzq\/m8bvm7XZNQDrnnHM6i8QC0qCPwY16CtR56T0uEJp6oCV7ybGfP3rWSSHccsvhN9gJSMm2bPbCxghIfg7S7G1VQGUCAlJlDbfcMgWmDkhv+H9+MOw75Tn9MY95I9yt\/\/P2\/vNkc6XQlE2rdhS66gUNwlGu3ZymbgFpGmd3ITCmgIA0pq65CUwkMERAav5S3+3rT897Ytsv\/ej\/PnvPlW3sO+GZX993Ylj8730nhNsP\/F8TieRwG6Ephy4JSDl0Ka0aBaS0+qEaAn0EBKQ+aq4hkJhAm88gNa8B3\/mGu67L2CtEdZ1r53ihqhERmtbdR0Nfv\/MFDU6PhhYua74hw1Ej4y12Ze0Pq8lHQEDKp1cqJbCrwPItds9\/\/vOP+5DuEG+xW9742L\/8xwxLbVtdR6gSmtruhzHG7XxBg4A0hnI5cwpI5fTSSuoWEJDq7r\/VFyIw9s9BapiG+ItfqBpqwwlNQ0nG5lkGpBNPCOG2Wz\/i5QwxsMp\/fYg\/J48ldIJU+Yay\/NkEBKTZ6N2YwLACzSN0+\/fvDzfddFO4+OKLF6\/6bl7xfd9994UPf\/jD4Z577gnnnXde75sO\/Rd\/20KEqrZSQlNbqbbjdn7+yOlRW7l6xw3956SAVO9esvJ5BQSkef3dncBgAs0p0m233RbuuOOOcNlll4VXvepV4dFHHw333nvvIjhdc8014cQTT+x9v6H\/4u9dSIsLhaolktDUYrvsOkRAWkevzmtz+nOyzg5ZNYF2AgJSOyejCGQhcPDgwXDgwIHFzzt64oknwtlnn70IR83PRzrllFPWWkPpf\/GnGKqahm2cePLAb\/8Tmtr+Rjj2BQ1\/83\/+ou1lxlUqUPqfkZW21bIrFRCQKm28ZRPoIuAv\/tVaKYSqRYja+Vr1zqFKaFrV4WNPkD7\/uIDU5c+MGsf6c7LGrltzqQICUqmdtS4CAwr4i384zGRDVfNzqj79fx+zUKFJQBpu39cwkz8na+iyNdYiICDV0mnrJLCGgL\/418Ab4NK0Q9UnB1hhelMIR+n1JPWK\/DmZeofUR6C9gIDU3spIAgQIZCMgVK3XKgFpPb8arxaQauy6NZcqICCV2lnrIkCAQEcBoeoZsGVAevr\/+1LY2trqKGl4jQICUo1dt+ZSBQSkUjtrXQQIEBhRYPnNYKmhSkAacfMUOLVwVGBTLalqAQGp6vZbPAECBPoJrPMNYQ6hSkDqty9qvWqd3w+1mlk3gZQFBKSUu6M2AgQIJCow9TeEc4Yqj9glugkTKmvq3w8JLV0pBIoUEJCKbKtFESBAYDyBXL4ZnCtUCVTj7b1UZ87l90SqfuoikJqAgJRaR9RDgACBxAVK\/mZwZ6jqE3b6BLM+90l8m1RVXsm\/J6pqpMUSOCIgINkKBAgQINBJoIZvBqdeo1DVaQsmNXjqvZLU4hVDoFABAanQxloWAQIExhKo4RvCHNYoVI21w7vNm8Ne6bYiowkQEJDsAQIEVgp88YtfDB\/60IfCH\/\/xHy9+\/Q1veEN497vfHc466yxilQuU\/g1hyesTqob\/zVvyfhley4wE8hAQkPLokyoJTCrw+c9\/Puzfvz+cdtpp4bLLLlvc+6677goHDx4Md9xxRzj33HMnrcfNCEwp4Bve7dpC1d67z36Z8nenexGYRkBAmsbZXQhkI\/DUU0+FG264IXz5y18Ot912Wzj99NMXtf\/jP\/5juOaaa8LZZ58dbr755nDKKadksyaFEugi4BveLlqrx9YUquyX9feLGQikJiAgpdYR9RCYWeBzn\/tcuPzyy8OVV14Zfu7nfm5bNb\/zO78T7rzzznDPPfeEl7zkJTNX6vYExhHwDe84rrFZcw1V9kuss36dQH4CAlJ+PVMxgVEF\/uAP\/mBxUnTfffeFCy64YNu9HnvssXDppZcuTpbe+MY3jlqHyX7\/SOMAAA3wSURBVAnMJeAb3rnku9937lBlr3TvmSsI5CAgIOXQJTUSmFCgOSX6xCc+Ee6+++7jPmvUfDbpbW97W\/iZn\/mZcPXVV09YlVsRIEBgGIEhQ5WANExPzEIgNQEBKbWOqIfAzAIf\/OAHw4MPPrgISOecc862ar7whS8sAtKb3vSmcP31189cqdsTIEBgGoG2ocoP\/J2mH+5CYGwBAWlsYfMTyExAQMqsYcolQGB0gbYnRauClNA0envcgMDgAgLS4KQmJJC3gICUd\/9UT4DAsAJtw9GwdzUbAQJzCghIc+q7N4EEBdp8Buntb3\/7cW+4S3ApSiJAgMDaAgLS2oQmIJCdgICUXcsUTGBcgeVb7O6\/\/\/5w\/vnnb7uZt9iNaz\/l7F0\/T9b0vjldbF7g8YIXvOBoqV3nmXKN7kVgCAEBaQhFcxDIS0BAyqtfqiUwuoCfgzQ6cRI36BpsHn\/88XD77beHW265JZx22mkCUhJdVMQUAlMEpIMHDy5ejnPHHXeEJ554YvEDuffv3794IY4fyj1Fl92DwHYBAcmOIEBgm8BTTz0VbrjhhvDlL3958fOOTj\/99MWvf+lLXwpXXHFFeNnLXhZuvvlmf2lnvm\/aBKRDhw4tQtFnPvOZcMYZZ4R\/\/ud\/Dt\/5nd8Zmmt\/8zd\/M7zuda9b\/P\/ebJj5ZlD+rgJThKOnn3568Wftxz72scXvpVe84hXh0UcfDffee+8iJDU\/l+7EE0\/UJQIEJhQQkCbEdisCuQg0P++o+Yu5+ZfLJhQ1X3fddVdo\/pWz+RfOc889N5elqHMXgbbB5hvf+MYiGL3nPe8Jf\/qnfxre\/e53h0suuSQ873nPC\/v27ROQ7LCiBaYISA8\/\/PDiz9ubbropXHzxxWFjYyM0\/zjxwAMPhPe9733hnnvuCeedd17RzhZHIDUBASm1jqiHQCICf\/u3fxt+67d+K\/zZn\/3ZoqI3vOENi2+OzzrrrEQqVMY6AqsCUhOAmxOjO++8c3FKeNFFFy2+WfvUpz4VPv3pT4cLL7xwEZR\/4zd+I7zyla9c3L5t0Fqn1jGuXdbdnJTu\/GpOyX7sx34sXHXVVfb7GPgZzTl2QGpOj5rP9j3yyCOLz\/e98IUvPKrzla98JTQvxHnNa16z+LlzTpEy2jhKzV5AQMq+hRZAgACB7gI7g83yMZ\/mhLD5l+xLL7108Q1ZE5o+\/vGPh5e+9KXhh3\/4h0PzlsPv\/\/7vX\/z\/TXjKPSB9z\/d8T7jgggu2ATafw\/vzP\/\/z8KIXvciJafet5YoOAk8++WS4+uqrw3Of+9zwgQ98IDz72c8+evXyceevfe1ri3+4OPazfx1uYSgBAj0EBKQeaC4hQIBA7gLHBptf\/MVfDM1bC9\/\/\/veH6667bvE5iLb\/Wp17QGo+BN\/86\/zOryYgNd+4\/vRP\/7R\/vc99sydc\/\/KUqAnpN9544+IfHZZfzWN2ze\/Jhx56KNx9993hzDPPTHglSiNQloCAVFY\/rYYAAQKtBJbB5id+4ifC933f94Vf+ZVfWTxS9gu\/8Autw1Fzo1ID0le\/+tXF403NI6XNv+yfeuqprVwNItBFIPb7Z68f3N3lPsYSINBNQEDq5mU0AQIEihBYfmPWLObrX\/\/6Yk3NZ492\/uyr2GJj3+DFrp\/r12N1L\/9l\/wd\/8AfDe9\/73nDyySfPVar7FiwQ24cCUsHNt7SkBQSkpNujOAIECIwjcOxLCpoXcDT\/u\/k8zq233hq++7u\/u\/VNY9\/gtZ5o4oF71d185qP5LNYnP\/nJXqFx4qW4XcYCsd8\/AlLGzVV61gICUtbtUzwBAgT6CSy\/MXvVq161OCH5wz\/8w8XPv7r22msXj9od+1mIve4Q+wavX3XjX7XXW+yauzchsXmLY\/MGsbYW41ftDqUJtPkMUvMa8J1vuCvNwXoIpCYgIKXWEfUQIEBgAoGdwaZ5zK55WcNf\/\/VfL74Z+4Ef+IFWVeQekFa9xe7v\/\/7vF6+3bx6raz6b1XxOS0hqtR0M6iiwfIvd85\/\/\/OM+6+Ytdh0xDScwoICANCCmqQgQIJCLwKpg8\/jjj4fLL7988Qrv5u1Z3\/Ed3xFdTu4Babe32H3pS19aBMZ\/+Id\/WLxB7JxzzolaGECgq4Cfg9RVzHgC0wgISNM4uwsBAgSSElgVbJpv1prPIDUva2je3PbmN785WvNynlUnMcuLX\/KSl4Qf\/\/Efj8415YA2wa75DFLz6uXmB+M2r\/v2RWAMgeYRuv379y9+\/tjFF1+8OK1sXvF93333hQ9\/+MPhnnvuCeedd94YtzYnAQK7CAhItgYBAgQqFNgtIDQnJ1dccUX45je\/Ge66667w4he\/eE+d2Gd5mouvvPLKlT9raE72NgHpscceW\/zA3BTrn9Nu7nt3eXHB8jG1V7\/61eGSSy7ZVnqXebqsefmK+OZx1Z1fz3nOc8JrX\/vaxef8Xvayly3C0LE\/pPmyyy4LzecCH3300XDvvfcugtM111zT6dX7XWo1lgCB1QICkp1BgAABAtUJtAlIyxOk5mUNF154YXVGqS64S7D5xje+sfgcWRNK3vjGN04akP793\/89\/OiP\/mg46aSTjt53+fm25j\/89m\/\/dmh+QGzzdfDgwXDgwIHF45xPPPFEOPvssxfhqHkE9JRTTkm1FeoiUKyAgFRsay2MAAECBHYTiAWkf\/qnfwrvfOc7F9+sNo84NY8J+kpDoE1A+ru\/+7vw8z\/\/86E5sWleQNK8lbDpafNDkZvHR5vP17WZp8+KYz9k+G\/+5m8WP4S4eRFK8whdm8\/69anDNQQI9BcQkPrbuZIAAQIEMhXY67NT\/\/Iv\/xJ+\/\/d\/PzSPZzWfC3nrW9\/qLXYJ9blNsGk+w9MEo0ceeSRcd911YXNzM3zoQx9anMyceuqpi9W0mWfVspcBqPmhytdff\/1xQ2IBafnY3xe\/+MXFGyNf8IIXJKSrFAIEGgEByT4gQIAAgeoE9vrs1PJzIk0wevnLXx727dtXnU\/KC14VbD73uc+Fq6+++ujPrzrjjDMWJ0bNKWDzg5CbNzR+13d91+LNhMsTm7kC0r\/9278tQtt\/\/ud\/httvvz2cdtppKXOrjUCVAgJSlW23aAIECBAgkKfAzmDz+c9\/fvF5neYk5iMf+Ug488wzFwtrQtMDDzywCCPND2T9zGc+E97xjneE5mcOzXWC1ISjT3\/604vH\/H7913+91Zsi8+ySqgnkLSAg5d0\/1RMgQIAAgaoEjg1Iz3rWsxYBqHkTXPMyjeZRurZfY58grXqLXVNb89KFJhz91E\/9lNPJts0yjsDEAgLSxOBuR4AAAQIECPQXWAab5hSmeUSt+cxP83\/PPffcTpO2DUjLzww9+OCDe87f\/HDl5lXiy88grXqL3b\/+67+GP\/qjPwpPPvlk+KVf+qXQvNb7xBNP7FS3wQQIjC8gII1v7A4ECBAgQIDAQAJNsPnd3\/3d8LznPS80P7er+YHGN99889GXL7S9TduA1Lwq\/Pd+7\/dC84ru5qsJTJ\/97GfDi170oqOv6W7+e\/PK7uYza7GXNDTh6Nd+7dfCn\/zJn4Q77rhj2xxtazeOAIFxBQSkcX3NToAAAQIECAwo0ASbO++8c\/FGunPOOSc89NBDi8\/0NEGpy1fbgLRzznXfYtfM1\/wQ4p\/92Z8Nl19+ebjxxhu9JbFL44wlMIGAgDQBslsQIECAAAECwwg0weZTn\/pUuO222xY\/1+hd73pXaF7Nftddd4UXv\/jFrW8yZ0BavkXxvPPOW4S75avHWxdvIAECowoISKPympwAAQIECBAYUmBnsGlOkK666qrwlre8JfzyL\/9y68\/0zBmQlidIV1555eLV474IEEhLQEBKqx+qIUCAAAECBPYQ2BlsDh48GN773vcuPifUvKzhda97XSu\/uQJS86rvX\/3VXw3NSx8+\/vGPt6631aIMIkBgEAEBaRBGkxAgQIAAAQJTCKwKNstH1s4666xw6623Ln5gbOxr+bKHCy+88OjPRjr2muZ13M3nmk4\/\/fTYVNt+fa+32H39619fvMWu+blMV1xxRbj22msXr\/32RYBAWgICUlr9UA0BAgQIECCwh8CqgHTo0KFw3333hfe85z3h3e9+9+KRu42NjT0dly972G3Q937v94a777578SKILl\/LgLTq5yCddNJJ4ZWvfOXiBQ2vfe1rhaMusMYSmFBAQJoQ260IECBAgAABAgQIEEhbQEBKuz+qI0CAAAECBAgQIEBgQgEBaUJstyJAgAABAgQIECBAIG0BASnt\/qiOAAECBAgQIECAAIEJBQSkCbHdigABAgQIECBAgACBtAUEpLT7ozoCBAgQIECAAAECBCYUEJAmxHYrAgQIECBAgAABAgTSFhCQ0u6P6ggQIECAAAECBAgQmFBAQJoQ260IECBAgAABAgQIEEhbQEBKuz+qI0CAAAECBAgQIEBgQgEBaUJstyJAgAABAgQIECBAIG0BASnt\/qiOAAECBAgQIECAAIEJBQSkCbHdigABAgQIECBAgACBtAUEpLT7ozoCBAgQIECAAAECBCYUEJAmxHYrAgQIECBAgAABAgTSFhCQ0u6P6ggQIECAAAECBAgQmFBAQJoQ260IECBAgAABAgQIEEhbQEBKuz+qI0CAAAECBAgQIEBgQgEBaUJstyJAgAABAgQIECBAIG0BASnt\/qiOAAECBAgQIECAAIEJBQSkCbHdigABAgQIECBAgACBtAUEpLT7ozoCBAgQIECAAAECBCYUEJAmxHYrAgQIECBAgAABAgTSFvj\/AcXkm8n96WphAAAAAElFTkSuQmCC","height":320,"width":531}}
%---
%[output:739e84d3]
%   data: {"dataType":"text","outputData":{"text":"Correct!\n","truncated":false}}
%---
%[output:5a43d090]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{m}\\mathrm{o}\\mathrm{m}\\mathrm{e}\\mathrm{n}\\mathrm{t}~\\mathrm{o}\\mathrm{f}~\\mathrm{i}\\mathrm{n}\\mathrm{e}\\mathrm{r}\\mathrm{t}\\mathrm{i}\\mathrm{a}~\\mathrm{a}\\mathrm{r}\\mathrm{o}\\mathrm{u}\\mathrm{n}\\mathrm{d}~\\mathrm{t}\\mathrm{h}\\mathrm{e}~\\mathrm{z}-\\mathrm{a}\\mathrm{x}\\mathrm{i}\\mathrm{s}~\\mathrm{i}\\mathrm{s}~M\\,\\left(\\frac{B^2 }{2}+\\frac{2\\,B\\,L\\,k}{3}+\\frac{H^2 }{6}+\\frac{L^2 \\,k^2 }{3}\\right)\\ldotp"}}
%---
%[output:0dd7e470]
%   data: {"dataType":"text","outputData":{"text":"Correct!\n","truncated":false}}
%---
%[output:344cba8c]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"\\mathrm{T}\\mathrm{h}\\mathrm{e}~\\mathrm{m}\\mathrm{o}\\mathrm{m}\\mathrm{e}\\mathrm{n}\\mathrm{t}~\\mathrm{o}\\mathrm{f}~\\mathrm{i}\\mathrm{n}\\mathrm{e}\\mathrm{r}\\mathrm{t}\\mathrm{i}\\mathrm{a}~\\mathrm{v}\\mathrm{e}\\mathrm{r}\\mathrm{t}\\mathrm{i}\\mathrm{c}\\mathrm{a}\\mathrm{l}\\mathrm{l}\\mathrm{y}~\\mathrm{a}\\mathrm{r}\\mathrm{o}\\mathrm{u}\\mathrm{n}\\mathrm{d}~\\mathrm{t}\\mathrm{h}\\mathrm{e}~\\mathrm{c}\\mathrm{e}\\mathrm{n}\\mathrm{t}\\mathrm{e}\\mathrm{r}~\\mathrm{o}\\mathrm{f}~\\mathrm{m}\\mathrm{a}\\mathrm{s}\\mathrm{s}~\\mathrm{i}\\mathrm{s}~M\\,\\left(\\frac{B^2 }{18}+\\frac{H^2 }{18}+\\frac{L^2 \\,k^2 }{12}\\right)\\ldotp"}}
%---
