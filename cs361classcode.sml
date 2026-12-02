fun double(x:real) = x*2.0;
double(3.0);
fun min(x:real,y) = 
  if(x>y) then y
    else x;
min(3.0,5.0);
fun factorial(x) = 
  if x=0 then 1
    else x*factorial(x-1);
factorial(7);
