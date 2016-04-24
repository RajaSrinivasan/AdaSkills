freq=1
x=0.0:0.01:2.0
y1=cos(2.0*%pi*freq*x)
y2=cos(2.0*%pi*freq*2*x)
y3=cos(2.0*%pi*freq*4*x)
y=y1+y2+y3
plot(x,y)
set(gca(),"grid",[1 1])
xs2eps(0,"plot_ex1.eps")
