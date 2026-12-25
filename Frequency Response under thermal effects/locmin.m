function y = locmin(x)
    % Normalize and scale
    x = 200*x./(max(x)-min(x));
    
    % First difference (discrete derivative)
    dy = x(2:end) - x(1:end-1);
    
    % Indices where slope is negative (decreasing trend)
    z = find(dy < 0) + 1;
    
    % Gaps -> indicate turning points (local minima)
    dz = z(2:end) - z(1:end-1);
    zz = find(dz > 1);
    
    % Return indices of local minima
    y = z(zz);
end
