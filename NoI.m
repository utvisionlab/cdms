function N = NoI(pl,ul,pc,nc,T)
    n = length(pc);
    N = 0;
    for i = 1:n
        ucv = cross(ul,nc(:,i));
        N = N + ((abs((pc(:,i)-pl)'*ucv)/norm(ucv)) < T);
    end
end