function cost = fc2(x,ps,u,pm,up,uc)
p = pm + x(1)*up + x(2)*uc;
us = u'*(ps-p);
ds = sqrt(sum(((ps-p) - repmat(us,3,1).*u).^2));
% dm = mean(ds);
cost = std(ds);%sqrt(mean((ds-dm).^2));
