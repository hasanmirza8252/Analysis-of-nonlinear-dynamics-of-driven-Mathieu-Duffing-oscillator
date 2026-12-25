clear all
clc


for j=1:51
    j

%T_02(j) = T_0;


eval (['load bifx_T_',int2str(j),'.dat -ascii']); 
eval (['Bif_T0=bifx_T_',int2str(j),';']);

figure(1)
j1=1:1000;

T_0 = 0 + (0.0400)*j1;

plot(T_0,Bif_T0,'.')
hold on
xlabel('\DeltaT_0')
ylabel('Local max ')
title('Bifurcation diagram');
pause(1.5)
grid
end




