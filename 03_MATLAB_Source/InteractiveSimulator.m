function InteractiveSimulator(P0)
% Interactive MATLAB dashboard for a fixed-fixed Euler-Bernoulli beam.
% Downward displacement is negative. The 3D panel is a graphical extrusion
% of the 1D beam response, not a 3D solid finite-element computation.

fig=figure('Name','Concrete Beam Bending - Interactive Simulator', ...
    'NumberTitle','off','Color',[.96 .96 .96], ...
    'Position',[60 60 1450 850]);

panel=uipanel(fig,'Title','Adjustable parameters', ...
    'Units','normalized','Position',[.01 .03 .235 .94]);

labels={'Length L (m)','Width b (m)','Height h (m)', ...
        'Young modulus E (GPa)','Uniform load q (kN/m)'};
mins=[2 .10 .15 20 0];
maxs=[10 .50 .60 40 30];
vals=[P0.L P0.b P0.h P0.E/1e9 P0.q/1e3];
sliders=gobjects(5,1); valueText=gobjects(5,1);

for k=1:5
    yy=.88-(k-1)*.135;
    uicontrol(panel,'Style','text','Units','normalized', ...
        'Position',[.04 yy+.045 .62 .045],'String',labels{k}, ...
        'HorizontalAlignment','left','BackgroundColor',panel.BackgroundColor);
    valueText(k)=uicontrol(panel,'Style','text','Units','normalized', ...
        'Position',[.70 yy+.045 .25 .045],'String',sprintf('%.3g',vals(k)), ...
        'BackgroundColor','white');
    sliders(k)=uicontrol(panel,'Style','slider','Units','normalized', ...
        'Position',[.06 yy .88 .045],'Min',mins(k),'Max',maxs(k), ...
        'Value',vals(k),'Callback',@updateFromSlider);
end

uicontrol(panel,'Style','text','Units','normalized', ...
    'Position',[.04 .185 .92 .20], ...
    'String',sprintf(['Supports: fixed-fixed\nModel: Euler-Bernoulli\n' ...
    'Material: linear elastic, uncracked concrete\nI = b h^3 / 12\n' ...
    'Downward displacement: negative\n3D panel: graphical 1D extrusion']), ...
    'HorizontalAlignment','left','BackgroundColor','white');

uicontrol(panel,'Style','pushbutton','Units','normalized', ...
    'Position',[.05 .12 .90 .055],'String','Animate load application', ...
    'Callback',@animateLoad);
uicontrol(panel,'Style','pushbutton','Units','normalized', ...
    'Position',[.05 .055 .90 .055],'String','Reset reference values', ...
    'Callback',@resetValues);
status=uicontrol(panel,'Style','text','Units','normalized', ...
    'Position',[.04 .005 .92 .04],'String','Ready.', ...
    'HorizontalAlignment','left','BackgroundColor',panel.BackgroundColor);

ax2=axes(fig,'Units','normalized','Position',[.29 .54 .32 .38]);
ax3=axes(fig,'Units','normalized','Position',[.66 .52 .30 .40]);
axRamp=axes(fig,'Units','normalized','Position',[.29 .10 .32 .30]);
axSensitivity=axes(fig,'Units','normalized','Position',[.66 .10 .30 .30]);
refresh(1);

    function Q=currentParameters()
        Q.L=sliders(1).Value;
        Q.b=sliders(2).Value;
        Q.h=sliders(3).Value;
        Q.E=sliders(4).Value*1e9;
        Q.q=sliders(5).Value*1e3;
        Q.I=Q.b*Q.h^3/12;
    end

    function updateFromSlider(~,~)
        for ii=1:5
            valueText(ii).String=sprintf('%.3g',sliders(ii).Value);
        end
        refresh(1);
    end

    function refresh(loadFraction)
        if ~isvalid(fig), return; end
        Q=currentParameters();
        xx=linspace(0,Q.L,301);
        w=-loadFraction*Q.q*xx.^2.*(Q.L-xx).^2/(24*Q.E*Q.I);
        deltaMax=loadFraction*Q.q*Q.L^4/(384*Q.E*Q.I);

        % Display actual deflection values; no hidden plot scaling.
        cla(ax2);
        plot(ax2,xx,zeros(size(xx)),'k--','LineWidth',1.3); hold(ax2,'on');
        plot(ax2,xx,w,'b-','LineWidth',2.5);
        hold(ax2,'off'); grid(ax2,'on'); box(ax2,'on');
        xlabel(ax2,'Position x (m)'); ylabel(ax2,'Displacement (m)');
        title(ax2,sprintf('2D bending - load applied %.0f %%',100*loadFraction));
        legend(ax2,{'Initial axis','Deflected beam'},'Location','southoutside');

        yy=linspace(-Q.b/2,Q.b/2,35);
        [X,Y]=meshgrid(xx,yy);
        Z=repmat(w,numel(yy),1);
        cla(ax3); surf(ax3,X,Y,Z,'EdgeColor','none');
        shading(ax3,'interp'); colorbar(ax3); view(ax3,38,25);
        grid(ax3,'on'); xlabel(ax3,'Length x (m)');
        ylabel(ax3,'Width y (m)'); zlabel(ax3,'Displacement (m)');
        title(ax3,'Graphical 3D extrusion');

        tt=linspace(0,1,100); tau=.16;
        ramp=(1-exp(-tt/tau))/(1-exp(-1/tau));
        cla(axRamp); plot(axRamp,tt,ramp,'LineWidth',2);
        hold(axRamp,'on');
        markerY=(1-exp(-loadFraction/tau))/(1-exp(-1/tau));
        plot(axRamp,loadFraction,markerY,'ro','MarkerFaceColor','r');
        hold(axRamp,'off'); grid(axRamp,'on');
        xlabel(axRamp,'Normalized time'); ylabel(axRamp,'Load fraction');
        title(axRamp,'Load application');

        factors=[.5 1 1.5];
        d=factors*Q.q*Q.L^4/(384*Q.E*Q.I)*1e3;
        cla(axSensitivity); bar(axSensitivity,1:3,d);
        set(axSensitivity,'XTick',1:3,'XTickLabel', ...
            {'Load -50%','Reference','Load +50%'});
        ylabel(axSensitivity,'Maximum deflection (mm)');
        title(axSensitivity,'Load sensitivity'); grid(axSensitivity,'on');

        status.String=sprintf('Maximum deflection: %.6f mm | I = %.4e m^4', ...
            deltaMax*1e3,Q.I);
        drawnow;
    end

    function animateLoad(~,~)
        for alpha=linspace(0,1,45)
            if ~isvalid(fig), return; end
            refresh(alpha); pause(.025);
        end
    end

    function resetValues(~,~)
        defaults=[5 .20 .30 30 10];
        for ii=1:5
            sliders(ii).Value=defaults(ii);
            valueText(ii).String=sprintf('%.3g',defaults(ii));
        end
        refresh(1);
    end
end
