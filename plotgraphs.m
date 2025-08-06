% some universal variables
scale = 0.3;

% for the solution curve
t_values = 0:t_step:t_end;

% initializing arrays for euler approx
pvalsL = [pgraphcoord, zeros(length(pgraphcoord), length(t_values)-1)];
uvalsL = [ugraphcoord, zeros(length(ugraphcoord), length(t_values)-1)];

pvalsR = [pgraphcoord, zeros(length(pgraphcoord), length(t_values)-1)];
uvalsR = [ugraphcoord, zeros(length(ugraphcoord), length(t_values)-1)];

pprimeR = zeros(length(pgraphcoord),length(t_values)-1);
uprimeR = zeros(length(ugraphcoord),length(t_values)-1);

pprimeL = zeros(length(pgraphcoord),length(t_values)-1);
uprimeL = zeros(length(ugraphcoord),length(t_values)-1);

%% plots right state
fig1 = figure(1);
hold on
title(['Case ' num2str(caseNum) ': Invarient Region of Right State (' num2str(pR) ', ' num2str(uR) ')'])
rR = (duR_all.^2 + dpR_all.^2).^0.5;
sxR = dpR_all./rR;
syR = duR_all./rR;
qr=quiver(Pvars,Uvars,sxR*scale,syR*scale, 'AutoScale', 'off');
qr.Color = [128 128 128]/255;
xlabel('\rho');
ylabel('u');

% create figure and get curves for shocks
plotX = linspace(0,20,200);
plotX1 = linspace(0,pbar,200*pbar/20);
plotX2 = linspace(pbar,20,200-(200*pbar/20));

u1 = uL .* ones(size(plotX));
u2 = (((pL^aexp) - (plotX.^aexp))./((plotX.^aexp) - (pbar^aexp))) .* (uL) + uL;

% these equations are the ACTUAL equations based on pL 
u2first = (((pL^aexp) - (plotX1.^aexp))./((plotX1.^aexp) - (pbar^aexp))) .* (uL) + uL;
u2second = (((pL^aexp) - (plotX2.^aexp))./((plotX2.^aexp) - (pbar^aexp))) .* (uL) + uL;

%% clean this omfg
% this is the curve that is associated with the right state! so technically
% two different curves are happening right now lol. note that this probably
% doesn't always work for cases 6, 12, 18 if the right state is to the left
% of the pbar asympotote
u2secondR = (((pR^aexp) - (plotX2.^aexp))./((plotX2.^aexp) - (pbar^aexp))) .* (uR) + uR;

% plot up curves and points
hold on;

% u2 becomes a vertical line when pbar = pL
plot(plotX,u1,'-k', 'LineWidth',1);
if pbar == pL
    xline(pbar, '-k', 'LineWidth',1);
