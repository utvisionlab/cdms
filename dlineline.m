function f = dlineline(p1,u1,p2,u2)
    ucv = cross(u1,u2);
    if norm(ucv) > 0
        f = abs((p2-p1)'*ucv)/norm(ucv);
    else
        f = norm((p2-p1) - (p2-p1)'*u1*u1);
    end
end