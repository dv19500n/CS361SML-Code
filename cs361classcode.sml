3;
val five =3+2;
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
fun max(x,y,z) =
  if ((x>y) andalso (x>z)) then x
    else (if (y>z) then y else z);
fun gcd(m,n) =
if m=n then n 
  else if m>n then gcd(m-n,n)
    else gcd(m,n-m);
gcd(12,30);
fun fib(x)=
if x=0 orelse x=1 then 1
    else fib(x-1)+fib(x-2);
fib(20);