else
    if caseNum ==4
        plot(plotX1, u2first,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
        % over compressive region
        % plot(plotX2, u2second,'--k', 'LineWidth',1);
    elseif caseNum == 1
        plot(plotX1, u2first,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
        % plot(plotX2, u2second,'--k', 'LineWidth',1);
    elseif caseNum == 6
        % plot(plotX1, u2first,'--k', 'LineWidth',1);
        plot(plotX2, u2second,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
    elseif caseNum == 3
        % plot(plotX1, u2first,'--k', 'LineWidth',1);
        plot(plotX2, u2second,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
    elseif caseNum == 19
        plot(plotX1, u2first,'-k', 'LineWidth',1);
        % plot(plotX2, u2second,'--k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
    else
        plot(plotX,u2,'-k', 'LineWidth',1);
    end
end

    % asymptote
    xline(pbar, '--k', 'LineWidth',1);

% plotting solution curve via euler approximation
for i = 1:length(pgraphcoord)
   
    for t = 1:length(t_values)-1
        ptemp = pvalsR(i,t);
        utemp = uvalsR(i,t);

        pprimeR(i,t) = (ptemp*utemp)*(1-(ptemp/pbar)^aexp) - (eta_val*ptemp) - w1Rval;
        pvalsR(i,t+1) = pvalsR(i,t) + (t_step*pprimeR(i,t));

        uprimeR(i,t) = ((utemp*w1Rval) - w2Rval)/ptemp;
        uvalsR(i,t+1) = uvalsR(i,t) + (t_step*uprimeR(i,t));
    end
    plot(pvalsR(i,:), uvalsR(i,:))
end

% plots both states
plot(pR,uR,'.r')
plot(pL,uL,'.r')

%y-axis and x-axis are solid black lines
 xline(0);
 yline(0);

axis square

ylim([-10,10])
xlim([0,20])

% axis square;
hold off


%% plots zoomed in right state 
fig2 = figure(2);
hold on

title(['Case ' num2str(caseNum) ': Close Up of Right State (' num2str(pR) ', ' num2str(uR), ')'])

xline(pR, '--', 'color', [0.7 0.7 0.7]);
yline(uR, '--', 'color', [0.7 0.7 0.7]);

if caseNum ==4 
    plot(plotX2, u2secondR,'-k', 'LineWidth', 1, 'color', [128 128 128]/255);
end

qr=quiver(Pvars,Uvars,sxR*0.2,syR*0.2, 'AutoScale', 'off');
qr.Color = [0 0 0];
xlabel('\rho');
ylabel('u');

plot(pR,uR,'.r', 'MarkerSize', 15)

ylim([uR-2,uR+2])
xlim([pR-2,pR+2])
axis square;
hold off



%% plots left state
fig3 = figure(3);
hold on
title(['Case ' num2str(caseNum) ': Invarient Region of Left State (' num2str(pL) ', ' num2str(uL) ')'])
rL = (duL_all.^2 + dpL_all.^2 ).^0.5;
sxL = dpL_all./rL;
syL = duL_all./rL;
ql = quiver(Pvars,Uvars,sxL*scale,syL*scale, 'AutoScale', 'off');
ql.Color = [128 128 128]/255;
xlabel('\rho');
ylabel('u');

% plotting solution curve via euler approximation
for i = 1:length(pgraphcoord)

    for t = 1:length(t_values)-1
        % just for convienence 
        ptemp = pvalsL(i,t);
        utemp = uvalsL(i,t);

        pprimeL(i,t) = (ptemp*utemp)*(1-(ptemp/pbar)^aexp) - (eta_val*ptemp) - w1Lval;
        pvalsL(i,t+1) = pvalsL(i,t) + (t_step*pprimeL(i,t));

        uprimeL(i,t) = ((utemp*w1Lval) - w2Lval)/ptemp;
        uvalsL(i,t+1) = uvalsL(i,t) + (t_step*uprimeL(i,t));
    end
    plot(pvalsL(i,:), uvalsL(i,:))
end



% u2 becomes a vertical line when pbar = pL
plot(plotX,u1,'-k', 'LineWidth',1);
if pbar == pL
    xline(pbar, '-k', 'LineWidth',1);
else
    if caseNum ==4
        plot(plotX1, u2first,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
        % over compressive region
        % plot(plotX2, u2second,'--k', 'LineWidth',1);
    elseif caseNum == 1
        plot(plotX1, u2first,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
        % plot(plotX2, u2second,'--k', 'LineWidth',1);
    elseif caseNum == 6
        % plot(plotX1, u2first,'--k', 'LineWidth',1);
        plot(plotX2, u2second,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
    elseif caseNum == 3
        % plot(plotX1, u2first,'--k', 'LineWidth',1);
        plot(plotX2, u2second,'-k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
    elseif caseNum == 19
        plot(plotX1, u2first,'-k', 'LineWidth',1);
        % plot(plotX2, u2second,'--k', 'LineWidth',1);
        plot(plotX2, u2secondR,'-k', 'LineWidth',1);
    else
        plot(plotX,u2,'-k', 'LineWidth',1);
    end
end

% asymptote
    xline(pbar, '--k', 'LineWidth',1);


% plots both states
plot(pR,uR,'.r')
plot(pL,uL,'.r')

%y-axis and x-axis are solid black lines
 xline(0);
 yline(0);


ylim([-10,10])
xlim([0,20])

axis square

hold off

%% plots zoomed in left state 
fig4 = figure(4);
hold on

title(['Case ' num2str(caseNum) ': Close Up of Left State (' num2str(pL) ', ' num2str(uL), ')'])

xline(pL, '--', 'color', [0.7 0.7 0.7]);
yline(uL, '--', 'color', [0.7 0.7 0.7]);

if pbar == pL
    xline(pbar, '-', 'LineWidth', 1, 'color', [128 128 128]/255);
else
    plot(plotX,u2,'-', 'LineWidth', 1, 'color', [128 128 128]/255);
end

plot(pL,uL,'.r', 'MarkerSize', 15)

qL=quiver(Pvars,Uvars,sxL*0.2,syL*0.2, 'AutoScale', 'off');
qL.Color = [0 0 0];
xlabel('\rho');
ylabel('u');

ylim([uL-2,uL+2])
xlim([pL-2,pL+2])
axis square;
hold off


% saving all of the files
saveas(fig1,['generalSlopefieldCase' num2str(caseNum) 'Right.png']);

saveas(fig2,['zoomSlopefieldCase' num2str(caseNum) 'Right.png']);

saveas(fig3,['generalSlopefieldCase' num2str(caseNum) 'Left.png']);

saveas(fig4,['zoomSlopefieldCase' num2str(caseNum) 'Left.png']);