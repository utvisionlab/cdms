function ps = PerpendicularPoints(pc,nc,pl,nl)
    N = size(pc,2);
    w0 = repmat(pl,1,N) - pc;
    b = nl'*nc;
    d = nl'*w0;
    e = sum(nc.*w0);
    tc = (e-b.*d)./(1-b.^2);
    ps = pc + repmat(tc,3,1).*nc;
end