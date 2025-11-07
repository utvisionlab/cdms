function cost = fc(p,ps,u)
us = u'*(ps-p);
ds = sqrt(sum(((ps-p) - repmat(us,3,1).*u).^2));
% dm = mean(ds);
cost = std(ds);%sqrt(mean((ds-dm).^2));
