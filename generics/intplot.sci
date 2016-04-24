x=-%pi/4:0.01:+%pi/4
y=cos(x)+sqrt(1+x.^2).*(sin(x).^3).*(cos(x).^3)
plot(x,y,"o-")
set(gca(),"grid",[1 1])
xs2png(0,"generics_plot.png")
