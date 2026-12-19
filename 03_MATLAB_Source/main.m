%% CONCRETE BEAM BENDING - ENSMR
% Fixed-fixed Euler-Bernoulli beam under a uniformly distributed load.
% Sign convention in this implementation: downward displacement is NEGATIVE.
% Run this script from the repository root.

clear; clc; close all;

P.L   = 5.0;       % beam length [m]
P.b   = 0.20;      % section width [m]
P.h   = 0.30;      % section height [m]
P.E   = 30e9;      % Young's modulus [Pa]
P.q   = 10e3;      % downward uniform load magnitude [N/m]
P.rho = 2500;      % indicative density [kg/m^3]
P.N   = 20;        % number of finite elements

validateParameters(P);
P.I = P.b*P.h^3/12;
P.A = P.b*P.h;

fprintf('\n--- REFERENCE CASE ---\n');
fprintf('I  = %.6e m^4\n',P.I);
fprintf('EI = %.6e N.m^2\n',P.E*P.I);

x = linspace(0,P.L,1001);
wAnalytical = analyticDeflection(P,x);

[K,M,F,xNodes] = assembleBeam(P); %#ok<ASGLU>
[freeDofs,~] = beamDofs(P.N);
u = zeros(size(K,1),1);
u(freeDofs) = K(freeDofs,freeDofs)\F(freeDofs);

% The FE global displacement is already negative for a downward load.
wFE = hermiteDeflection(u,P,x);
wNodes = u(1:2:end); % corrected sign: do NOT negate these values

errAbs = max(abs(wFE-wAnalytical));
errRel = 100*errAbs/max(abs(wAnalytical));

fprintf('Analytical maximum deflection = %.9f mm\n', ...
    max(abs(wAnalytical))*1e3);
fprintf('FEM maximum deflection        = %.9f mm\n', ...
    max(abs(wFE))*1e3);
fprintf('Maximum absolute difference   = %.6e m\n',errAbs);
fprintf('Maximum relative difference   = %.6f %%\n',errRel);

% Save all output inside the repository results folders.
out2D = fullfile('04_Simulation_Results','Figures_2D');
out3D = fullfile('04_Simulation_Results','Figures_3D');
outVal = fullfile('04_Simulation_Results','Validation');
outCSV = fullfile('04_Simulation_Results','CSV');

% Create output folders on a fresh clone before saving figures and tables.
outputFolders={out2D,out3D,outVal,outCSV};
for folderIndex=1:numel(outputFolders)
    if ~exist(outputFolders{folderIndex},'dir')
        mkdir(outputFolders{folderIndex});
    end
end

figure('Color','w','Name','2D reference deflection');
plot(x,zeros(size(x)),'k--','LineWidth',1.3); hold on;
plot(x,1e3*wAnalytical,'b-','LineWidth',2.4);
plot(xNodes,1e3*wNodes,'ro','MarkerSize',4);
grid on; box on;
xlabel('Position x (m)'); ylabel('Vertical displacement (mm)');
title('Fixed-fixed beam: analytical solution and FEM nodes');
legend('Undeformed axis','Analytical solution','FEM nodes','Location','southoutside');
saveas(gcf,fullfile(out2D,'reference_deflection_2D.png'));

% Graphical extrusion of the 1D beam displacement (not a 3D solid FEM model).
y = linspace(-P.b/2,P.b/2,41);
[X,Y] = meshgrid(x,y);
Z = repmat(1e3*wAnalytical,numel(y),1);
figure('Color','w','Name','Extruded 3D view');
surf(X,Y,Z,'EdgeColor','none'); shading interp; colorbar;
xlabel('Beam length x (m)'); ylabel('Section width y (m)');
zlabel('Displacement (mm)'); title('Graphical extrusion of the 1D deflection');
view(38,26); grid on; axis tight;
saveas(gcf,fullfile(out3D,'extruded_deflection_3D.png'));

figure('Color','w','Name','Analytical FEM validation');
plot(x,1e3*wAnalytical,'k--','LineWidth',2.0); hold on;
plot(x,1e3*wFE,'b-','LineWidth',1.3);
grid on; box on;
xlabel('Position x (m)'); ylabel('Deflection (mm)');
title(sprintf('Analytical / FEM comparison (relative max error %.4g%%)',errRel));
legend('Analytical','FEM Hermite interpolation','Location','best');
saveas(gcf,fullfile(outVal,'analytical_FEM_validation.png'));

% Parameter scenarios: one parameter is varied at a time.
scenarioTable = runScenarios(P);
disp(scenarioTable);
writetable(scenarioTable,fullfile(outCSV,'scenario_comparison.csv'));

figure('Color','w','Name','Seven scenarios');
bar(categorical(scenarioTable.Scenario),scenarioTable.MaximumDeflection_mm);
ylabel('Maximum deflection (mm)');
title('Parametric study: seven scenarios');
grid on; xtickangle(25);
saveas(gcf,fullfile(outVal,'seven_scenarios.png'));

figure('Color','w','Name','Load levels');
hold on;
loadFactors = [0.5 1 1.5];
for k=1:numel(loadFactors)
    Pk=P; Pk.q=P.q*loadFactors(k);
    wk=analyticDeflection(Pk,x);
    plot(x,1e3*wk,'LineWidth',2.2);
end
yline(0,'k--');
xlabel('Position x (m)'); ylabel('Vertical displacement (mm)');
title('Deflection curves for three load levels');
legend('Load -50%','Reference load','Load +50%','Location','southoutside');
grid on;
saveas(gcf,fullfile(outVal,'deflection_curves_load.png'));

% Mesh-convergence check against the analytical maximum deflection.
meshTable = runMeshConvergence(P,[5 10 20 40 80]);
disp(meshTable);
writetable(meshTable,fullfile(outCSV,'mesh_convergence.csv'));

% Launch the interactive MATLAB dashboard.
InteractiveSimulator(P);
