% this calculates the eta value (technically udelta but it's eta because we
% are assuming a(t)=0.

function[etaval] = eta(pR, uR, pL, uL, pbar, aexp)
    a = pL - pR;
    b = ((pR*uR) - (pR*uR*((pR/pbar)^aexp))) - ((pL*uL) - (pL*uL*((pL/pbar)^aexp))) + (pR*uR) - (pL*uL);
    c = ((pL*(uL^2)) - (pL*(uL^2)*((pL/pbar)^aexp))) - ((pR*(uR^2)) - (pR*(uR^2)*((pR/pbar)^aexp)));

    if aexp > 0
        f2L = pL.*(uL.^2) - pL.*(uL.^2).*((pL/pbar).^aexp);
        f2R = pR.*(uL.^2) - pR.*(uL.^2).*((pR/pbar).^aexp);
        etaval = (f2L - f2R)/(pL*uL - pR*uR);
        return
    end
    
    if a == 0
        etaval = c/b;
    else
        etaval = (-b - sqrt((b^2) - (4*a*c)))/(2*a);
    end

    if ~isreal(etaval)
        etaval = NaN;
    end

    

    
end