%% initial variables (scalar)
pL = 7;
uL = 3;
pR = 5;
uR = -9;
pbar = 5;
aexp = -1.5;


%% points for the graph to plot p vs u. MUST USE ; so that it's a columnn vector
% pgraphcoord = [pL-1; pL-1; pL+1; pL+1];
% ugraphcoord = [uL-1; uL+1; uL-1; uL+1];

pgraphcoord = [pL-1; pL+1];
ugraphcoord = [uL-1; uL-1];

t_step = 0.01;
t_end = 10;


%% initialize p,u points array
p_min = 0;
p_max = 20;
dp = 0.5;

u_max = 12;
u_min = -12;
du = 0.5;

p_vals_all = p_min:dp:p_max; 
u_vals_all = u_max:-du:u_min;

[Pvars, Uvars] = meshgrid(p_vals_all, u_vals_all);  % grid of p and u

puAll = cat(3, Pvars, Uvars);  % % initializing the right states


Nu = length(u_vals_all);  % rows
Np = length(p_vals_all);  % columns



%% initializing 2d arays for left and right states of dp/dt, du/dt

dpL_all = zeros(Nu, Np);
duL_all = zeros(Nu, Np);

dpR_all = zeros(Nu, Np);
duR_all = zeros(Nu, Np);


% this is just for the case number for naming files and such lol
caseNum = 0;

if aexp < -1
    if uL < 0
        if pL < pbar
            caseNum = 1; % case 1
        elseif pL == pbar
            caseNum = 2; % case 2
        else
            caseNum = 3; % case 3
        end % pL > pbar
    else % uL > 0
        if pL < pbar
            caseNum = 4; % case 4
        elseif pL == pbar
            caseNum = 5; % case 5
        else % pL > pbar
            caseNum = 6; % case 6
        end
    end
elseif aexp == -1
    if uL < 0
        if pL < pbar
            caseNum = 7; % case 7
        elseif pL == pbar
            caseNum = 8; % case 8
        else % pL > pbar
            caseNum = 9; % case 9
        end
    else % uL > 0
        if pL < pbar
            caseNum = 10; % case 10
        elseif pL == pbar
            caseNum = 11; % case 11
        else % pL > pbar
            caseNum = 12; % case 12
        end
    end
elseif aexp > -1 && aexp < 0
    if uL < 0
        if pL < pbar
            caseNum = 13; % case 13
        elseif pL == pbar
            caseNum = 14; % case 14
        else % pL > pbar
            caseNum = 15; % case 15
        end
    else % uL > 0
        if pL < pbar
            caseNum = 16; % case 16
        elseif pL == pbar
            caseNum = 17; % case 17
        else % pL > pbar
            caseNum = 18; % case 18
        end
    end
elseif aexp > 0
    if uL < 0
        if pL < pbar
            caseNum = 19; % case 19
        elseif pL == pbar
            caseNum = 20; % case 20
        else % pL > pbar
            caseNum = 21; % case 21
        end
    else % uL > 0
        if pL < pbar
            caseNum = 22; % case 22
        elseif pL == pbar
            caseNum = 23; % case 23
        else % pL > pbar
            caseNum = 24; % case 24
        end
    end
else
    error('error lol');
end




% aexp = 0.5
% pL = 2.89
% uL = -4
% pR = 6.75
% uR = 2.4

% -.666798
% -.717691453624