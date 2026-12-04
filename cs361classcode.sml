3;
val five =3+2;
fun double(x:real) = x*2.0;
double(3.0);
double(2.0);
double(10.0);
fun min(x:real,y) = 
  if(x>y) then y
    else x;
min(3.0,5.0);
min(2.1,5.9);
min(6.6,3.3);
fun factorial(x) = 
  if x=0 then 1
    else x*factorial(x-1);
factorial(7);
factorial(1);
factorial(3);
fun max(x,y,z) =
  if ((x>y) andalso (x>z)) then x
    else (if (y>z) then y else z);
max(1,5,3);
max(8,2,10);
max(3,4,0);
fun gcd(m,n) =
if m=n then n 
  else if m>n then gcd(m-n,n)
    else gcd(m,n-m);
gcd(12,30);
gcd(11,44);
gcd(32,8);
fun fib(x)=
if x=0 orelse x=1 then 1
    else fib(x-1)+fib(x-2);
fib(20);
fib(10);
fib(7);
fun sum(x)=
if x=1 then 1
  else x+sum(x-1);
sum(5);
sum(2);
sum(1);
[1,2,2];
[[2,3],[2],[2,5,6]];
val t1=(1,2,3);
#3(t1);
val it=[1,2,5,6];
tl(it);
hd(it);
fun concat(x,y) =
if x=[] then y
  else hd(x) :: concat(tl(x),y);
concat([2,5],[7,3]);
concat([0,5],[2,7]);
concat([7,8],[5,3]);
fun length(x)=
if x = nil then 0
  else 1+length(tl(x));
length([]);
length([3,2,5,4]);
length([1,1,2,7,2,0,0,5]);
fun doubleall(x)=
if x=[] then []
  else (2*hd(x))::doubleall(tl(x));
doubleall([]);
doubleall([1,1,2,7,2,0,0,5]);
doubleall([3,5,6]);
fun reverse(x)=
if x=nil then []
  else reverse(tl(x))@[hd(x)];
reverse([]);
reverse([2,3,5,8]);
reverse([9,6,2,1,1]);
20 mod 2;
(1,2)=(2,3);
fun filter_even(x)=
if x=[] then []
  else if hd(x) mod 2 = 0 then hd(x)::filter_even(tl(x))
    else filter_even(tl(x));
filter_even([]);
filter_even([2,3,3,4,6,7,8,11,10]);
filter_even([2,2,2,4,4,6]);
fun sum_list(x)=
if x=[] then 0
  else hd(x)+sum_list(tl(x));
sum_list([]);
sum_list([1,2,3,2,21,55]);
sum_list([22,44,3,20]);
